# Pure base-R functions: import, screen, propose, and audit.
APP_VERSION <- "1.1.0"

read_recording <- function(path, label = basename(path)) {
  metadata <- NULL
  metadata_md5 <- NULL
  extension <- tolower(tools::file_ext(path))
  if (extension == "tsv") {
    sidecar <- paste0(tools::file_path_sans_ext(path), ".json")
    if (!file.exists(sidecar)) stop("Matching JSON file not found: ", basename(sidecar))
    if (!requireNamespace("jsonlite", quietly = TRUE)) stop("Install jsonlite to read TSV/JSON recordings.")
    metadata <- tryCatch(jsonlite::fromJSON(sidecar, simplifyVector = FALSE),
                         error = function(e) stop("Cannot read the JSON sidecar: ", conditionMessage(e)))
    if (!is.list(metadata) || !identical(metadata$time$Units, "s")) {
      stop("The JSON sidecar must describe time with Units set to s (seconds).")
    }
    x <- read.delim(path, stringsAsFactors = FALSE, check.names = FALSE,
                    quote = "", comment.char = "", na.strings = "n/a")
    if (!"source_index" %in% names(x)) stop("The TSV must contain source_index.")
    if (!all(names(x) %in% names(metadata))) stop("The JSON must describe every TSV column.")
    metadata_md5 <- unname(tools::md5sum(sidecar))
  } else if (extension == "csv") {
    x <- read.csv(path, stringsAsFactors = FALSE, check.names = FALSE)
  } else stop("Choose a task TSV (with matching JSON) or an original CSV.")
  required <- c("type", "session", "key_pressed", "ID", "time")
  if (!all(required %in% names(x))) stop("This recording does not have the required task columns.")
  if (anyNA(x[c("type", "session", "key_pressed", "ID")])) stop("Task event columns must not contain missing values.")
  if (!is.numeric(x$time) || any(!is.finite(x$time))) stop("All timestamps must be finite numbers.")
  x$source_row <- seq_len(nrow(x))
  x$block <- NA_integer_
  x$time_in_block_s <- NA_real_
  bounds <- lapply(1:4, function(b) {
    a <- x$time[x$type == paste0("start_session_", b)]
    end_label <- if (b < 4) paste0("start_pause_", b) else "end_session_4"
    e <- x$time[x$type == end_label]
    if (length(a) != 1L || length(e) != 1L || e <= a) {
      stop(paste("Block", b, "needs exactly one valid start and stop marker."))
    }
    data.frame(block = b, start_s = a, end_s = e, duration_s = e - a)
  })
  bounds <- do.call(rbind, bounds)
  if (any(bounds$start_s[-1] < head(bounds$end_s, -1))) stop("Block boundaries overlap.")
  for (b in 1:4) {
    ix <- which(x$type == "key_press" & x$time >= bounds$start_s[b] & x$time < bounds$end_s[b])
    x$block[ix] <- b
    x$time_in_block_s[ix] <- x$time[ix] - bounds$start_s[b]
  }
  ids <- function(text) paste(sort(unique(unlist(regmatches(tolower(text), gregexpr("utm[0-9]+", tolower(text)))))), collapse = "|")
  list(events = x, bounds = bounds, filename = label,
       md5 = unname(tools::md5sum(path)),
       metadata = metadata, metadata_md5 = metadata_md5,
       logged_ids = paste(unique(x$ID[x$type == "key_press"]), collapse = "; "),
       id_mismatch = ids(label) != ids(x$ID),
       outside = sum(x$type == "key_press" & is.na(x$block)),
       unexpected = sum(x$type == "key_press" & !x$key_pressed %in% c("z", "m")),
       backward_steps = sum(diff(x$time) < 0))
}

refresh_alignment <- function(d) {
  d$adjusted_tap <- seq_len(nrow(d))
  d$press_z <- d$adjusted_tap
  d$press_m <- d$adjusted_tap
  d$absolute_difference_ms <- abs(d$time_z - d$time_m) * 1000
  rownames(d) <- NULL
  d
}

