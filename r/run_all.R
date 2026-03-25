source(file.path(getwd(), "r", "01_extract_stage_outputs.R"))
source(file.path(getwd(), "r", "02_build_stage_promotion_tables.R"))
source(file.path(getwd(), "r", "03_build_supplementary_results_tables.R"))
source(file.path(getwd(), "r", "04_build_freeze_manifest.R"))
source(file.path(getwd(), "r", "05_render_submission_tables.R"))
source(file.path(getwd(), "r", "06_session_info.R"))

message("MNCH-Climate publication repository build complete.")
