# S04. Lag and window selection in step4

- Canonical CSV: `tables/S04_step4_lag_window_selection.csv`
- Rows: `106`
- Columns: `11`
- Note: Section S5; inputs: step4_promotion_decisions.csv;step4_lag_comparison.csv

| analysis_unit_id || selected_exposure_family_name || preferred_lag_or_window || preferred_support_grade || preferred_best_p_value || selected_reason || candidate_ready_for_step5_flag || lag_or_window || support_grade || best_p_value || sign_consistency_flag |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| antepartum_haemorrhage_admission_count || Maximum daily temperature || 0_6 || C ||  1.46884e-01 || fallback_to_simpler_window_due_to_no_clear_gain || True || 0_13 || C ||  6.708514e-02 || False |
| antepartum_haemorrhage_admission_count || Maximum daily temperature || 0_6 || C ||  1.46884e-01 || fallback_to_simpler_window_due_to_no_clear_gain || True || 0_27 || C ||  4.721543e-02 || False |
| antepartum_haemorrhage_admission_count || Maximum daily temperature || 0_6 || C ||  1.46884e-01 || fallback_to_simpler_window_due_to_no_clear_gain || True || 0_6 || C ||  1.468840e-01 || False |
| child_acute_respiratory_admission_count || Approximate heat index || lag0 || C || 1.00000e-300 || simplest_supported_window_retained || True || lag0 || C || 1.000000e-300 || False |
| child_acute_respiratory_admission_count || Approximate heat index || lag0 || C || 1.00000e-300 || simplest_supported_window_retained || True || lag0_1 || C || 1.000000e-300 || False |
| child_acute_respiratory_admission_count || Approximate heat index || lag0 || C || 1.00000e-300 || simplest_supported_window_retained || True || lag0_3 || C || 1.000000e-300 || False |
| child_acute_respiratory_admission_count || Approximate heat index || lag0 || C || 1.00000e-300 || simplest_supported_window_retained || True || lag0_7 || C || 1.000000e-300 || False |
| child_asthma_wheeze_admission_count || Approximate heat index || lag0 || C || 1.00000e-300 || simplest_supported_window_retained || True || lag0 || C || 1.000000e-300 || False |
| child_asthma_wheeze_admission_count || Approximate heat index || lag0 || C || 1.00000e-300 || simplest_supported_window_retained || True || lag0_1 || C || 1.000000e-300 || False |
| child_asthma_wheeze_admission_count || Approximate heat index || lag0 || C || 1.00000e-300 || simplest_supported_window_retained || True || lag0_3 || C || 1.000000e-300 || False |
