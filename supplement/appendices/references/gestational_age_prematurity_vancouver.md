# Gestational Age, Prematurity, and SINASC/DNV Provenance: Vancouver Reference Set

Reference numbers in the maps below correspond to the numbered master bibliography.

## Indicator-to-reference map

### Official SINASC/DNV field names and meanings

| Variable | Reference numbers | Scope note |
| --- | --- | --- |
| `DTNASC` | 15, 16 | Official date-of-birth field provenance in DNV/SINASC documentation. |
| `DTULTMENST` | 15, 16 | Official last-menstrual-period field provenance in DNV/SINASC documentation. |
| `SEMAGESTAC` | 15, 16 | Official gestational-age-in-weeks field provenance in DNV/SINASC documentation. |
| `TPMETESTIM` | 15, 16 | Official gestational-age estimation-method field provenance in DNV/SINASC documentation. |
| `GESTACAO` | 15, 16 | Official gestational-age band field provenance in DNV/SINASC documentation. |
| `CONSPRENAT` | 15-17 | Official prenatal-care consultation field provenance in administrative documentation. |
| `CONSULTAS` | 15-17 | Official or extract-level prenatal-consultation field provenance in administrative documentation. |
| `MESPRENAT` | 15-17 | Official prenatal-care start-month field provenance in administrative documentation. |

### Exact gestational-age derivation

| Variable | Reference numbers | Scope note |
| --- | --- | --- |
| `GA_DAYS_EXACT` | 1-5, 15, 16 | Exact LMP-based day difference when valid dates are present and ordered. |
| `GA_WEEKS_COMPLETED_FROM_LMP` | 1-5, 15, 16 | Completed weeks derived from exact LMP-based days. |
| `GA_WEEKS_COMPLETED_FINAL` | 1-5, 10, 15, 16 | Final completed-weeks variable after source selection and reconciliation. |
| `GA_DAYS_FINAL` | 1-5, 10, 15, 16 | Final gestational-age-in-days variable after source selection and reconciliation. |
| `GA_DAYS_APPROX_FLAG` | 1-5, 10, 15, 16 | Approximation flag distinguishing exact day dating from band-based or reconciled values. |
| `GA_SOURCE` | 1-3, 5, 10, 15, 16 | Explicit provenance for the gestational-age source retained in analysis. |

### Gestational-age QC and reconciliation

| Variable | Reference numbers | Scope note |
| --- | --- | --- |
| `GA_QC_LMP_AFTER_BIRTH_FLAG` | 1-5, 10, 15, 16 | Date-order quality control for impossible LMP-after-birth records. |
| `GA_QC_PLAUSIBLE_RANGE_FLAG` | 1-5, 10, 15, 16 | Plausibility screening for retained gestational-age values. |
| `GA_QC_EXACT_DAYS_PLAUSIBLE_FLAG` | 1-5, 10, 15, 16 | Plausibility screening specific to exact LMP-based day counts. |
| `GA_WEEKS_DISCREPANCY_FROM_RAW` | 1-3, 5, 10, 15, 16 | Reconciliation gap between raw administrative gestational age and derived weeks. |
| `GA_WEEKS_DISCREPANCY_GT1_FLAG` | 1-3, 5, 10, 15, 16 | Quality-control flag for large raw-versus-derived week discrepancies. |
| `GA_VALID_FOR_ANALYSIS_FLAG` | 1-5, 10, 15, 16 | Final analysis-eligibility flag after provenance and plausibility checks. |

### Canonical prematurity indicators

| Variable | Reference numbers | Scope note |
| --- | --- | --- |
| `PRETERM_LT37_FLAG` | 6, 7, 11, 12, 14, 18 | Canonical preterm birth definition based on completed weeks and its standard rate expression per 100 live births. |
| `PRETERM_LT32_FLAG` | 6, 7, 11, 12, 14, 18 | Canonical very-preterm subgroup threshold. |
| `PRETERM_LT28_FLAG` | 6, 7, 11, 12, 14, 18 | Canonical extremely-preterm subgroup threshold. |
| `PRETERM_WHO_3CAT` | 6, 7, 11, 12, 14, 18 | WHO-aligned tripartite subgrouping using completed weeks. |

