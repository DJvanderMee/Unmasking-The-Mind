# Run the calculation chunks in the annotated State_attitudes R Markdown using base R.
# From the GitHub data folder: Rscript code/run_State_attitudes_descriptives.R .
# For a fully knitted report, use rmarkdown::render() as explained in the Rmd.
args <- commandArgs(trailingOnly = TRUE)
if (length(args) < 1 || length(args) > 2) stop("Supply the GitHub data root and optionally the batch (default 2025).")
params <- list(project_root = normalizePath(args[1], mustWork = TRUE),
               batch = if (length(args) == 2) args[2] else "2025")
document <- file.path(params$project_root, "code", "State_attitudes_scoring_and_descriptives.Rmd")
lines <- readLines(document, warn = FALSE, encoding = "UTF-8")
in_chunk <- FALSE
code <- character()
for (line in lines) {
  if (grepl("^```\\{r", line)) {
    if (in_chunk) stop("Nested R chunk.")
    in_chunk <- TRUE
  } else if (in_chunk && grepl("^```\\s*$", line)) {
    in_chunk <- FALSE
  } else if (in_chunk) {
    code <- c(code, line)
  }
}
if (in_chunk || !length(code)) stop("Invalid R Markdown chunk structure.")
eval(parse(text = code), envir = environment())
