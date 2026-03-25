source(file.path(getwd(), "r", "00_paths_and_utils.R"))

table_registry <- utils::read.csv(
  file.path(manifests_dir, "table_registry.csv"),
  stringsAsFactors = FALSE,
  check.names = FALSE
)

for (idx in seq_len(nrow(table_registry))) {
  row <- table_registry[idx, ]
  csv_path <- file.path(root_dir, row$output_csv)
  md_path <- sub("\\.csv$", ".md", csv_path)
  render_markdown_preview(
    table_id = row$table_id,
    title = row$title,
    csv_path = csv_path,
    md_path = md_path,
    note = paste0("Section ", row$section, "; inputs: ", row$source_inputs)
  )
}

index_path <- file.path(tables_dir, "README.md")
index_lines <- c(
  "# Supplementary Tables",
  "",
  "| Table | Title | CSV | Preview |",
  "| --- | --- | --- | --- |"
)
for (idx in seq_len(nrow(table_registry))) {
  row <- table_registry[idx, ]
  csv_rel <- row[["output_csv"]]
  md_rel <- sub("\\.csv$", ".md", csv_rel)
  index_lines <- c(
    index_lines,
    paste0(
      "| `", row[["table_id"]], "` | ",
      row[["title"]], " | `", csv_rel, "` | `", md_rel, "` |"
    )
  )
}
writeLines(index_lines, con = index_path)