### Additional detailed or sensitivity indicators

| Variable | Reference numbers | Scope note |
| --- | --- | --- |
| `PRETERM_LT34_FLAG` | 5-9, 11, 14, 19-21 | Analytic threshold support when exact gestational weeks are available, including recent temperature and birth-outcome evidence syntheses. |
| `PRETERM_LT36_FLAG_SENSITIVITY` | 8, 9, 11, 14, 19-20 | Sensitivity or legacy threshold only; not a canonical WHO cutoff. |
| `PRETERM_DETAILED_4CAT` | 5-9, 11, 14, 19-21 | Detailed analytic grouping beyond the canonical WHO tripartite framing. |

### Continuous gestational-shortening indicators

| Variable | Reference numbers | Scope note |
| --- | --- | --- |
| `PRETERM_DAYS_SHORT_OF_37W_EXACT` | 1-5 | Continuous gestational-shortening indicator from exact day dating. |
| `PRETERM_DAYS_SHORT_OF_37W_FINAL` | 1-5 | Continuous gestational-shortening indicator from final reconciled dating. |
| `PRETERM_WEEKS_SHORT_OF_37W_EXACT` | 1-5 | Week-scale continuous shortening indicator from exact day dating. |
| `PRETERM_WEEKS_SHORT_OF_37W_FINAL` | 1-5 | Week-scale continuous shortening indicator from final reconciled dating. |
| `POTENTIAL_PREGNANCY_DAYS_LOST_280` | 4, 5 | Literature-grounded continuous indicator relative to a 280-day reference. |
| `POTENTIAL_PREGNANCY_WEEKS_LOST_280` | 4, 5 | Week-scale version of the 280-day continuous shortening measure. |

### Prenatal care variables

| Variable | Reference numbers | Scope note |
| --- | --- | --- |
| `PRENATAL_VISITS_COUNT` | 13, 15-17, 22 | Administrative prenatal-consultation count variable, with broader WHO indicator context retained separately from source-native SINASC fields. |
| `PRENATAL_VISITS_6PLUS_FLAG` | 13, 15-17, 22 | Ministry-supported administrative threshold of at least 6 prenatal visits, with broader WHO antenatal and routine-indicator context. |
| `PRENATAL_VISITS_SOURCE` | 13, 15-17, 22 | Explicit provenance for the administrative prenatal-visits source used. |
| `PRENATAL_VISITS_RAW_VALUE` | 15, 16 | Raw prenatal-care field value retained for audit and reconstruction. |
| `PRENATAL_VISITS_MISSING_FLAG` | 10, 15, 16 | Missingness flag anchored to administrative field provenance and SINASC quality concerns. |
| `PRENATAL_VISITS_DERIVATION_NOTE` | 13, 15-17, 22 | Explicit note documenting certainty, uncertainty, or band-based derivation. |
| `PRENATAL_START_GESTATIONAL_MONTH` | 13, 15-17, 22 | Administrative start-month field for prenatal care. |

## Master bibliography

