# IJE Supplement

# Supplementary Methods, Supporting Results, and Reproducibility Notes

## S1. Supplementary Methods and Analytic Boundary

This supplement supports the manuscript in [../paper/manuscript_ije_original_article.md](/Users/digicode.agent/Documents/mnch-climate-publication/paper/manuscript_ije_original_article.md) and stops analytically at `step7`, the last executable analytical step of the current round. No supplementary section below introduces a new modelling layer, a new inferential claim, or any additional headline outcome beyond those already reported in the main article.

The supplementary package is organized to do three things:

- document the analytic boundary, cohort construction, exposure definitions, and outcome definitions needed to interpret the main paper;
- show the stage-promotion logic from `step2` through `step7` in compact tables rather than in the main text;
- provide the full supporting result surfaces, macroregional detail, escalation outputs, and publication-gate ledgers that would otherwise overload the article.

## S2. Data Sources and Analytic Population

The main paper uses national routine data from Brazil, 2020-2024, drawing on:

- SINASC for live-birth and perinatal endpoints;
- SIM for mortality endpoints;
- SIH-SUS for child-admission endpoints;
- municipality-year denominator information carried through the analytical marts.

The detailed source, coverage, and cohort construction notes included in this public repository are:

- [outcome_dictionary_notes.md](/Users/digicode.agent/Documents/mnch-climate-publication/supplement/appendices/dictionaries/outcome_dictionary_notes.md)
- [denominator_notes.md](/Users/digicode.agent/Documents/mnch-climate-publication/supplement/appendices/dictionaries/denominator_notes.md)
- [source_coverage.md](/Users/digicode.agent/Documents/mnch-climate-publication/supplement/appendices/validation/source_coverage.md)
- the lineage manifests under [../manifests/data_lineage/](/Users/digicode.agent/Documents/mnch-climate-publication/manifests/data_lineage)

## S3. Exposure Definitions and Timing Windows

Two exposure families were compared across outcomes:

- maximum daily temperature;
- approximate heat index.

Acute child outcomes were compared at short lags, whereas perinatal outcomes were compared over delivery-aligned windows. The selected main-paper timings were:

- `lag0` for the acute principal child outcomes;
- `0_6` days before delivery for the principal perinatal outcomes.

The timing definitions and exposure-family comparisons are represented in the selected freeze through:

- [step3_family_threshold_comparison.csv](/Users/digicode.agent/Documents/mnch-climate-publication/derived-data/step7_freeze/step3/step3_family_threshold_comparison.csv)
- [step4_promotion_decisions.csv](/Users/digicode.agent/Documents/mnch-climate-publication/derived-data/step7_freeze/step4/step4_promotion_decisions.csv)
- [step4_lag_comparison.csv](/Users/digicode.agent/Documents/mnch-climate-publication/derived-data/step7_freeze/step4/step4_lag_comparison.csv)

## S4. Outcome Definitions

The outcome roster in the supplementary package includes all outcomes needed to understand:

- which domains were considered;
- which outcomes advanced across stages;
- which outcomes remained supportive, unresolved, or excluded from the main text.

The main definitions and supporting notes should be read alongside:

- [S01_outcome_roster.csv](/Users/digicode.agent/Documents/mnch-climate-publication/tables/S01_outcome_roster.csv)
- [outcome_dictionary_notes.md](/Users/digicode.agent/Documents/mnch-climate-publication/supplement/appendices/dictionaries/outcome_dictionary_notes.md)
- [denominator_notes.md](/Users/digicode.agent/Documents/mnch-climate-publication/supplement/appendices/dictionaries/denominator_notes.md)

## S5. Stage-Promotion Summary

The stage-promotion tables in this supplement are intended to replace a long procedural narrative in the article. They summarize:

- promotion from `step2` to `step3`;
- exposure-family comparison in `step3`;
- lag/window selection in `step4`;
- contextual consistency and directional reversals in `step5`;
- group-headline and publication-surface decisions in `step6` and `step7`.

These tables are reproduced in the public repository from the selected freeze:

- [step2_promotion_decisions.csv](/Users/digicode.agent/Documents/mnch-climate-publication/derived-data/step7_freeze/step2/step2_promotion_decisions.csv)
- [step3_signal_matrix.csv](/Users/digicode.agent/Documents/mnch-climate-publication/derived-data/step7_freeze/step3/step3_signal_matrix.csv)
- [step3_family_threshold_comparison.csv](/Users/digicode.agent/Documents/mnch-climate-publication/derived-data/step7_freeze/step3/step3_family_threshold_comparison.csv)
- [step4_promotion_decisions.csv](/Users/digicode.agent/Documents/mnch-climate-publication/derived-data/step7_freeze/step4/step4_promotion_decisions.csv)
- [step4_lag_comparison.csv](/Users/digicode.agent/Documents/mnch-climate-publication/derived-data/step7_freeze/step4/step4_lag_comparison.csv)
- [step5_scorecard.csv](/Users/digicode.agent/Documents/mnch-climate-publication/derived-data/step7_freeze/step5/step5_scorecard.csv)
- [step5_directional_reversal_summary.csv](/Users/digicode.agent/Documents/mnch-climate-publication/derived-data/step7_freeze/step5/step5_directional_reversal_summary.csv)
- [step6_group_headlines.csv](/Users/digicode.agent/Documents/mnch-climate-publication/derived-data/step7_freeze/step6/step6_group_headlines.csv)
- [step7_candidate_catalog.csv](/Users/digicode.agent/Documents/mnch-climate-publication/derived-data/step7_freeze/step7/step7_candidate_catalog.csv)