initial_alignment <- function(recording, block) {
  x <- recording$events
  x <- x[!is.na(x$block) & x$block == block & x$type == "key_press", ]
  side <- function(key) {
    q <- x[x$key_pressed == key, ]
    q[order(q$time, q$source_row), ]
  }
  z <- side("z"); m <- side("m")
  ix <- seq_len(max(nrow(z), nrow(m)))
  d <- data.frame(block = rep(block, length(ix)),
    original_press_z = seq_len(nrow(z))[ix], source_row_z = z$source_row[ix], time_z = z$time_in_block_s[ix],
    original_press_m = seq_len(nrow(m))[ix], source_row_m = m$source_row[ix], time_m = m$time_in_block_s[ix],
    review_status = rep("not screened", length(ix)),
    expected_ms = rep(NA_real_, length(ix)), sd_ms = rep(NA_real_, length(ix)), threshold_ms = rep(NA_real_, length(ix)))
  refresh_alignment(d)
}

validate_settings <- function(settings) {
  threshold <- settings$threshold_ms
  if (length(threshold) != 1L || !is.numeric(threshold) ||
      !is.finite(threshold) || threshold <= 0) {
    stop("Threshold must be a positive number in milliseconds.")
  }
}

new_review <- function(recording, block, reviewer, settings = list(threshold_ms = 100)) {
  validate_settings(settings)
  if (!nzchar(trimws(reviewer))) stop("Enter a reviewer name or initials first.")
  d <- initial_alignment(recording, block)
  if (!nrow(d)) stop("There are no z or m presses in this block.")
  if (recording$unexpected > 0) stop("Unexpected keys were recorded. Ask the supervisor to inspect this file first.")
  id <- paste0(format(Sys.time(), "%Y%m%d_%H%M%S"), "_", sprintf("%06d", sample.int(999999, 1)))
  s <- list(version = APP_VERSION, id = id, recording = recording, block = block,
            reviewer = trimws(reviewer), settings = settings, raw = d, data = d,
            # Retained for compatibility with checkpoints created by version 1.0.0.
            cursor = 1L, baseline = numeric(), pending = NULL, history = list(),
            log = data.frame(), escalations = integer(), completed = FALSE, scan_finished = FALSE,
            created = format(Sys.time(), tz = "UTC", usetz = TRUE))
  advance_review(s)
}

advance_review <- function(s) {
  
  s$pending <- NULL
  s$scan_finished <- FALSE
  
  while (s$cursor <= nrow(s$data)) {
    
    i <- s$cursor
    difference <- s$data$absolute_difference_ms[i]
    
    # Laat een ontbrekende partnerpress beoordelen.
    if (!is.finite(difference)) {
      
      s$pending <- list(
        row = i,
        kind = "unmatched",
        key = if (is.na(s$data$time_z[i])) "z" else "m"
      )
      
      s$data$review_status[i] <- "unmatched: review required"
      return(s)
    }
    
    # Compare the absolute difference with the fixed threshold in milliseconds.
    threshold <- s$settings$threshold_ms
    s$data$threshold_ms[i] <- threshold
    
    if (difference > threshold) {
      
      s$pending <- list(
        row = i,
        kind = "difference",
        key = if (s$data$time_z[i] > s$data$time_m[i]) "z" else "m"
      )
      
      s$data$review_status[i] <- "flagged: review required"
      return(s)
    }
    
    s$data$review_status[i] <- "within threshold"
    s$cursor <- i + 1L
  }
  
  s$scan_finished <- TRUE
  s
}

