# Open this file in RStudio and click Run App.
if (dir.exists("library")) .libPaths(c(normalizePath("library"), .libPaths()))
library(shiny)
source(file.path("R", "engine.R"), local = TRUE)

default_raw <- "C:/Users/dme280/OneDrive - Vrije Universiteit Amsterdam/Projects/Autism/fNIRS_autism/Data/GitHub"
default_export <- "C:/Users/dme280/OneDrive - Vrije Universiteit Amsterdam/Projects/Autism/fNIRS_autism/Data/Intermediate/Behavioral/FingerTapping"
checkpoint_dir <- file.path(getwd(), "reviews") # Legacy checkpoints only

ui <- fluidPage(
  tags$head(tags$style(HTML("
    body {background:#f3f6fa;color:#24364b;font-family:Segoe UI,Arial,sans-serif;}
    .container-fluid {max-width:1500px;} .hero {padding:22px 4px 15px;}
    h1 {font-size:29px;font-weight:650;margin:0 0 8px;} h3 {font-size:20px;}
    .well,.panelbox {background:white;border:1px solid #dce4ee;border-radius:10px;box-shadow:none;}
    .panelbox {padding:18px;margin-bottom:16px;} .well {padding:20px;}
    .btn {white-space:normal;border-radius:6px;margin-bottom:5px;}
    .btn-primary {background:#176b82;border-color:#176b82;}
    .notice {border-left:4px solid #d49322;background:#fff8e8;padding:12px;margin:10px 0;}
    .good {border-left:4px solid #36836b;background:#eff8f3;padding:12px;overflow-wrap:anywhere;}
    .muted {color:#576b80;font-size:13px;} .status {font-weight:600;font-size:17px;}
    .tablewrap {overflow:auto;max-height:480px;font-size:13px;}
    th {background:#edf3f8;position:sticky;top:0;} .tab-content {padding-top:15px;}
    .shiny-output-error {color:#a33131;} label {font-weight:600;}
  "))),
  div(class = "hero", h1("Finger tapping | Review desk"),
      p("Inspect the timing. Preview an adjustment. Decide one pair at a time.")),
  sidebarLayout(
    sidebarPanel(width = 3,
      h3("1. Open a dyad"),
      textInput("reviewer", "Your name or initials"),
      textInput("work_dir", "Work folder (local progress)", value = getwd()),
      textInput("folder", "Data folder (dyad folders or original CSVs)", value = default_raw),
      actionButton("scan", "Find recordings"),
      selectInput("file", "Recording", choices = character()),
      selectInput("block", "Block", choices = 1:4),
      checkboxInput("identity_ack", "Supervisor has checked any filename / ID discrepancy", FALSE),
      tags$details(tags$summary("Screening settings | agree with supervisor"),
                   numericInput(
                     "threshold_ms",
                     "Maximum time difference (ms)",
                     value = 100,
                     min = 1,
                     step = 10
                   ),
        p(class = "muted", "Every complete pair is screened from the first tap using this fixed threshold. The threshold is stored with the review.")),
      actionButton("start", "Open selected round", class = "btn-primary"),
      uiOutput("round_status"),
      selectInput("dyad_save", "Previous reviews for this dyad", choices=character()),
      actionButton("resume_dyad", "Resume selected dyad review"),
      actionButton("new_dyad_review", "Start a separate review"),
      actionButton(
        "restart_threshold",
        "Apply new threshold and restart"
      ),
      hr(), h3("Import an older single-round review"),
      actionButton("refresh_saves", "Refresh checkpoints"),
      selectInput("checkpoint", "Saved checkpoint", choices = character()),
      actionButton("resume", "Resume selected checkpoint"),
      hr(), h3("Save and export"),
      p(class = "muted", "Run locally in R/RStudio. Each decision saves all round progress in your work folder/review_progress. Export requires four reviewed rounds."),
      actionButton("save", "Save checkpoint now"),
      textInput("export_dir", "Export folder", value = default_export),
      uiOutput("export_button"),
      uiOutput("save_status")
    ),
    mainPanel(width = 9,
      uiOutput("active_info"),
      tabsetPanel(id = "tabs",
        tabPanel("Review",
          div(class = "panelbox", uiOutput("decision_panel")),
          uiOutput("plots"),
          div(class = "panelbox", uiOutput("table_heading"),
              p(class = "muted", "Adjusted numbers are shown throughout. Missing times remain blank. Absolute differences are in milliseconds."),
              div(class = "tablewrap", tableOutput("nearby")))
        ),
        tabPanel("Whole block",
          p("Check the entire block before completing the review, including pairs that stayed within the fixed threshold."),
          uiOutput("whole_plot_ui"),
          checkboxInput("whole_checked", "I inspected the entire block, including pairs that were not flagged", FALSE),
          actionButton("complete", "Mark block reviewed", class = "btn-primary"),
          div(class = "tablewrap", tableOutput("all_pairs"))
        ),
        tabPanel("Decision log", p("Original identifiers appear only in this audit view and the exported provenance sheets."),
          div(class = "tablewrap", tableOutput("decision_log"))),
        tabPanel("How to use",
          div(class = "panelbox",
            h3("A guided review"),
            tags$ol(
              tags$li("Enter your initials, find the recordings, choose a recording and block, and select Open block."),
              tags$li("Before opening the block, set the maximum allowed time difference in milliseconds under Screening settings."),
              tags$li("A flag means the absolute time difference exceeds that fixed threshold. It does not prove that a tap is missing."),
              tags$li("Compare the current and proposed plots. Connecting lines show pairings; all labels use adjusted tap numbers."),
              tags$li("Mark a tap as missing only if the proposed alignment makes sense. Otherwise keep the pairing or refer the case to your supervisor."),
              tags$li("After a decision the next flagged pair appears automatically. Use Undo to return to the previous decision."),
              tags$li("Inspect the Whole block tab and mark the round reviewed. Repeat for all four rounds, then export the dyad.")),
            h3("What the symbols mean"),
            p("Blue dots are z presses; orange dots are m presses. A missing label is aligned with its partner for display only: no missing timestamp is estimated. The highlighted area is the pair being reviewed."),
            h3("How the screen works"),
            p("Screening starts at the first pair. For every complete z-m pair, the app calculates the absolute time difference in milliseconds and compares it with the fixed threshold selected when the block was opened. The app pauses whenever the difference exceeds the threshold. It also pauses when either the z or m press is unmatched."),
            p("The threshold is a review aid, not a validated diagnostic cutoff. Changing it starts a new review of the block. The existing review remains available as a saved checkpoint."),
            h3("Saving and handover"),
            p("Every confirmed decision saves all four rounds in the selected local work folder/review_progress. Select the recording and resume a previous dyad review using the left panel. Use one reviewer per review; for independent double review, start separate reviews and compare their exports."),
            p("Exporting does not mark a block complete. A case referred to the supervisor remains in the data and prevents the block from being marked complete. This app reviews one block at a time; it never deletes recorded events or infers participant identity from key order."),
            p("Presses outside the four blocks remain in the source and progress checkpoint. The original TSV, JSON or CSV is never modified.")))
      )
    )
  )
)

server <- function(input, output, session) {
  state <- reactiveVal(NULL)
  dyad <- reactiveVal(NULL)
  active_work <- reactiveVal(NULL)
  found_reviews <- reactiveVal(character())
  inventory <- reactiveVal(character())
  saves <- reactiveVal(character())
  last_save <- reactiveVal("")
  notice <- reactiveVal("")
  approval <- reactiveVal(NULL)
  replacement <- reactiveVal(NULL)

  attempt <- function(expr) tryCatch(expr, error = function(e) {
    if (!inherits(e, "shiny.silent.error")) message("Review action: ", conditionMessage(e))
    showNotification(conditionMessage(e), type = "error", duration = NULL)
    NULL
  })

  refresh_saves <- function() {
    paths <- list.files(checkpoint_dir, pattern = "[.]rds$", full.names = TRUE)
    if (length(paths)) paths <- paths[order(file.info(paths)$mtime, decreasing = TRUE)]
    saves(paths)
    updateSelectInput(session, "checkpoint", choices = setNames(paths, basename(paths)))
  }

  # A mutation becomes active only once it has a durable checkpoint.
  commit <- function(s) {
    validate_checkpoint(s)
    d <- dyad(); req(d)
    if (!identical(d$recording$md5,s$recording$md5)) stop("This round belongs to another recording.")
    d$rounds[[s$block]] <- s; d$active <- s$block
    d$updated <- format(Sys.time(),tz="UTC",usetz=TRUE); d$exported <- NULL
    path <- save_dyad(d, active_work())
    dyad(d)
    state(s)
    last_save(path)
    notice("")
    approval(NULL)
    updateCheckboxInput(session, "whole_checked", value = FALSE)
    updateSelectInput(session, "gap_key", selected = "")
    updateTextAreaInput(session, "note", value = "")
    refresh_saves()
    invisible(s)
  }

  scan_files <- function() {
    folder <- trimws(input$folder)
    if (!dir.exists(folder)) stop("Data folder not found. Check its path.")
    paths <- sort(list.files(folder, pattern = "_task-fingertapping_beh[.]tsv$",
                             full.names = TRUE, recursive = TRUE, ignore.case = TRUE))
    # Raw input only: do not offer derivatives, backups or old source copies.
    paths <- paths[!grepl("/(derivatives|_backups|sourcedata)/", gsub("\\\\", "/", paths))]
    if (!length(paths)) paths <- sort(list.files(folder, pattern = "[.]csv$",
                                                full.names = TRUE, ignore.case = TRUE))
    if (!length(paths)) stop("No raw finger-tapping TSV files or original CSV files found.")
    inventory(paths)
    hashes <- unname(tools::md5sum(paths))
    duplicated_content <- duplicated(hashes) | duplicated(hashes, fromLast = TRUE)
    labels <- paste0(basename(paths), ifelse(duplicated_content, " [identical-content copy exists]", ""))
    updateSelectInput(session, "file", choices = setNames(paths, labels))
    if (any(duplicated_content)) showNotification("Identical-content files are labelled. Check with your supervisor before reviewing both copies.", duration = 12)
  }

  observeEvent(TRUE, { attempt(scan_files()); refresh_saves() }, once = TRUE)
  observeEvent(input$scan, attempt(scan_files()))
  observeEvent(input$file, updateCheckboxInput(session, "identity_ack", value = FALSE))
  observeEvent(input$refresh_saves, refresh_saves())

  replace_or_confirm <- function(s) {
    if (is.null(state())) { commit(s); return(invisible(NULL)) }
    replacement(s)
    showModal(modalDialog(title = "Switch review?",
      "Your current review is saved. Opening another review replaces the screen; it does not delete your checkpoint.",
      footer = tagList(modalButton("Stay here"), actionButton("switch_confirm", "Switch review", class = "btn-primary"))))
  }

  refresh_dyad_reviews <- function() {
    req(input$file, input$work_dir)
    rec <- read_recording(input$file)
    choices <- find_dyad_reviews(rec,trimws(input$work_dir))
    found_reviews(choices)
    updateSelectInput(session,"dyad_save",choices=choices)
  }
  observeEvent(list(input$file,input$work_dir),attempt(refresh_dyad_reviews()))
  open_round <- function(d, b, work) {
    if (!nzchar(trimws(input$reviewer))) stop("Enter your name or initials.")
    s <- d$rounds[[b]]
    if (is.null(s)) s <- new_review(d$recording,b,input$reviewer,list(threshold_ms=input$threshold_ms))
    if (!identical(s$reviewer,trimws(input$reviewer))) {
      s$log <- rbind(s$log,audit_row(s,"resume",paste("Previously reviewed by",s$reviewer)))
      s$reviewer <- trimws(input$reviewer)
    }
    d$rounds[[b]] <- s;d$active <- b;d$updated <- format(Sys.time(),tz="UTC",usetz=TRUE)
    path <- save_dyad(d,work)
    active_work(work);dyad(d);state(s);last_save(path);notice("")
    approval(NULL);replacement(NULL)
    updateSelectInput(session,"block",selected=b)
    updateNumericInput(session,"threshold_ms",value=s$settings$threshold_ms)
    updateCheckboxInput(session,"whole_checked",value=FALSE)
    updateSelectInput(session,"gap_key",selected="")
    updateTextAreaInput(session,"note",value="")
  }
  selected_recording <- function() {
    req(input$file)
    rec <- read_recording(input$file)
    if(rec$id_mismatch && !isTRUE(input$identity_ack)) stop("Ask your supervisor to check the filename / ID discrepancy, then acknowledge it.")
    rec
  }
  observeEvent(input$start,attempt({
    rec <- selected_recording(); d <- dyad()
    if(is.null(d) || !identical(d$recording$md5,rec$md5) || !identical(d$recording$metadata_md5,rec$metadata_md5)) {
      matches <- find_dyad_reviews(rec,trimws(input$work_dir))
      if(length(matches)) { refresh_dyad_reviews(); stop("Saved progress found. Choose Resume selected dyad review, or Start a separate review.") }
      d <- new_dyad(rec)
      open_round(d,as.integer(input$block),trimws(input$work_dir))
    } else open_round(d,as.integer(input$block),active_work())
  }))
  observeEvent(input$new_dyad_review,attempt({
    selected_recording()
    showModal(modalDialog(title="Start a separate review?", "Existing reviews will remain available.",
      footer=tagList(modalButton("Cancel"),actionButton("confirm_new_dyad","Start new review"))))
  }))
  observeEvent(input$confirm_new_dyad,attempt({
    open_round(new_dyad(selected_recording()),1L,trimws(input$work_dir));removeModal();refresh_dyad_reviews()
  }))
  observeEvent(input$resume_dyad,attempt({
    rec <- selected_recording();req(input$dyad_save)
    if(!input$dyad_save %in% find_dyad_reviews(rec,trimws(input$work_dir))) stop("Refresh the available reviews first.")
    d <- readRDS(input$dyad_save);validate_dyad(d)
    open_round(d,d$active,trimws(input$work_dir))
  }))
  output$round_status <- renderUI({
    d <- dyad(); req(d)
    tagList(strong(d$dyad),tags$ul(lapply(1:4,function(b) {
      s <- d$rounds[[b]]
      tags$li(paste("Round",b,if(is.null(s)) "not started" else if(isTRUE(s$completed)) "reviewed" else "in progress"))
    })))
  })
  output$export_button <- renderUI({
    if(dyad_complete(dyad())) actionButton("export","Export dyad: TSV + JSON",class="btn-primary")
    else p("Export becomes available after all four rounds are marked reviewed.")
  })

  observeEvent(input$restart_threshold, attempt({
    
    current <- state()
    req(current)
    
    restarted <- new_review(
      recording = current$recording,
      block = current$block,
      reviewer = current$reviewer,
      settings = list(
        threshold_ms = input$threshold_ms
      )
    )
    
    replace_or_confirm(restarted)
  }))
  
  observeEvent(input$resume, attempt({
    req(input$checkpoint)
    if (!input$checkpoint %in% saves()) stop("Select an available checkpoint.")
    s <- readRDS(input$checkpoint);validate_checkpoint(s)
    if(!nzchar(trimws(input$reviewer))) stop("Enter your name or initials.")
    d <- dyad()
    if(is.null(d)) {
      d <- new_dyad(s$recording)
      open_round(d,s$block,trimws(input$work_dir))
    }
    if(!identical(d$recording$md5,s$recording$md5)) stop("Open a separate review for this source recording before importing it.")
    s$reviewer <- trimws(input$reviewer)
    replace_or_confirm(s)
  }))

  observeEvent(input$switch_confirm, attempt({
    req(replacement())
    s <- replacement(); replacement(NULL)
    commit(s); removeModal()
    updateTabsetPanel(session, "tabs", selected = "Review")
  }))

  proposal <- reactive({
    s <- state(); req(s, s$pending)
    if (s$pending$kind != "difference") return(NULL)
    key <- input$gap_key
    req(key %in% c("z", "m"))
    d <- insert_gap(s$data, s$pending$row, key)
    d$review_status[s$pending$row] <- paste("proposed gap for", key)
    d
  })

  output$active_info <- renderUI({
    s <- state()
    if (is.null(s)) return(div(class = "panelbox", h3("Open a dyad and select a round"), p("Enter your initials and open a recording on the left. No pairing changes happen without your decision.")))
    label <- if (s$completed) "Reviewed" else if (length(s$escalations)) "Supervisor review needed" else if (s$scan_finished) "Screen finished | visual check required" else "Review in progress"
    div(class = "panelbox", div(class = "status", label),
      strong(paste(s$recording$filename, "| Block", s$block)),
      p(class="muted",paste("Active work folder:",active_work())),
      p(
        class = "muted",
        paste(
          "Reviewer:", s$reviewer,
          "| Fixed threshold:", s$settings$threshold_ms, "ms"
        )
      ),
      if (s$recording$id_mismatch) div(class = "notice", paste("ID discrepancy acknowledged. Logged IDs:", s$recording$logged_ids)),
      if (s$recording$outside > 0) p(class = "muted", paste(s$recording$outside, "presses outside the four blocks are retained in the source and progress checkpoint.")))
  })

  output$decision_panel <- renderUI({
    s <- state(); req(s)
    undo <- actionButton("undo", "Undo last decision")
    if (is.null(s$pending)) return(tagList(
      h3(if (s$completed) "This block is marked reviewed" else "No further flagged pairs"),
      p(if (length(s$escalations)) "Save this review for your supervisor. Uncertain cases remain in the data." else "Open Whole block to inspect every press before marking the review complete."), undo))
    i <- s$pending$row
    header <- h3(paste("2. Review adjusted tap", i))
    note <- textAreaInput(
      "note",
      "Note (optional)",
      rows = 2
    )
    if (s$pending$kind == "unmatched") {
      return(tagList(
        header,
        p(paste("This row has no matching", s$pending$key, "press.")),
        note,
        actionButton("confirm_unmatched", "Keep unmatched press"),
        actionButton("escalate", "Refer to supervisor"),
        undo
      ))
    }
    tagList(header,
            div(
              class = "notice",
              sprintf(
                "Absolute time difference: %.1f ms. Fixed threshold: %.1f ms.",
                s$data$absolute_difference_ms[i],
                s$data$threshold_ms[i]
              )
            ),
            p("Inspect the timing and choose whether to mark a tap as missing, keep the pairing, or refer the case to your supervisor."),
      selectInput(
        "gap_key",
        "Which key has a missing tap?",
        choices = c("Choose..." = "", "z" = "z", "m" = "m"),
        selected = ""
      ),
      note,
      actionButton("approve", "Mark as missing"),
      actionButton("keep", "Keep pairing"),
      actionButton("escalate", "Refer to supervisor"),
      undo)
  })

  observeEvent(input$approve, attempt({
    s <- state()
    req(s, s$pending)
    
    if (!isTRUE(input$gap_key %in% c("z", "m"))) {
      stop("Choose z or m before marking a tap as missing.")
    }
    
    req(proposal())
    
    next_state <- apply_decision(
      s,
      paste0("gap_", input$gap_key),
      input$note
    )
    
    commit(next_state)
  }))

  observeEvent(input$approve_confirm, attempt({
    s <- state(); a <- approval(); req(s, a)
    if (!identical(s$id, a$id) || s$cursor != a$cursor || nrow(s$log) != a$events) stop("The review has changed. Inspect the current proposal again.")
    next_state <- apply_decision(s, a$action, a$note)
    commit(next_state); removeModal()
  }))

  decision_dialog <- function(action, explanation) {
    s <- state(); req(s, s$pending)
    if (action == "escalate" && !nzchar(trimws(input$note))) stop("Add a short note for your supervisor first.")
    approval(list(id = s$id, cursor = s$cursor, events = nrow(s$log), action = action, note = input$note))
    showModal(modalDialog(title = paste("Confirm decision for adjusted tap", s$cursor), explanation,
      footer = tagList(modalButton("Back to review"), actionButton("approve_confirm", "Confirm and find next flag", class = "btn-primary"))))
  }
  observeEvent(input$keep, attempt({
    s <- state()
    req(s, s$pending)
    
    next_state <- apply_decision(
      s,
      "keep",
      input$note
    )
    
    commit(next_state)
  }))
  observeEvent(
    input$escalate,
    attempt(decision_dialog(
      "escalate",
      "Keep the current data unchanged and mark this case for supervisor review."
    ))
  )
  observeEvent(
    input$confirm_unmatched,
    attempt(decision_dialog(
      "confirm_unmatched",
      "Keep this unmatched press unchanged."
    ))
  )
  observeEvent(
    input$undo,
    attempt(commit(undo_review(state())))
  )

  output$plots <- renderUI({
    s <- state(); req(s)
    tagList(div(class = "panelbox", plotOutput("current_plot", height = "240px")),
      if (!is.null(s$pending) && s$pending$kind == "difference")
        div(class = "panelbox", plotOutput("proposed_plot", height = "240px")))
  })

  focus_limits <- reactive({
    s <- state(); req(s)
    duration <- s$recording$bounds$duration_s[s$block]
    if (is.null(s$pending)) return(c(0, min(duration, 5)))
    i <- s$pending$row
    centre <- mean(c(s$data$time_z[i], s$data$time_m[i]), na.rm = TRUE)
    c(max(0, centre - 1.5), min(duration, centre + 2.2))
  })

  output$current_plot <- renderPlot({
    s <- state(); req(s)
    par(mar = c(4, 5, 3, 1))
    draw_alignment(s$data, s$recording$bounds$duration_s[s$block],
      if (!is.null(s$pending)) s$pending$row else NULL,
      "Current alignment | adjusted tap numbers", focus_limits())
  }, res = 100)
  output$proposed_plot <- renderPlot({
    s <- state(); d <- proposal(); req(s, d)
    par(mar = c(4, 5, 3, 1))
    draw_alignment(d, s$recording$bounds$duration_s[s$block], s$pending$row,
      paste("Preview only | missing", input$gap_key, "| updated numbers"), focus_limits())
  }, res = 100)

  output$nearby <- renderTable({
    s <- state(); req(s)
    d <- s$data
    if (!is.null(s$pending) &&
        s$pending$kind == "difference" &&
        isTRUE(input$gap_key %in% c("z", "m"))) {
      d <- proposal()
    }
    req(d)
    i <- if (is.null(s$pending)) 1L else s$pending$row
    public_alignment(d)[seq.int(max(1L, i - 3L), min(nrow(d), i + 7L)), ]
  }, digits = 3, na = "", rownames = FALSE, striped = TRUE)

  output$table_heading <- renderUI({
    s <- state()
    req(s)
    
    show_preview <- !is.null(s$pending) &&
      s$pending$kind == "difference" &&
      isTRUE(input$gap_key %in% c("z", "m"))
    
    h3(if (show_preview) {
      "Preview table | not yet approved"
    } else {
      "Current alignment"
    })
  })

  output$whole_plot_ui <- renderUI({
    s <- state(); req(s)
    n <- ceiling(s$recording$bounds$duration_s[s$block] / 4)
    plotOutput("whole_plot", height = paste0(max(600, n * 160), "px"))
  })
  output$whole_plot <- renderPlot({
    s <- state(); req(s)
    duration <- s$recording$bounds$duration_s[s$block]
    n <- max(1L, ceiling((duration - .05) / 4))
    par(mfrow = c(n, 1), mar = c(3, 5, 2, 1))
    for (j in seq_len(n)) draw_alignment(s$data, duration,
      title = paste("Adjusted alignment |", (j - 1L) * 4, "seconds onward"),
      xlim = c((j - 1L) * 4, if (j == n) duration else j * 4))
  }, res = 100)
  output$all_pairs <- renderTable({ req(state()); public_alignment(state()$data) }, digits = 3, na = "", striped = TRUE)
  output$decision_log <- renderTable({ req(state()); state()$log }, digits = 3, na = "", striped = TRUE)

  observeEvent(input$complete, attempt({
    req(state())
    if (!isTRUE(input$whole_checked)) stop("Inspect the whole block and check the confirmation box first.")
    if (state()$completed) stop("This block is already marked reviewed.")
    commit(complete_review(state()))
    showNotification("Block marked reviewed and checkpoint saved.", type = "message")
  }))

  observeEvent(input$save, attempt({ req(state()); commit(state()); showNotification("Checkpoint saved.") }))
  observeEvent(input$export, attempt({
    d <- dyad();req(d)
    paths <- export_dyad(d,trimws(input$export_dir))
    d$exported <- paths
    path <- save_dyad(d,active_work());dyad(d);last_save(path)
    notice(paste("Exported:",paste(paths,collapse=" | ")))
    showNotification("Four reviewed rounds exported as TSV and JSON.",type="message")
  }))
  output$save_status <- renderUI({
    tagList(if (nzchar(last_save())) p(class = "muted", paste("Latest checkpoint:", basename(last_save()))),
      if (nzchar(notice())) div(class = "good", notice()))
  })
}

shinyApp(ui, server)
