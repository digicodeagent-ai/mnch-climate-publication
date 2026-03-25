# S07. National headline burden estimates

- Canonical CSV: `tables/S07_headline_burden_national.csv`
- Rows: `3`
- Columns: `13`
- Note: Section S6; inputs: headline_burden_estimates.csv

| analysis_unit_id || public_label || group_label || selected_exposure_family_name || preferred_lag_or_window || contrast_operator || estimate || lower_ci || upper_ci || signed_excess || signed_excess_lower || signed_excess_upper || publishable_flag |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| child_dehydration_admission_count || Child dehydration admission count || Child Hospitalization || Approximate heat index || lag0 || acute_p95_vs_reference || 3.554704 || 3.475171 || 3.636057 ||  707.1837 ||  700.8484 ||  713.3772 || TRUE |
| under_five_death_count || Under-five death count || Child Mortality || Approximate heat index || lag0 || acute_p95_vs_reference || 1.932873 || 1.901572 || 1.964690 || 4733.2066 || 4649.6871 || 4815.3735 || TRUE |
| preterm_birth_count || Preterm birth count || Perinatal and Birth || Approximate heat index || 0_6 || q5_vs_q1 || 1.020520 || 1.015414 || 1.025653 || 6088.4651 || 4596.3309 || 7573.1329 || TRUE |
