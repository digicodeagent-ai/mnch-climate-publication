root_dir <- normalizePath(getwd(), winslash = "/", mustWork = FALSE)

`%||%` <- function(x, y) {
  if (is.null(x) || length(x) == 0L) {
    y
  } else {
    x
  }
}

derived_dir <- file.path(root_dir, "derived-data", "step7_freeze")
tables_dir <- file.path(root_dir, "tables")
manifests_dir <- file.path(root_dir, "manifests")
figures_dir <- file.path(root_dir, "figures")
env_dir <- file.path(root_dir, "env")
paper_dir <- file.path(root_dir, "paper")
supplement_dir <- file.path(root_dir, "supplement")

ensure_dir <- function(path) {
  if (!dir.exists(path)) {
    dir.create(path, recursive = TRUE, showWarnings = FALSE)
  }
  invisible(path)
}

relative_path <- function(path) {
  full <- normalizePath(path, winslash = "/", mustWork = FALSE)
  prefix <- paste0(normalizePath(root_dir, winslash = "/", mustWork = FALSE), "/")
  sub(paste0("^", prefix), "", full)
}

stage_file <- function(stage, filename) {
  file.path(derived_dir, stage, filename)
}

read_stage_csv <- function(stage, filename) {
  utils::read.csv(
    stage_file(stage, filename),
    stringsAsFactors = FALSE,
    check.names = FALSE
  )
}

write_csv <- function(data, path) {
  ensure_dir(dirname(path))
  utils::write.csv(data, path, row.names = FALSE, na = "")
  invisible(path)
}

escape_markdown <- function(x) {
  x <- as.character(x)
  x[is.na(x)] <- ""
  x <- gsub("\\|", "\\\\|", x)
  x <- gsub("\n", " ", x, fixed = TRUE)
  x
}

render_markdown_preview <- function(table_id, title, csv_path, md_path, note = NULL, n_preview = 10L) {
  data <- utils::read.csv(csv_path, stringsAsFactors = FALSE, check.names = FALSE)
  preview <- utils::head(data, n_preview)
  con <- file(md_path, open = "wt")
  on.exit(close(con), add = TRUE)

  writeLines(paste0("# ", table_id, ". ", title), con)
  writeLines("", con)
  writeLines(paste0("- Canonical CSV: `", relative_path(csv_path), "`"), con)
  writeLines(paste0("- Rows: `", nrow(data), "`"), con)
  writeLines(paste0("- Columns: `", ncol(data), "`"), con)
  if (!is.null(note) && nzchar(note)) {
    writeLines(paste0("- Note: ", note), con)
  }
  writeLines("", con)

  if (nrow(preview) == 0) {
    writeLines("No rows available.", con)
    return(invisible(md_path))
  }

  header <- paste(paste0("| ", escape_markdown(names(preview)), " "), collapse = "|")
  divider <- paste(rep("| --- ", ncol(preview)), collapse = "") 
  writeLines(paste0(header, "|"), con)
  writeLines(paste0(divider, "|"), con)
  apply(preview, 1, function(row) {
    line <- paste(paste0("| ", escape_markdown(row), " "), collapse = "|")
    writeLines(paste0(line, "|"), con)
  })
  invisible(md_path)
}

combine_ci <- function(lower, upper) {
  paste0("(", lower, " to ", upper, ")")
}

coerce_logical_flag <- function(x) {
  if (is.logical(x)) {
    return(x)
  }
  x <- trimws(as.character(x))
  x[x %in% c("", "NA", "NaN")] <- NA_character_
  truthy <- tolower(x) %in% c("true", "t", "1", "yes", "y")
  falsy <- tolower(x) %in% c("false", "f", "0", "no", "n")
  out <- rep(NA, length(x))
  out[truthy] <- TRUE
  out[falsy] <- FALSE
  out
}
