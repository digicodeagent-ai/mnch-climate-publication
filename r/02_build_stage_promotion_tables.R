source(file.path(getwd(), "r", "00_paths_and_utils.R"))

ensure_dir(tables_dir)

step2 <- read_stage_csv("step2", "step2_promotion_decisions.csv")
step3_signal <- read_stage_csv("step3", "step3_signal_matrix.csv")
step3_family <- read_stage_csv("step3", "step3_family_threshold_comparison.csv")
step4_promo <- read_stage_csv("step4", "step4_promotion_decisions.csv")
step4_lag <- read_stage_csv("step4", "step4_lag_comparison.csv")
step5_scorecard <- read_stage_csv("step5", "step5_scorecard.csv")
step5_reversal <- read_stage_csv("step5", "step5_directional_reversal_summary.csv")
step6_headlines <- read_stage_csv("step6", "step6_group_headlines.csv")
step7_catalog <- read_stage_csv("step7", "step7_candidate_catalog.csv")

s01 <- step7_catalog[, c(
  "analysis_unit_id",
  "group_label",
  "public_label",
  "step6_final_translation_stage",
  "step7_route_class",
  "public_use",
  "selected_exposure_family_name",
  "preferred_lag_or_window",
  "has_any_significant_reversal_flag",
  "significant_reversal_modifier_count"
)]
s01 <- s01[order(s01$group_label, s01$public_label), ]
write_csv(s01, file.path(tables_dir, "S01_outcome_roster.csv"))

s02 <- step2[, c(
  "analysis_unit_id",
  "candidate_track",
  "analysis_role",
  "baseline_model_support_status",
  "estimable_exposure_family_count",
  "effect_direction_consistency_flag",
  "approved_for_next_steps_flag",
  "next_step_route",
  "decision_reason"
)]
s02 <- s02[order(s02$analysis_unit_id), ]
write_csv(s02, file.path(tables_dir, "S02_step2_to_step3_promotion.csv"))

s03 <- step3_family[, c(
  "analysis_unit_id",
  "tmax_support_grade",
  "tmax_best_p_value",
  "tmax_sign_consistency_flag",
  "heat_index_support_grade",
  "heat_index_best_p_value",
  "heat_index_sign_consistency_flag",
  "headline_family_recommendation",
  "family_comparison_reason"
)]
s03 <- s03[order(s03$analysis_unit_id), ]
write_csv(s03, file.path(tables_dir, "S03_step3_exposure_family_comparison.csv"))

s04 <- merge(
  step4_promo[, c(
    "analysis_unit_id",
    "selected_exposure_family_name",
    "preferred_lag_or_window",
    "preferred_support_grade",
    "preferred_best_p_value",
    "selected_reason",
    "candidate_ready_for_step5_flag"
  )],
  step4_lag[, c(
    "analysis_unit_id",
    "lag_or_window",
    "support_grade",
    "best_p_value",
    "sign_consistency_flag"
  )],
  by = "analysis_unit_id",
  all.x = TRUE,
  suffixes = c("_selected", "_candidate")
)
s04 <- s04[order(s04$analysis_unit_id, s04$lag_or_window), ]
write_csv(s04, file.path(tables_dir, "S04_step4_lag_window_selection.csv"))

s05 <- merge(
  step5_scorecard[, c(
    "analysis_unit_id",
    "selected_exposure_family_name",
    "preferred_lag_or_window",
    "modifier_count_reviewed",
    "stable_modifier_count",
    "inconsistent_modifier_count",
    "significant_reversal_modifier_count",
    "has_any_significant_reversal_flag",
    "decision_reason",
    "next_step_route"
  )],
  step5_reversal[, c(
    "analysis_unit_id",
    "reversal_modifiers",
    "has_significant_reversal",
    "significant_reversal_classifiers",
    "all_reversal_classifiers",
    "reversal_row_count"
  )],
  by = "analysis_unit_id",
  all.x = TRUE
)
s05 <- s05[order(s05$analysis_unit_id), ]
write_csv(s05, file.path(tables_dir, "S05_step5_contextual_consistency.csv"))

s06 <- merge(
  step6_headlines,
  aggregate(
    x = list(candidate_count = step7_catalog$analysis_unit_id),
    by = list(group_id = step7_catalog$group_id, group_label = step7_catalog$group_label),
    FUN = length
  ),
  by = c("group_id", "group_label"),
  all.x = TRUE
)
s06 <- s06[, c(
  "group_id",
  "group_label",
  "candidate_count",
  "headline_analysis_unit_id",
  "headline_public_label",
  "selected_exposure_family_name",
  "preferred_lag_or_window",
  "headline_selected_flag",
  "headline_missing_flag"
)]
write_csv(s06, file.path(tables_dir, "S06_step6_group_headlines.csv"))
