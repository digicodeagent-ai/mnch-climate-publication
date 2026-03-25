# S08. National supplementary burden estimates

- Canonical CSV: `tables/S08_supplementary_burden_national.csv`
- Rows: `6`
- Columns: `13`
- Note: Section S6; inputs: supplementary_burden_estimates.csv

| analysis_unit_id || public_label || group_label || selected_exposure_family_name || preferred_lag_or_window || contrast_operator || estimate || lower_ci || upper_ci || signed_excess || signed_excess_lower || signed_excess_upper || publishable_flag |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| child_diarrhea_gi_admission_count || Child diarrhea or GI admission count || Child Hospitalization || Approximate heat index || lag0 || acute_p95_vs_reference || 1.966485 || 1.937242 || 1.996171 || 7356.451 || 7241.5498 || 7469.644 || TRUE |
| infant_death_count || Infant death count || Child Mortality || Approximate heat index || lag0 || acute_p95_vs_reference || 2.040080 || 2.005726 || 2.075022 || 4257.533 || 4187.4210 || 4326.465 || TRUE |
| neonatal_death_count || Neonatal death count || Child Mortality || Approximate heat index || lag0 || acute_p95_vs_reference || 2.323790 || 2.281481 || 2.366884 || 3339.967 || 3293.1779 || 3385.904 || TRUE |
| child_death_age_one_to_four_count || Death count age 1 to 4 years || Child Mortality || Approximate heat index || lag0 || acute_p95_vs_reference || 3.227579 || 3.157496 || 3.299217 || 1004.888 ||  994.8752 || 1014.683 || TRUE |
| low_birth_weight_lt2500_count || Low birth weight count below 2500g || Perinatal and Birth || Approximate heat index || 0_6 || q5_vs_q1 || 1.016501 || 1.010800 || 1.022235 || 3856.793 || 2538.5280 || 5167.664 || TRUE |
| very_preterm_birth_count || Very preterm birth count || Perinatal and Birth || Approximate heat index || 0_6 || q5_vs_q1 || 1.046682 || 1.034220 || 1.059293 || 1969.694 || 1461.2823 || 2472.053 || TRUE |