insert_gap <- function(d, row, key) {
  if (!key %in% c("z", "m") || row < 1L || row > nrow(d)) stop("Invalid proposed gap.")
  if (anyNA(c(d$time_z[row], d$time_m[row]))) stop("Cannot insert a gap into an already unmatched pair.")
  n <- nrow(d); old <- d
  d[n + 1L, ] <- NA
  d$block[n + 1L] <- old$block[n]
  cols <- paste0(c("original_press_", "source_row_", "time_"), key)
  ix <- seq.int(row, n)
  d[ix + 1L, cols] <- old[ix, cols]
  d[row, cols] <- NA
  d$review_status[ix] <- "not screened"
  d$review_status[n + 1L] <- "not screened"
  for (col in c("expected_ms", "sd_ms", "threshold_ms")) d[seq.int(row, n + 1L), col] <- NA_real_
  d$review_status[row] <- paste("approved gap for", key)
  d <- d[!is.na(d$time_z) | !is.na(d$time_m), ]
  refresh_alignment(d)
}

snapshot_review <- function(s) s[c("data", "cursor", "baseline", "pending", "escalations", "completed", "scan_finished")]

audit_row <- function(s, action, note) {
  i <- if (is.null(s$pending)) NA_integer_ else s$pending$row
  d <- s$data
  get <- function(col) if (is.na(i)) NA else d[[col]][i]
  data.frame(event = nrow(s$log) + 1L, utc = format(Sys.time(), tz = "UTC", usetz = TRUE),
    reviewer = s$reviewer, action = action, adjusted_tap = i,
    original_press_z = get("original_press_z"), original_press_m = get("original_press_m"),
    difference_ms = get("absolute_difference_ms"), threshold_ms = get("threshold_ms"),
    note = note, stringsAsFactors = FALSE)
}

apply_decision <- function(s, action, note = "") {
  if (is.null(s$pending)) stop("There is no pending decision.")
  # Translate decision names from early checkpoints to the current fixed-threshold workflow.
  if (action %in% c("keep_include", "keep_exclude")) action <- "keep"
  if (!action %in% c("gap_z", "gap_m", "keep", "escalate", "confirm_unmatched")) stop("Unknown decision.")
  if (action == "escalate" && !nzchar(trimws(note))) stop("Add a short note for the supervisor.")
  if (s$pending$kind == "unmatched" && !action %in% c("confirm_unmatched", "escalate")) stop("This row already has an unmatched press.")
  if (s$pending$kind != "unmatched" && action == "confirm_unmatched") stop("This pair is complete.")
  i <- s$pending$row
  s$history[[length(s$history) + 1L]] <- snapshot_review(s)
  s$log <- rbind(s$log, audit_row(s, action, note))
  if (startsWith(action, "gap_")) {
    s$data <- insert_gap(s$data, i, sub("gap_", "", action))
  } else {
    s$data$review_status[i] <- switch(action,
      keep = "pairing kept unchanged",
      escalate = "supervisor review required",
      confirm_unmatched = "confirmed unmatched")
    if (action == "escalate") s$escalations <- c(s$escalations, i)
  }
  s$cursor <- i + 1L
  s$scan_finished <- FALSE
  s$completed <- FALSE
  check_conservation(s$raw, s$data)
  advance_review(s)
}

undo_review <- function(s) {
  if (!length(s$history)) stop("There are no decisions to undo.")
  entry <- audit_row(s, "undo", "Reverted the most recent active decision or completion; earlier log entries are retained.")
  last <- s$history[[length(s$history)]]
  s$history <- head(s$history, -1L)
  for (key in names(last)) s[[key]] <- last[[key]]
  s$log <- rbind(s$log, entry)
  s
}

complete_review <- function(s) {
  if (!is.null(s$pending) || !s$scan_finished) stop("Resolve the pending decisions first.")
  if (length(s$escalations)) stop("This block needs supervisor review and cannot be marked complete.")
  s$history[[length(s$history) + 1L]] <- snapshot_review(s)
  s$log <- rbind(s$log, audit_row(s, "complete", "Reviewer confirmed full-block visual inspection."))
  s$completed <- TRUE
  s
}

