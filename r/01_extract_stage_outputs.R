source(file.path(getwd(), "r", "00_paths_and_utils.R"))

ensure_dir(manifests_dir)

freeze_paths <- list.files(
  derived_dir,
  recursive = TRUE,
  full.names = TRUE,
  pattern = "\\.csv$"
)

freeze_inventory <- lapply(freeze_paths, function(path) {
  path_parts <- strsplit(relative_path(path), "/")[[1]]
  stage <- if (length(path_parts) >= 3L) path_parts[3] else NA_character_
  data <- utils::read.csv(path, stringsAsFactors = FALSE, check.names = FALSE)
  info <- file.info(path)
  data.frame(
    stage = stage,
    file_name = basename(path),
    relative_path = relative_path(path),
    row_count = nrow(data),
    column_count = ncol(data),
    file_size_bytes = as.numeric(info$size),
    md5 = unname(tools::md5sum(path)),
    stringsAsFactors = FALSE
  )
})

freeze_inventory <- do.call(rbind, freeze_inventory)
freeze_inventory <- freeze_inventory[order(freeze_inventory$stage, freeze_inventory$file_name), ]

write_csv(
  freeze_inventory,
  file.path(manifests_dir, "freeze_inventory.csv")
)
