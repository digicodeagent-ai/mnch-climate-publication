# S12. Step6 exclusions

- Canonical CSV: `tables/S12_step6_exclusions.csv`
- Rows: `21`
- Columns: `7`
- Note: Section S6; inputs: step6_exclusions.csv

| analysis_unit_id || public_label || group_label || translation_track || secondary_reason_final || gate_failure_reason || exclusion_reason |
| --- | --- | --- | --- | --- | --- | --- |
| child_acute_respiratory_admission_count || Child acute respiratory admission count || Child Hospitalization || headline_order_candidate || failed_public_burden_gate || step3_qc_sign_mismatch || failed_public_burden_gate |
| child_asthma_wheeze_admission_count || Child asthma or wheeze admission count || Child Hospitalization || supplementary_absolute_only || failed_public_burden_gate || step3_qc_sign_mismatch || failed_public_burden_gate |
| child_direct_heat_hospitalization_count || Child direct heat hospitalization count || Child Hospitalization || secondary_parallel_only || coding_specific_composite || national_exposed_outcomes_below_threshold || coding_specific_composite |
| child_indirect_heat_hospitalization_count || Child indirect heat hospitalization count || Child Hospitalization || secondary_parallel_only || coding_specific_composite || step3_qc_sign_mismatch || coding_specific_composite |
| hypertensive_disorder_of_pregnancy_count || Hypertensive disorder of pregnancy count || Maternal || headline_order_candidate || failed_public_burden_gate || not_harmful || failed_public_burden_gate |
| preterm_labor_admission_count || Preterm labor admission count || Maternal || headline_order_candidate || failed_public_burden_gate || not_harmful || failed_public_burden_gate |
| gestational_diabetes_admission_count || Gestational diabetes admission count || Maternal || headline_order_candidate || failed_public_burden_gate || not_harmful || failed_public_burden_gate |
| obstetric_admission_count || Obstetric admission count || Maternal || headline_order_candidate || failed_public_burden_gate || not_harmful || failed_public_burden_gate |
| antepartum_haemorrhage_admission_count || Antepartum haemorrhage admission count || Maternal || headline_order_candidate || failed_public_burden_gate || not_harmful || failed_public_burden_gate |
| severe_hypertensive_disorder_of_pregnancy_count || Severe hypertensive disorder of pregnancy count || Maternal || supplementary_absolute_only || failed_public_burden_gate || not_harmful || failed_public_burden_gate |
