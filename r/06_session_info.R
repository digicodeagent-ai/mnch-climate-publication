source(file.path(getwd(), "r", "00_paths_and_utils.R"))

ensure_dir(env_dir)

session_lines <- capture.output(sessionInfo())
writeLines(session_lines, con = file.path(env_dir, "session_info.txt"))

si <- sessionInfo()
base_pkgs <- si$basePkgs
loaded_other <- names(si$otherPkgs %||% list())
loaded_pkgs <- unique(c(base_pkgs, loaded_other))

package_manifest <- data.frame(
  package = loaded_pkgs,
  stringsAsFactors = FALSE
)

write_csv(package_manifest, file.path(env_dir, "package_manifest.csv"))
