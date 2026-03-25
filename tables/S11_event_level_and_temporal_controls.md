# S11. Event-level escalation and temporal controls

- Canonical CSV: `tables/S11_event_level_and_temporal_controls.csv`
- Rows: `8`
- Columns: `14`
- Note: Section S6; inputs: step7_event_level_results.csv;step7_temporal_controls_appendix.csv

| analysis_unit_id || data_source || model_kind || selected_exposure_family_name || preferred_lag_or_window || estimate || lower_ci || upper_ci || p_value || valid_strata_count || primary_temporal_controls_event || robustness_temporal_controls || fallback_level_used || result_origin |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| gestational_days_lost_below_37_weeks || silver_sinasc_event || severity || Approximate heat index || 0_6 || -5.327188e-09 || -2.618996e-07 || 2.512452e-07 || 9.675388e-01 || 133040 || calendar_year,delivery_month,conception_month ||  || municipality_code > calendar_year > delivery_month > conception_month || event_level_primary |
| low_birth_weight_lt2500_count || silver_sinasc_event || count || Approximate heat index || 0_6 ||  1.000000e+00 ||  1.000000e+00 || 1.000000e+00 || 2.966843e-05 || 232024 || calendar_year,delivery_month,conception_month ||  || municipality_code > calendar_year > delivery_month > conception_month || event_level_primary |
| neonatal_death_count || gold_mnch_mortality || count || Approximate heat index || lag0 ||  1.077780e+00 ||  1.012746e+00 || 1.146990e+00 || 1.833148e-02 ||    420 || calendar_year, calendar_month, day_of_week || calendar_year,epidemiologic_week || calendar_year > calendar_month > day_of_week || event_level_primary |
| neonatal_death_count || gold_mnch_mortality || count || Approximate heat index || lag0 ||  1.081064e+00 ||  1.015097e+00 || 1.151317e+00 || 1.524656e-02 ||    262 || calendar_year, epidemiologic_week || calendar_year,epidemiologic_week || calendar_year > epidemiologic_week || robustness_epidemiologic_week |
| preterm_birth_count || silver_sinasc_event || count || Approximate heat index || 0_6 ||  1.000000e+00 ||  1.000000e+00 || 1.000000e+00 || 6.004347e-03 || 225482 || calendar_year,delivery_month,conception_month ||  || municipality_code > calendar_year > delivery_month > conception_month || event_level_primary |
| stillbirth_primary_gte28_count || silver_stillbirth_individual || count || Maximum daily temperature || 0_6 ||  1.000000e+00 ||  1.000000e+00 || 1.000000e+00 || 9.838043e-01 || 165056 || calendar_year,event_month ||  || municipality_code > calendar_year > event_month > gestational_age_source || event_level_primary |
| stillbirth_sensitivity_gte22_count || silver_stillbirth_individual || count || Approximate heat index || 0_6 ||  1.000000e+00 ||  1.000000e+00 || 1.000000e+00 || 9.938518e-01 || 166377 || calendar_year,event_month ||  || municipality_code > calendar_year > event_month > gestational_age_source || event_level_primary |
| very_preterm_birth_count || silver_sinasc_event || count || Approximate heat index || 0_6 ||  1.000000e+00 ||  1.000000e+00 || 1.000000e+00 || 4.482053e-12 || 217324 || calendar_year,delivery_month,conception_month ||  || municipality_code > calendar_year > delivery_month > conception_month || event_level_primary |
