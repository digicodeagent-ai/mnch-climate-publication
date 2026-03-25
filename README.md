# MNCH-Climate Publication Repository

This repository is the curated publication and reproducibility package for the MNCH and climate paper on heat-sensitive maternal, neonatal, and child health outcomes in Brazil, 2020-2024.

Repository owner and corresponding maintainer: `@Boccolini`.

## What this repository is for

- reproducing paper-facing supplementary tables and manifests;
- exposing a selected analytical freeze through `step7`, the last executable analytical step of the current round;
- documenting stage promotion, publication surfaces, and provenance without shipping the full analytical workspace.

## What this repository is not

- not a mirror of the full project workspace;
- not a raw-data repository;
- not a full `artifacts/` release;
- not a vehicle for `step8` or `step9` editorial surfaces as analytical inputs.

## Repository structure

- `paper/`: manuscript-facing assets copied from the main workspace
- `supplement/`: supplementary package notes and appendices
- `r/`: base-R scripts to assemble tables, manifests, and session information
- `manifests/`: freeze inventory, provenance map, table registry, figure registry, and session outputs
- `derived-data/step7_freeze/`: selected stage outputs needed to reproduce the paper supplement
- `tables/`: generated supplementary table CSVs and markdown previews
- `figures/`: figure placeholders and future render targets
- `env/`: environment notes and generated session information

Key publication-facing entry points:

- `paper/manuscript_ije_original_article.md`
- `supplement/ije_supplement.md`
- `supplement/code_data_availability_note.md`
- `tables/README.md`
- `manifests/README.md`

## Included freeze

The selected freeze includes only the files needed to reproduce the paper supplement:

- `step2_promotion_decisions.csv`
- `step3_signal_matrix.csv`
- `step3_family_threshold_comparison.csv`
- `step4_promotion_decisions.csv`
- `step4_lag_comparison.csv`
- `step5_scorecard.csv`
- `step5_directional_reversal_summary.csv`
- `step6_group_headlines.csv`
- `headline_burden_estimates.csv`
- `supplementary_burden_estimates.csv`
- `step6_exclusions.csv`
- `state_burden_publication_gate.csv`
- `step7_candidate_catalog.csv`
- `step7_headline_group_surface.csv`
- `step7_all_candidate_surface.csv`
- `step7_event_level_results.csv`
- `step7_temporal_controls_appendix.csv`

## Reproducibility workflow

Run from the repository root:

```bash
Rscript r/run_all.R
```

This will:

1. inventory the selected freeze;
2. build stage-promotion tables;
3. build supplementary result tables;
4. write provenance and registry manifests;
5. render markdown previews for submission-facing tables;
6. write session information.

## Environment

The scripts are written in base R and are designed to run under `Rscript` without requiring the full analytical workspace. Session details are written to `env/session_info.txt` and `env/package_manifest.csv`, which together serve as the lightweight environment lock for this curated release.

## Publication boundary

The analytical boundary of this public repository is `step7`. The repository exists to support transparency and reproduction of the paper supplement, not to restate or expand the manuscript's claims.

## Release note

This repository has been published on GitHub as the curated public release of the publication package and is being prepared for ownership under `@Boccolini`.
