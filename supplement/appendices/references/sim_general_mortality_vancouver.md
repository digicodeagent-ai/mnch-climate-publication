# General SIM Mortality Semantics: Vancouver Reference Set

This module documents general SIM mortality semantics outside the specialized stillbirth or fetal-death module. Reference numbers in the maps below correspond to the numbered master bibliography.

## Field and rule-to-reference map

| Field or rule | Reference numbers | Scope note |
| --- | --- | --- |
| Death type (`TIPOBITO`) | 1, 2 | Official SIM or DO field used to distinguish death types and to keep the general-mortality analytical block separate from the fetal-death block. |
| Date of death (`DTOBITO`) | 1, 2 | Official death-date field for the general SIM mortality record. |
| Date of birth (`DTNASC`) | 1, 2 | Official birth-date field carried on the SIM record for age derivation and quality control. |
| Underlying or basic cause (`CAUSABAS`) | 1-4, 8 | Official underlying-cause field and the primary variable for basic-cause analysis. |
| Original underlying-cause field (`CAUSABAS_O`) | 1, 2 | Observed in local 2020-2024 bronze headers but not currently materialized into `silver_sim`; it remains an official source-native field distinct from `CAUSABAS`. |
| Medical certification line fields (`LINHAA`, `LINHAB`, `LINHAC`, `LINHAD`, `LINHAII`) | 1-4, 6, 8 | Official line fields support explicit multiple-cause or mention-based analysis. |
| Original line fields (`LINHAA_O`, `LINHAB_O`, `LINHAC_O`, `LINHAD_O`, `LINHAII_O`) | 1, 2 | These exact `_O` line-field variants were not observed in local 2020-2024 bronze headers and are therefore not documented as current operational inputs in this repository. |
| Municipality of residence (`CODMUNRES`) | 1, 2 | Official municipality-of-residence field. |
| Municipality of occurrence (`CODMUNOCOR`) | 1, 2 | Official municipality-of-occurrence field used as the current canonical municipal key in `silver_sim`. |
| Place of occurrence (`LOCOCOR`) | 1, 2 | Observed in local 2020-2024 bronze headers but not currently consumed in `silver_sim`; it remains an official source-native place-of-occurrence field. |
| Age (`IDADE`) and sex (`SEXO`) | 1, 2 | Official fields used by the current silver pipeline to derive age flags and sex stratification support. |
| Any-mention multiple-cause query over line fields | 2-4, 6, 8 | Mention-based analysis is a valid project-operational use of official line fields, but it is analytically distinct from the official underlying-cause variable. |
| Downstream neonatal, infant, and under-five mortality indicators | 9-11 | WHO indicator metadata define these as live-birth-based downstream rates; they are not source-native SIM fields. |
| Cause-selection quality and garbage-code context | 2-5, 7-8 | Official coding guidance and peer-reviewed quality studies support explicit caution on underlying-cause selection and overall cause-of-death quality. |
| Heat-related under-five mortality context in Brazil | 12 | Brazilian epidemiologic context for downstream child-mortality analyses using mortality records. |

## Master bibliography

1. Brasil. Ministério da Saúde. Dicionário de dados da tabela DO [Internet]. Brasília, DF: Ministério da Saúde; 2025 [cited 2026 Mar 19]. Available from: https://svs.aids.gov.br/daent/cgiae/coesv/sistemas-informacao/sim/documentacao/dicionario-de-dados-SIM-tabela-DO.pdf
2. Brasil. Ministério da Saúde. Declaração de Óbito: manual de instruções para preenchimento [Internet]. Brasília, DF: Ministério da Saúde; 2022 [cited 2026 Mar 20]. Available from: https://svs.aids.gov.br/daent/cgiae/coesv/sistemas-informacao/sim/documentacao/declaracao-obito-manual-instrucoes-preenchimento.pdf
3. Brasil. Ministério da Saúde. Protocolos de codificações especiais em mortalidade [Internet]. Brasília, DF: Ministério da Saúde; 2013 [cited 2026 Mar 19]. Available from: https://svs.aids.gov.br/daent/cgiae/coesv/sistemas-informacao/sim/documentacao/protocolos-codificacoes-especiais-mortalidade.pdf
4. Brasil. Ministério da Saúde. Causa Múltipla [Internet]. Brasília, DF: DAENT/SVSA/MS; [cited 2026 Mar 20]. Available from: https://svs.aids.gov.br/daent/centrais-de-conteudos/aplicativos/causa-multipla/
5. Fajardo S, Aerts DRGC, Bassanesi SL. Acurácia da equipe do Sistema de Informações sobre Mortalidade na seleção da causa básica do óbito em capital no Sul do Brasil. Cad Saude Publica. 2009;25(10):2218-2228. doi:10.1590/S0102-311X2009001000012.
6. Santo AH, Pinheiro CE. Tabulador de causas múltiplas de morte. Rev Bras Epidemiol. 1999;2(1-2):90-97. doi:10.1590/S1415-790X1999000100009.
7. Marinho MF, França EB, Teixeira RA, Ishitani LH, Cunha CC, Santos MR, et al. Dados para a saúde: impacto na melhoria da qualidade da informação sobre causas de óbito no Brasil. Rev Bras Epidemiol. 2019;22 Suppl 3:e190005.supl.3. doi:10.1590/1980-549720190005.supl.3.
8. World Health Organization. International statistical classification of diseases and related health problems, 10th revision. Volume 2: Instruction manual [Internet]. Geneva: World Health Organization; 2019 [cited 2026 Mar 20]. Available from: https://icd.who.int/browse10/Content/statichtml/ICD10Volume2_en_2019.pdf
9. World Health Organization. Neonatal mortality rate (per 1000 live births) [Internet]. Geneva: World Health Organization; [cited 2026 Mar 20]. Available from: https://www.who.int/data/gho/indicator-metadata-registry/imr-details/67
10. World Health Organization. Infant mortality rate (between birth and 11 months per 1000 live births) [Internet]. Geneva: World Health Organization; [cited 2026 Mar 20]. Available from: https://www.who.int/data/gho/indicator-metadata-registry/imr-details/1
11. World Health Organization. Under-five mortality rate (probability of dying by age 5 per 1000 live births) [Internet]. Geneva: World Health Organization; [cited 2026 Mar 20]. Available from: https://www.who.int/data/gho/data/indicators/indicator-details/GHO/under-five-mortality-rate-%28probability-of-dying-by-age-5-per-1000-live-births%29
12. Silveira IH, Rebouças P, Pescarini J, Cortes TR, Oliveira BFA, Neves DJD, et al. Effects of ambient temperature on under-five mortality: a nationwide space-time-stratified case-crossover study in Brazil. Environ Res. 2025;285(Pt 5):122683. doi:10.1016/j.envres.2025.122683.

## Methods note

- This module covers general SIM mortality semantics outside the specialized fetal or stillbirth analytical block.
- Underlying or basic cause logic and multiple-cause mention logic must remain distinct [1-8].
- `CAUSABAS` must not be collapsed into any-mention flags [1-4].
- Line-field mentions and multiple-cause queries must remain explicit [1-4,6,8].
- Municipality of residence and municipality of occurrence must remain analytically distinct [1,2].
- Any project query over multiple-cause mentions must be labeled as project-operational use of official fields rather than as a replacement for the official underlying-cause variable [2-4,6,8].
- Any downstream neonatal, infant, or under-five mortality rate must be labeled as a project indicator built from mortality counts and appropriate live-birth denominators rather than as a source-native SIM field [9-12].