1. Henriques LB, Alves EB, Vieira FMDSB, Cardoso BB, D'Angeles ACR, Cruz OG, et al. [Accuracy of gestational age assessment in Brazilian Information System on Live Birth (SINASC): a population study]. Cad Saude Publica. 2019;35(3):e00098918. doi:10.1590/0102-311X00098918.
2. Bonilha EA, Lira MMTA, Freitas M, Aly CMC, Dos Santos PC, Niy DY, et al. Gestational age: comparing estimation methods and live births' profile. Rev Bras Epidemiol. 2023;26:e230016. doi:10.1590/1980-549720230016.
3. Pereira APE, Leal MC, Gama SGN, Domingues RMSM, Schilithz AOC, Bastos MH. Determining gestational age based on information from the Birth in Brazil study. Cad Saude Publica. 2014;30 Suppl 1:S1-S12. doi:10.1590/0102-311X00160313.
4. Diniz CSG, Reis-Queiroz J, Kawai CA, Queiroz MR, Bonilha EA, Niy DY, et al. Potential pregnancy days lost: an innovative measure of gestational age. Rev Saude Publica. 2020;54:88. doi:10.11606/S1518-8787.2020054002098.
5. Vitral GLN, Romanelli RMC, Leonel TA, Gaspar JS, Aguiar RALP, Reis ZSN. Influence of different methods for calculating gestational age at birth on prematurity and small for gestational age proportions: a systematic review with meta-analysis. BMC Pregnancy Childbirth. 2023;23(1):106. doi:10.1186/s12884-023-05411-0.
6. Ohuma EO, Moller AB, Bradley E, Chakwera S, Hussain-Alkhateeb L, Lewin A, et al. National, regional, and global estimates of preterm birth in 2020, with trends from 2010: a systematic analysis. Lancet. 2023;402(10409):1261-1271. doi:10.1016/S0140-6736(23)00878-4.
7. Chawanpaiboon S, Vogel JP, Moller AB, Lumbiganon P, Petzold M, Hogan D, et al. Global, regional, and national estimates of levels of preterm birth in 2014: a systematic review and modelling analysis. Lancet Glob Health. 2019;7(1):e37-e46. doi:10.1016/S2214-109X(18)30451-0.
8. Natarajan G, Shankaran S. Short- and long-term outcomes of moderate and late preterm infants. Am J Perinatol. 2016;33(3):305-317. doi:10.1055/s-0035-1571150.
9. Karnati S, Kollikonda S, Abu-Shaweesh J. Late preterm infants - changing trends and continuing challenges. Int J Pediatr Adolesc Med. 2020;7(1):36-44. doi:10.1016/j.ijpam.2020.02.006.
10. Szwarcwald CL, Leal MC, Esteves-Pereira AP, Almeida WS, Frias PG, Damacena GN, et al. [Evaluation of data from the Brazilian Information System on Live Births (SINASC)]. Cad Saude Publica. 2019;35(10):e00214918. doi:10.1590/0102-311X00214918.
11. World Health Organization. Preterm birth [Internet]. Geneva: World Health Organization; 2023 May 10 [cited 2026 Mar 20]. Available from: https://www.who.int/news-room/fact-sheets/detail/preterm-birth
12. World Health Organization. WHO recommendations on interventions to improve preterm birth outcomes [Internet]. Geneva: World Health Organization; 2015 [cited 2026 Mar 19]. Available from: https://www.who.int/publications/i/item/9789241508988
13. World Health Organization. WHO recommendations on antenatal care for a positive pregnancy experience [Internet]. Geneva: World Health Organization; 2016 [cited 2026 Mar 20]. Available from: https://www.who.int/publications/i/item/9789241549912
14. World Health Organization. Born too soon: decade of action on preterm birth. Findings and actions [Internet]. Geneva: World Health Organization; 2023 [cited 2026 Mar 19]. Available from: https://pmnch.who.int/docs/librariesprovider9/meeting-reports/born-too-soon-2023-executive-summary-en.pdf?download=true&sfvrsn=b8cc472_38
15. Brasil. Ministério da Saúde. Secretaria de Vigilância em Saúde. Departamento de Análise Epidemiológica e Vigilância de Doenças Não Transmissíveis. Declaração de Nascido Vivo: manual de instruções para preenchimento [Internet]. 4a ed. Brasília, DF: Ministério da Saúde; 2022 [cited 2026 Mar 19]. Available from: https://svs.aids.gov.br/daent/cgiae/coesv/sistemas-informacao/sinasc/documentacao/declaracao-nascido-vivo-manual-instrucoes-preenchimento.pdf
16. Brasil. Ministério da Saúde. Dicionário de Dados SINASC tabela DN [Internet]. Brasília, DF: Ministério da Saúde; 2012 [cited 2026 Mar 19]. Available from: https://svs.aids.gov.br/download/Dicionario_de_Dados_SINASC_tabela_DN.pdf
17. Brasil. Ministério da Saúde. Secretaria de Atenção Primária à Saúde. Nota Técnica nº 13/2022-SAPS/MS: indicador “Proporção de gestantes com pelo menos 6 (seis) consultas pré-natal realizadas, sendo a 1ª até a 12ª semana de gestação” [Internet]. Brasília, DF: Ministério da Saúde; 2022 [cited 2026 Mar 19]. Available from: https://www.gov.br/saude/pt-br/centrais-de-conteudo/publicacoes/notas-tecnicas/2022/nota-tecnica-no-13-2022-saps-ms
18. World Health Organization. Births, preterm, rate per 100 live births [Internet]. Geneva: World Health Organization; [cited 2026 Mar 20]. Available from: https://www.who.int/data/gho/data/indicators/indicator-details/GHO/preterm-birth-rate-per-100-live-births
19. Lakhoo DP, Brink N, Radebe L, Craig MH, Pham MD, Haghighi MM, et al. A systematic review and meta-analysis of heat exposure impacts on maternal, fetal and neonatal health. Nat Med. 2025;31(2):684-694. doi:10.1038/s41591-024-03395-8.
20. Nyadanu SD, Dunne J, Tessema GA, Mullins B, Kumi-Boateng B, Bell ML, et al. Maternal exposure to ambient air temperature and adverse birth outcomes: an umbrella review of systematic reviews and meta-analyses. Sci Total Environ. 2024;917:170236. doi:10.1016/j.scitotenv.2024.170236.
21. Requia WJ, Papatheodorou S. Ambient temperature exposure during pregnancy and preterm birth in Brazil. Urban Clim. 2024;53:101783. doi:10.1016/j.uclim.2023.101783.
22. World Health Organization. Routine health facility data indicators for maternal, newborn, child and adolescent health [Internet]. Geneva: World Health Organization; [cited 2026 Mar 20]. Available from: https://cdn.who.int/media/docs/default-source/mca-documents/rmncah/guidance-for-mncah-managers/2_routine-health-facility-indicators-for-mncah.pdf