check_conservation <- function(raw, cleaned) {
  for (key in c("z", "m")) {
    cols <- paste0(c("original_press_", "source_row_", "time_"), key)
    a <- raw[!is.na(raw[[cols[1]]]), cols, drop = FALSE]
    b <- cleaned[!is.na(cleaned[[cols[1]]]), cols, drop = FALSE]
    rownames(a) <- rownames(b) <- NULL
    if (!identical(a, b)) stop("Integrity check failed: recorded presses changed.")
  }
  invisible(TRUE)
}

public_alignment <- function(d) {
  data.frame(Tap = d$adjusted_tap, Press_z = d$press_z, Time_z_s = d$time_z,
    Press_m = d$press_m, Time_m_s = d$time_m,
    Absolute_difference_ms = d$absolute_difference_ms, Threshold_ms = d$threshold_ms,
    Status = d$review_status)
}

save_checkpoint <- function(s, directory) {
  dir.create(directory, recursive = TRUE, showWarnings = FALSE)
  # Immutable checkpoints preserve the last good save if a later save fails.
  label <- gsub("[^A-Za-z0-9_-]", "_", paste0(tools::file_path_sans_ext(s$recording$filename), "_block", s$block, "_", s$reviewer))
  path <- tempfile(paste0(label, "_", s$id, "_"), tmpdir = directory, fileext = ".rds")
  saveRDS(s, path)
  if (!file.exists(path)) stop("Checkpoint could not be saved.")
  normalizePath(path, winslash = "/", mustWork = TRUE)
}

validate_checkpoint <- function(s) {
  if (!is.list(s) || !s$version %in% c("1.0.0", "1.0.1", APP_VERSION) ||
      !all(c("raw", "data", "settings", "recording", "reviewer", "id", "history", "cursor", "baseline") %in% names(s))) stop("This is not a compatible review checkpoint.")
  validate_settings(s$settings)
  check_conservation(s$raw, s$data)
  if (!identical(s$raw, initial_alignment(s$recording, s$block))) stop("Checkpoint source does not match its original comparison.")
  invisible(TRUE)
}

export_tables <- function(s) {
  
  d <- public_alignment(s$data)
  d$source_file <- s$recording$filename
  d$block <- s$block
  
  status <- if (s$completed) {
    "complete"
  } else if (length(s$escalations)) {
    "supervisor review required"
  } else {
    "in progress"
  }
  
  metadata <- data.frame(
    field = c(
      "review_id", "app_version", "reviewer",
      "source_file", "source_md5", "logged_IDs",
      "block", "status", "threshold_ms",
      "outside_block_presses", "created_UTC", "method"
    ),
    value = as.character(c(
      s$id, s$version, s$reviewer,
      s$recording$filename, s$recording$md5,
      s$recording$logged_ids,
      s$block, status, s$settings$threshold_ms,
      s$recording$outside, s$created,
      "Absolute difference > fixed threshold in milliseconds."
    ))
  )
  
  log <- s$log
  
  if (!ncol(log)) {
    log <- data.frame(note = "No reviewer decisions yet")
  }
  
  list(
    Reviewed_alignment = d,
    Original_comparison = s$raw,
    Provenance = s$data,
    Decisions = log,
    Metadata = metadata,
    Outside_block_events = s$recording$events[
      s$recording$events$type == "key_press" &
        is.na(s$recording$events$block),
    ]
  )
}

