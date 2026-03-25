# S02. Promotion from step2 to step3

- Canonical CSV: `tables/S02_step2_to_step3_promotion.csv`
- Rows: `32`
- Columns: `9`
- Note: Section S5; inputs: step2_promotion_decisions.csv

| analysis_unit_id || candidate_track || analysis_role || baseline_model_support_status || estimable_exposure_family_count || effect_direction_consistency_flag || approved_for_next_steps_flag || next_step_route || decision_reason |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| antepartum_haemorrhage_admission_count || backlog_review || descriptive_only || PASS || 2 || True || True || step3_threshold_discovery || approved_dual_family_from_backlog_review |
| child_acute_respiratory_admission_count || main_round || primary || PASS || 2 || True || True || step3_threshold_discovery || retained_main_round_candidate_dual_family |
| child_asthma_wheeze_admission_count || main_round || sensitivity || PASS || 2 || False || True || step3_threshold_discovery || retained_main_round_candidate_dual_family |
| child_death_age_one_to_four_count || backlog_review || descriptive_only || PASS || 2 || False || True || step3_threshold_discovery || approved_dual_family_from_backlog_review |
| child_dehydration_admission_count || main_round || primary || PASS || 2 || False || True || step3_threshold_discovery || retained_main_round_candidate_dual_family |
| child_diarrhea_gi_admission_count || main_round || primary || PASS || 2 || True || True || step3_threshold_discovery || retained_main_round_candidate_dual_family |
| child_direct_heat_any_mention_death_count || backlog_review || descriptive_only || PASS || 2 || True || True || step3_threshold_discovery || approved_dual_family_from_backlog_review |
| child_direct_heat_hospitalization_count || backlog_review || descriptive_only || PASS || 2 || True || True || step3_threshold_discovery || approved_dual_family_from_backlog_review |
| child_direct_heat_underlying_death_count || backlog_review || descriptive_only || PASS || 2 || True || True || step3_threshold_discovery || approved_dual_family_from_backlog_review |
| child_excessive_natural_heat_x30_any_mention_death_count || backlog_review || descriptive_only || PASS || 2 || True || False ||  || fails_step1_signal_thresholds |