## Methods note

- Canonical preterm birth is birth before 37 completed weeks of gestation [11,12].
- When the indicator is expressed as a rate, the WHO reference formulation is per 100 live births rather than per total births or resident population [18].
- WHO-aligned prematurity subgroups are `<28`, `28 to <32`, and `32 to <37` completed weeks of gestation [11,12,14].
- `<36 weeks` is not a canonical WHO prematurity cutoff and, if retained, must be labeled as a sensitivity or legacy threshold rather than as a formal standard [8,9,11,14].
- `GA_DAYS_EXACT` is the exact day difference between `DTNASC` and `DTULTMENST` when both dates are valid and ordered correctly [15,16].
- `GA_WEEKS_COMPLETED_FROM_LMP` should be computed as `floor(GA_DAYS_EXACT / 7)` when exact LMP dating is available [1-5].
- When only `GESTACAO` is available, thresholds straddled by the `32-36 weeks` band must remain explicitly indeterminate rather than deterministically assigned.
- `PRETERM_DAYS_SHORT_OF_37W_*` and `POTENTIAL_PREGNANCY_DAYS_LOST_280` are literature-grounded or project-defined continuous indicators and must not be presented as formal WHO standards [4,5].
- The administrative prenatal-care threshold of at least 6 visits has Ministry of Health support, but band-only derivation from `CONSULTAS` must preserve uncertainty whenever the band does not guarantee the threshold [15-17].
- Recent evidence syntheses and Brazilian analyses support the epidemiologic relevance of heat-related prematurity and adverse birth outcomes, but they do not redefine the canonical gestational-age thresholds themselves [19-21].
