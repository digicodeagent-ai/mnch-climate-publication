source(file.path(getwd(), "r", "00_paths_and_utils.R"))

ensure_dir(tables_dir)

headline <- read_stage_csv("step6", "headline_burden_estimates.csv")
supp <- read_stage_csv("step6", "supplementary_burden_estimates.csv")
catalog <- read_stage_csv("step7", "step7_candidate_catalog.csv")
event <- read_stage_csv("step7", "step7_event_level_results.csv")
temporal <- read_stage_csv("step7", "step7_temporal_controls_appendix.csv")
exclusions <- read_stage_csv("step6", "step6_exclusions.csv")
state_gate <- read_stage_csv("step6", "state_burden_publication_gate.csv")

headline$publishable_flag <- coerce_logical_flag(headline$publishable_flag)
supp$publishable_flag <- coerce_logical_flag(supp$publishable_flag)

s07 <- headline[headline$geography_level == "national", c(
  "analysis_unit_id",
  "public_label",
  "group_label",
  "selected_exposure_family_name",
  "preferred_lag_or_window",
  "contrast_operator",
  "estimate",
  "lower_ci",
  "upper_ci",
  "signed_excess",
  "signed_excess_lower",
  "signed_excess_upper",
  "publishable_flag"
)]
write_csv(s07, file.path(tables_dir, "S07_headline_burden_national.csv"))

s08 <- supp[supp$geography_level == "national", c(
  "analysis_unit_id",
  "public_label",
  "group_label",
  "selected_exposure_family_name",
  "preferred_lag_or_window",
  "contrast_operator",
  "estimate",
  "lower_ci",
  "upper_ci",
  "signed_excess",
  "signed_excess_lower",
  "signed_excess_upper",
  "publishable_flag"
)]
write_csv(s08, file.path(tables_dir, "S08_supplementary_burden_national.csv"))

s09 <- catalog[, c(
  "analysis_unit_id",
  "group_label",
  "public_label",
  "step6_final_translation_stage",
  "step7_route_class",
  "step7_route_reason",
  "public_use",
  "absolute_burden_allowed",
  "headline_group_allowed",
  "has_any_significant_reversal_flag",
  "significant_reversal_modifier_count"
)]
s09 <- s09[order(s09$group_label, s09$public_label), ]
write_csv(s09, file.path(tables_dir, "S09_step7_candidate_catalog.csv"))

macro_headline <- headline[headline$geography_level == "macroregion" & headline$publishable_flag, ]
macro_supp <- supp[supp$geography_level == "macroregion" & supp$publishable_flag, ]
s10 <- rbind(
  macro_headline[, c(
    "analysis_unit_id",
    "public_label",
    "group_label",
    "selected_exposure_family_name",
    "preferred_lag_or_window",
    "estimate",
    "lower_ci",
    "upper_ci",
    "signed_excess",
    "signed_excess_lower",
    "signed_excess_upper",
    "geography_id"
  )],
  macro_supp[, c(
    "analysis_unit_id",
    "public_label",
    "group_label",
    "selected_exposure_family_name",
    "preferred_lag_or_window",
    "estimate",
    "lower_ci",
    "upper_ci",
    "signed_excess",
    "signed_excess_lower",
    "signed_excess_upper",
    "geography_id"
  )]
)
names(s10)[names(s10) == "geography_id"] <- "macroregion"
s10 <- s10[order(s10$group_label, s10$analysis_unit_id, s10$macroregion), ]
write_csv(s10, file.path(tables_dir, "S10_macroregional_reportable_estimates.csv"))

s11 <- merge(
  event,
  temporal,
  by = c("analysis_unit_id", "selected_exposure_family_name", "preferred_lag_or_window"),
  all.x = TRUE,
  suffixes = c("_event", "_appendix")
)
s11 <- s11[, c(
  "analysis_unit_id",
  "data_source_event",
  "model_kind",
  "selected_exposure_family_name",
  "preferred_lag_or_window",
  "estimate",
  "lower_ci",
  "upper_ci",
  "p_value",
  "valid_strata_count",
  "primary_temporal_controls_event",
  "robustness_temporal_controls",
  "fallback_level_used",
  "result_origin"
)]
names(s11)[names(s11) == "data_source_event"] <- "data_source"
write_csv(s11, file.path(tables_dir, "S11_event_level_and_temporal_controls.csv"))

s12 <- exclusions[, c(
  "analysis_unit_id",
  "public_label",
  "group_label",
  "translation_track",
  "secondary_reason_final",
  "gate_failure_reason",
  "exclusion_reason"
)]
write_csv(s12, file.path(tables_dir, "S12_step6_exclusions.csv"))

state_gate$threshold_met_flag <- coerce_logical_flag(state_gate$threshold_met_flag)
state_gate$publishable_flag <- coerce_logical_flag(state_gate$publishable_flag)
s13 <- aggregate(
  x = list(
    state_rows = state_gate$geography_id,
    threshold_met_states = state_gate$threshold_met_flag,
    publishable_states = state_gate$publishable_flag
  ),
  by = list(
    analysis_unit_id = state_gate$analysis_unit_id,
    public_label = state_gate$public_label,
    group_label = state_gate$group_label,
    selected_exposure_family_name = state_gate$selected_exposure_family_name,
    preferred_lag_or_window = state_gate$preferred_lag_or_window
  ),
  FUN = function(x) {
    if (is.logical(x)) {
      sum(x, na.rm = TRUE)
    } else {
      length(x)
    }
  }
)
s13 <- s13[order(s13$group_label, s13$analysis_unit_id), ]
write_csv(s13, file.path(tables_dir, "S13_state_publication_gate_summary.csv"))
