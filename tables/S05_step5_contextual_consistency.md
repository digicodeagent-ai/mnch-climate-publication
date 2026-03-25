# S05. Contextual consistency and directional reversals in step5

- Canonical CSV: `tables/S05_step5_contextual_consistency.csv`
- Rows: `30`
- Columns: `15`
- Note: Section S5; inputs: step5_scorecard.csv;step5_directional_reversal_summary.csv

| analysis_unit_id || selected_exposure_family_name || preferred_lag_or_window || modifier_count_reviewed || stable_modifier_count || inconsistent_modifier_count || significant_reversal_modifier_count || has_any_significant_reversal_flag || decision_reason || next_step_route || reversal_modifiers || has_significant_reversal || significant_reversal_classifiers || all_reversal_classifiers || reversal_row_count |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| antepartum_haemorrhage_admission_count || Maximum daily temperature || 0_6 || 5 || 0 || 5 || 2 || True || promoted_to_step6_with_significant_reversal || step6_absolute_burden_translation || Coastal status, Gini, HDI, Altitude, Urbanization || yes || Gini: middle; HDI: high || Coastal status: inland; Gini: middle; HDI: low; HDI: high; Altitude: middle; Altitude: high; Urbanization: low; Urbanization: middle ||  8 |
| child_acute_respiratory_admission_count || Approximate heat index || lag0 || 5 || 1 || 4 || 0 || False || promoted_to_step6_with_reversal || step6_absolute_burden_translation || Gini, HDI, Altitude, Urbanization || no ||  || Gini: high; HDI: low; Altitude: middle; Urbanization: low ||  4 |
| child_asthma_wheeze_admission_count || Approximate heat index || lag0 || 5 || 4 || 1 || 0 || False || promoted_to_step6_with_reversal || step6_absolute_burden_translation || Coastal status || no ||  || Coastal status: coastal ||  1 |
| child_death_age_one_to_four_count || Approximate heat index || lag0 || 5 || 5 || 0 || 0 || False || promoted_to_step6_consistent || step6_absolute_burden_translation ||  ||  ||  ||  ||  |
| child_dehydration_admission_count || Approximate heat index || lag0 || 5 || 5 || 0 || 0 || False || promoted_to_step6_consistent || step6_absolute_burden_translation ||  ||  ||  ||  ||  |
| child_diarrhea_gi_admission_count || Approximate heat index || lag0 || 5 || 1 || 4 || 0 || False || promoted_to_step6_with_reversal || step6_absolute_burden_translation || Gini, HDI, Altitude, Urbanization || no ||  || Gini: middle; HDI: high; Altitude: high; Urbanization: high ||  4 |
| child_direct_heat_any_mention_death_count || Approximate heat index || lag0 || 5 || 5 || 0 || 0 || False || promoted_to_step6_consistent || step6_absolute_burden_translation ||  ||  ||  ||  ||  |
| child_direct_heat_hospitalization_count || Approximate heat index || lag0 || 5 || 5 || 0 || 0 || False || promoted_to_step6_consistent || step6_absolute_burden_translation ||  ||  ||  ||  ||  |
| child_direct_heat_underlying_death_count || Approximate heat index || lag0 || 5 || 5 || 0 || 0 || False || promoted_to_step6_consistent || step6_absolute_burden_translation ||  ||  ||  ||  ||  |
| child_indirect_heat_any_mention_death_count || Approximate heat index || lag0 || 5 || 5 || 0 || 0 || False || promoted_to_step6_consistent || step6_absolute_burden_translation ||  ||  ||  ||  ||  |