## S6. Full Supporting Results

The full supporting results section should contain:

- headline burden tables and supplementary burden tables;
- macroregional estimates for all reportable outcomes;
- event-level escalation outputs and temporal-control appendices;
- exclusions and publication-gate summaries.

In this public repository, those surfaces are available as:

- [S07_headline_burden_national.csv](/Users/digicode.agent/Documents/mnch-climate-publication/tables/S07_headline_burden_national.csv)
- [S08_supplementary_burden_national.csv](/Users/digicode.agent/Documents/mnch-climate-publication/tables/S08_supplementary_burden_national.csv)
- [S10_macroregional_reportable_estimates.csv](/Users/digicode.agent/Documents/mnch-climate-publication/tables/S10_macroregional_reportable_estimates.csv)
- [S11_event_level_and_temporal_controls.csv](/Users/digicode.agent/Documents/mnch-climate-publication/tables/S11_event_level_and_temporal_controls.csv)
- [S12_step6_exclusions.csv](/Users/digicode.agent/Documents/mnch-climate-publication/tables/S12_step6_exclusions.csv)
- [S13_state_publication_gate_summary.csv](/Users/digicode.agent/Documents/mnch-climate-publication/tables/S13_state_publication_gate_summary.csv)

## S7. Code and Data Availability

A curated public reproduction repository has been prepared here as the code and selected derived-data package for the paper. Its boundary is deliberately narrower than the full analytical workspace:

- it includes only selected freeze files through `step7`;
- it includes R code for extraction, stage-promotion summaries, supplementary result tables, manifests, and provenance maps;
- it excludes raw data, full `artifacts/`, and the post-analytic editorial surfaces in `step8` and `step9`.

See the submission note:

- [code_data_availability_note.md](/Users/digicode.agent/Documents/mnch-climate-publication/supplement/code_data_availability_note.md)

## S8. Supplementary References

The public repository carries the most relevant Vancouver-format literature modules used to support this supplement:

- [climate_indicators_vancouver.md](/Users/digicode.agent/Documents/mnch-climate-publication/supplement/appendices/references/climate_indicators_vancouver.md)
- [gestational_age_prematurity_vancouver.md](/Users/digicode.agent/Documents/mnch-climate-publication/supplement/appendices/references/gestational_age_prematurity_vancouver.md)
- [sim_general_mortality_vancouver.md](/Users/digicode.agent/Documents/mnch-climate-publication/supplement/appendices/references/sim_general_mortality_vancouver.md)
- [sih_sus_operational_vancouver.md](/Users/digicode.agent/Documents/mnch-climate-publication/supplement/appendices/references/sih_sus_operational_vancouver.md)
- [chersich_heat_mnch_vancouver.md](/Users/digicode.agent/Documents/mnch-climate-publication/supplement/appendices/references/chersich_heat_mnch_vancouver.md)

## Table Inventory

The minimum supplementary table set for submission is:

| Table | Title | Primary source |
| --- | --- | --- |
| `S1` | Outcome roster and publication role | `step7_candidate_catalog.csv` |
| `S2` | Promotion from `step2` to `step3` | `step2_promotion_decisions.csv` |
| `S3` | Exposure-family comparison in `step3` | `step3_family_threshold_comparison.csv` |
| `S4` | Lag/window selection in `step4` | `step4_promotion_decisions.csv`, `step4_lag_comparison.csv` |
| `S5` | Contextual consistency and directional reversals in `step5` | `step5_scorecard.csv`, `step5_directional_reversal_summary.csv` |
| `S6` | Group-headline and publication-surface summary | `step6_group_headlines.csv`, `step7_candidate_catalog.csv` |
| `S7` | National headline burden estimates | `headline_burden_estimates.csv` |
| `S8` | National supplementary burden estimates | `supplementary_burden_estimates.csv` |
| `S9` | `step7` candidate catalog | `step7_candidate_catalog.csv` |
| `S10` | Macroregional reportable estimates | `headline_burden_estimates.csv`, `supplementary_burden_estimates.csv` |
| `S11` | Event-level escalation and temporal controls | `step7_event_level_results.csv`, `step7_temporal_controls_appendix.csv` |
| `S12` | Exclusions ledger | `step6_exclusions.csv` |
| `S13` | State publication-gate summary | `state_burden_publication_gate.csv` |

Machine-readable provenance and code-map records are provided separately in [../manifests/](/Users/digicode.agent/Documents/mnch-climate-publication/manifests) rather than as a numbered supplementary table.
