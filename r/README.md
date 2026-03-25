# R Build Scripts

This directory contains the lightweight base-R build used to assemble the public publication package through `step7`.

Execution order:

1. `01_extract_stage_outputs.R`
2. `02_build_stage_promotion_tables.R`
3. `03_build_supplementary_results_tables.R`
4. `04_build_freeze_manifest.R`
5. `05_render_submission_tables.R`
6. `06_session_info.R`

Use `run_all.R` from the repository root to run the full build:

```bash
Rscript r/run_all.R
```

These scripts do not rerun the analytical models. They only read the selected freeze, assemble supplementary tables, and write provenance and environment records.
