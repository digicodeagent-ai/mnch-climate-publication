source(file.path(getwd(), "r", "00_paths_and_utils.R"))

ensure_dir(manifests_dir)

source_map <- data.frame(
  stage = c(
    rep("step2", 1),
    rep("step3", 2),
    rep("step4", 2),
    rep("step5", 2),
    rep("step6", 5),
    rep("step7", 5)
  ),
  local_relative_path = c(
    "derived-data/step7_freeze/step2/step2_promotion_decisions.csv",
    "derived-data/step7_freeze/step3/step3_signal_matrix.csv",
    "derived-data/step7_freeze/step3/step3_family_threshold_comparison.csv",
    "derived-data/step7_freeze/step4/step4_promotion_decisions.csv",
    "derived-data/step7_freeze/step4/step4_lag_comparison.csv",
    "derived-data/step7_freeze/step5/step5_scorecard.csv",
    "derived-data/step7_freeze/step5/step5_directional_reversal_summary.csv",
    "derived-data/step7_freeze/step6/step6_group_headlines.csv",
    "derived-data/step7_freeze/step6/headline_burden_estimates.csv",
    "derived-data/step7_freeze/step6/supplementary_burden_estimates.csv",
    "derived-data/step7_freeze/step6/step6_exclusions.csv",
    "derived-data/step7_freeze/step6/state_burden_publication_gate.csv",
    "derived-data/step7_freeze/step7/step7_candidate_catalog.csv",
    "derived-data/step7_freeze/step7/step7_headline_group_surface.csv",
    "derived-data/step7_freeze/step7/step7_all_candidate_surface.csv",
    "derived-data/step7_freeze/step7/step7_event_level_results.csv",
    "derived-data/step7_freeze/step7/step7_temporal_controls_appendix.csv"
  ),
  original_workspace_path = c(
    "artifacts/analysis/step2/step2_promotion_decisions.csv",
    "artifacts/analysis/step3/step3_signal_matrix.csv",
    "artifacts/analysis/step3/step3_family_threshold_comparison.csv",
    "artifacts/analysis/step4/step4_promotion_decisions.csv",
    "artifacts/analysis/step4/step4_lag_comparison.csv",
    "artifacts/analysis/step5/step5_scorecard.csv",
    "artifacts/analysis/step5/step5_directional_reversal_summary.csv",
    "artifacts/analysis/step6/step6_group_headlines.csv",
    "artifacts/analysis/step6/headline_burden_estimates.csv",
    "artifacts/analysis/step6/supplementary_burden_estimates.csv",
    "artifacts/analysis/step6/step6_exclusions.csv",
    "artifacts/analysis/step6/state_burden_publication_gate.csv",
    "artifacts/analysis/step7/step7_candidate_catalog.csv",
    "artifacts/analysis/step7/step7_headline_group_surface.csv",
    "artifacts/analysis/step7/step7_all_candidate_surface.csv",
    "artifacts/analysis/step7/step7_event_level_results.csv",
    "artifacts/analysis/step7/step7_temporal_controls_appendix.csv"
  ),
  supplement_use = c(
    "stage promotion",
    "stage promotion",
    "exposure-family comparison",
    "lag selection",
    "lag comparison",
    "contextual consistency",
    "directional reversals",
    "group headlines",
    "headline burden",
    "supplementary burden",
    "exclusions",
    "publication gate",
    "candidate catalog",
    "headline surface",
    "all-candidate surface",
    "event-level escalation",
    "temporal controls"
  ),
  stringsAsFactors = FALSE
)

write_csv(source_map, file.path(manifests_dir, "provenance_map.csv"))

table_registry <- data.frame(
  table_id = c(
    "S01", "S02", "S03", "S04", "S05", "S06",
    "S07", "S08", "S09", "S10", "S11", "S12", "S13"
  ),
  title = c(
    "Outcome roster and publication role",
    "Promotion from step2 to step3",
    "Exposure-family comparison in step3",
    "Lag and window selection in step4",
    "Contextual consistency and directional reversals in step5",
    "Step6 group-headline summary",
    "National headline burden estimates",
    "National supplementary burden estimates",
    "Step7 candidate catalog",
    "Macroregional reportable estimates",
    "Event-level escalation and temporal controls",
    "Step6 exclusions",
    "State publication-gate summary"
  ),
  output_csv = c(
    "tables/S01_outcome_roster.csv",
    "tables/S02_step2_to_step3_promotion.csv",
    "tables/S03_step3_exposure_family_comparison.csv",
    "tables/S04_step4_lag_window_selection.csv",
    "tables/S05_step5_contextual_consistency.csv",
    "tables/S06_step6_group_headlines.csv",
    "tables/S07_headline_burden_national.csv",
    "tables/S08_supplementary_burden_national.csv",
    "tables/S09_step7_candidate_catalog.csv",
    "tables/S10_macroregional_reportable_estimates.csv",
    "tables/S11_event_level_and_temporal_controls.csv",
    "tables/S12_step6_exclusions.csv",
    "tables/S13_state_publication_gate_summary.csv"
  ),
  section = c(
    "S4", "S5", "S5", "S5", "S5", "S5",
    "S6", "S6", "S5", "S6", "S6", "S6", "S6"
  ),
  source_inputs = c(
    "step7_candidate_catalog.csv",
    "step2_promotion_decisions.csv",
    "step3_family_threshold_comparison.csv",
    "step4_promotion_decisions.csv;step4_lag_comparison.csv",
    "step5_scorecard.csv;step5_directional_reversal_summary.csv",
    "step6_group_headlines.csv;step7_candidate_catalog.csv",
    "headline_burden_estimates.csv",
    "supplementary_burden_estimates.csv",
    "step7_candidate_catalog.csv",
    "headline_burden_estimates.csv;supplementary_burden_estimates.csv",
    "step7_event_level_results.csv;step7_temporal_controls_appendix.csv",
    "step6_exclusions.csv",
    "state_burden_publication_gate.csv"
  ),
  stringsAsFactors = FALSE
)

write_csv(table_registry, file.path(manifests_dir, "table_registry.csv"))

figure_registry <- data.frame(
  figure_id = c("F01", "F02"),
  title = c(
    "Selected step2-step7 publication data flow",
    "Stage-promotion and publication-surface overview"
  ),
  status = c("planned", "planned"),
  notes = c(
    "Not yet rendered in the lightweight publication package.",
    "Not yet rendered in the lightweight publication package."
  ),
  stringsAsFactors = FALSE
)

write_csv(figure_registry, file.path(manifests_dir, "figure_registry.csv"))