draw_alignment <- function(d, duration, focus = NULL, title = "Alignment", xlim = NULL) {
  if (is.null(xlim)) xlim <- c(0, duration)
  plot(NA, xlim = xlim, ylim = c(0.55, 2.55), xlab = "Seconds since block start", ylab = "", yaxt = "n", main = title)
  axis(2, at = c(1, 2), labels = c("m | right", "z | left"), las = 1, cex.axis = .85)
  abline(h = c(1, 2), col = "#dbe3eb")
  abline(v = pretty(xlim), col = "#edf1f5")
  if (!is.null(focus) && focus <= nrow(d)) {
    times <- c(d$time_z[focus], d$time_m[focus]); times <- times[is.finite(times)]
    if (length(times)) rect(min(times) - .04, .65, max(times) + .04, 2.4, col = "#fff0cf", border = NA)
  }
  both <- which(is.finite(d$time_z) & is.finite(d$time_m) & pmax(d$time_z, d$time_m) >= xlim[1] & pmin(d$time_z, d$time_m) <= xlim[2])
  if (length(both)) segments(d$time_z[both], rep(2, length(both)), d$time_m[both], rep(1, length(both)), col = "#b4c0ce")
  for (key in c("z", "m")) {
    time <- d[[paste0("time_", key)]]
    other <- d[[paste0("time_", if (key == "z") "m" else "z")]]
    y <- if (key == "z") 2 else 1
    colour <- if (key == "z") "#176b9b" else "#b45309"
    ix <- which(is.finite(time) & time >= xlim[1] & time <= xlim[2])
    if (length(ix)) {
      points(time[ix], rep(y, length(ix)), pch = 16, col = colour, cex = .8)
      text(time[ix], rep(y + .22, length(ix)), d$adjusted_tap[ix], col = colour, cex = .75)
    }
    gaps <- which(is.na(time) & is.finite(other) & other >= xlim[1] & other <= xlim[2])
    if (length(gaps)) {
      # A missing label is placed above/below the partner for readability only.
      # It is not an estimated timestamp and is never stored as an observation.
      text(other[gaps], rep(if (key == "z") y + .42 else y - .32, length(gaps)), paste0(d$adjusted_tap[gaps], " missing"), col = "#a33131", cex = .7)
    }
  }
}

# A workspace contains immutable snapshots of complete dyad review state.
dyad_label <- function(recording) {
  ids <- sort(unique(unlist(regmatches(tolower(recording$filename), gregexpr("utm[0-9]+", tolower(recording$filename))))))
  if (length(ids) != 2L) stop("The recording filename must identify two UTM participants.")
  paste0("dyad-", paste0(ids, collapse = ""))
}
new_dyad <- function(recording) {
  list(format = "dyad-review-1", id = paste0(format(Sys.time(), "%Y%m%d%H%M%S"), "-", sample.int(999999,1)),
       dyad = dyad_label(recording), recording = recording, rounds = vector("list",4), active = 1L,
       updated = "", exported = NULL)
}
validate_dyad <- function(d) {
  if (!identical(d$format, "dyad-review-1") || length(d$rounds)!=4L) stop("Invalid dyad checkpoint.")
  for (b in 1:4) if (!is.null(d$rounds[[b]])) {
    s <- d$rounds[[b]]; validate_checkpoint(s)
    if (s$block != b || !identical(s$recording$md5,d$recording$md5)) stop("Checkpoint contains a different recording or round.")
  }
  invisible(TRUE)
}
save_dyad <- function(d, work_dir) {
  validate_dyad(d)
  if (!nzchar(trimws(work_dir))) stop("Choose a writable work folder first.")
  directory <- file.path(work_dir,"review_progress",d$dyad,d$id)
  dir.create(directory,recursive=TRUE,showWarnings=FALSE)
  tmp <- tempfile("snapshot-",tmpdir=directory,fileext=".tmp")
  final <- sub("[.]tmp$",".rds",tmp)
  saveRDS(d,tmp)
  validate_dyad(readRDS(tmp))
  if (!file.rename(tmp,final)) stop("Could not save progress. The previous snapshot is unchanged.")
  normalizePath(final,winslash="/")
}
find_dyad_reviews <- function(recording, work_dir) {
  folder <- file.path(work_dir,"review_progress",dyad_label(recording))
  paths <- list.files(folder,pattern="[.]rds$",full.names=TRUE,recursive=TRUE)
  paths <- paths[order(file.info(paths)$mtime,decreasing=TRUE)]
  seen <- character(); result <- character()
  for (p in paths) {
    d <- tryCatch({x<-readRDS(p);validate_dyad(x);x},error=function(e) NULL)
    if (is.null(d) || !identical(d$recording$md5,recording$md5) ||
        !identical(d$recording$metadata_md5,recording$metadata_md5) || d$id %in% seen) next
    seen <- c(seen,d$id)
    reviewers <- unique(vapply(Filter(Negate(is.null),d$rounds),function(s)s$reviewer,character(1)))
    label <- paste(d$id,paste(reviewers,collapse=", "),d$updated,sep=" | ")
    result <- c(result,setNames(p,label))
  }
  result
}
dyad_complete <- function(d) {
  !is.null(d) && all(vapply(d$rounds,function(s) !is.null(s) && isTRUE(s$completed) &&
      isTRUE(s$scan_finished) && is.null(s$pending) && !length(s$escalations),logical(1)))
}
export_dyad <- function(d, directory) {
  validate_dyad(d)
  if (!dyad_complete(d)) stop("Complete and visually approve all four rounds before exporting.")
  if (!nzchar(trimws(directory))) stop("Choose an export folder.")
  rows <- lapply(d$rounds,function(s) {
    x <- public_alignment(s$data)
    names(x) <- c("tap","press_z","time_z_s","press_m","time_m_s","absolute_difference_ms","threshold_ms","status")
    data.frame(round=s$block,x,check.names=FALSE)
  })
  x <- do.call(rbind,rows)
  descriptions <- c(round="Task round, 1 to 4.",tap="Adjusted dyad tap position; numbering restarts each round.",
    press_z="Adjusted position, including inserted gaps; not the original press ordinal.",time_z_s="Recorded Z timestamp minus round start; n/a for a missing partner.",
    press_m="Adjusted position, including inserted gaps; not the original press ordinal.",time_m_s="Recorded M timestamp minus round start; n/a for a missing partner.",
    absolute_difference_ms="Absolute time difference; n/a if one partner is missing.",threshold_ms="Screening threshold attached to this position; n/a when not screened.",status="Final manual review status. Gaps are presumed missing taps, not directly observed omissions.")
  metadata <- list(TaskName="Finger tapping",Description="Reviewed dyad alignment for four rounds. Missing timestamps are never estimated.",
    SourceFile=d$recording$filename,SourceMD5=d$recording$md5,SourceJSONMD5=d$recording$metadata_md5,
    ReviewID=d$id,AppVersion=APP_VERSION,ExportedUTC=format(Sys.time(),tz="UTC",usetz=TRUE),
    RoundThresholds=lapply(d$rounds,function(s)list(round=s$block,threshold_ms=s$settings$threshold_ms,reviewer=s$reviewer)),
    OutsideRoundPresses=d$recording$outside,OutsideRoundPolicy="Excluded from alignment; retained in original input and review_progress checkpoint.",
    Structure="Project-specific dyad extension to BIDS; audit logs and original press indices remain in the checkpoint.")
  for (n in names(descriptions)) metadata[[n]] <- list(Description=unname(descriptions[n]))
  for(n in c("time_z_s","time_m_s"))metadata[[n]]$Units <- "s"
  for(n in c("absolute_difference_ms","threshold_ms"))metadata[[n]]$Units <- "ms"
  # New export directory prevents silent replacement of previously shared data.
  run <- tempfile(paste0("export-",format(Sys.time(),"%Y%m%d-%H%M%S"),"-"),tmpdir=directory)
  folder <- file.path(run,d$dyad,"beh")
  dir.create(folder,recursive=TRUE,showWarnings=FALSE)
  stem <- file.path(folder,paste0(d$dyad,"_task-fingertapping_desc-reviewed_beh"))
  write.table(x,paste0(stem,".tsv"),sep="\t",quote=FALSE,row.names=FALSE,na="n/a")
  jsonlite::write_json(metadata,paste0(stem,".json"),auto_unbox=TRUE,pretty=TRUE,null="null")
  c(tsv=paste0(stem,".tsv"),json=paste0(stem,".json"))
}
