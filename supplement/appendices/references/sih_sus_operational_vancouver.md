# SIH/SUS Operational Semantics: Vancouver Reference Set

Reference numbers in the maps below correspond to the numbered master bibliography.

## Field and rule-to-reference map

| Field or rule | Reference numbers | Scope note |
| --- | --- | --- |
| AIH as the administrative observation unit (`N_AIH`) | 1-6 | The AIH is an authorization and payment record for hospitalization, not automatically a person-level longitudinal episode. |
| Admission date (`DT_INTER`) | 1-4 | Official SIH documentation and DATASUS hospital-production pages support admission-timing semantics. |
| Discharge date (`DT_SAIDA`) | 1-4 | Official SIH documentation and DATASUS hospital-production pages support discharge-timing semantics. |
| Municipality of patient residence (`MUNIC_RES`) | 1-4 | Residence geography is part of the official SIH administrative context and must remain distinct from place-of-care geography. |
| Municipality of hospital location (`MUNIC_MOV`) | 3, 4 | The raw field name is observed in local 2020-2024 bronze headers, but the exact raw export label-to-meaning correspondence is not fully spelled out in the supplied official sources; the repository therefore treats this mapping as project-operational support for place-of-care geography. |
| Age unit and age value (`COD_IDADE`, `IDADE`) | 1, 2 | Official SIH documentation supports age coding and age-value interpretation for analytical age flags. |
| Hospital establishment identifiers (`CNES`, `CGC_HOSP`) | 1-4 | Official SIH documentation and DATASUS hospital-production pages support establishment-level administrative identification. |
| Principal diagnosis (`DIAG_PRINC`) | 1, 6, 7, 9 | Principal diagnosis is an official SIH diagnostic field and must remain distinct from secondary or any-diagnosis logic. |
| Secondary and additional diagnoses (`DIAG_SECUN`, `DIAGSEC1`-`DIAGSEC9`) | 1, 6, 7, 9 | Secondary or additional diagnosis fields support broader morbidity characterization and sensitivity logic. |
| Discharge or death field (`MORTE`) | 1-4 | Official SIH administrative context supports explicit hospitalization death status rather than inference from diagnosis alone. |
| External-cause support fields (`CID_NOTIF`, `CID_ASSO`, `CID_MORTE`) | 1, 3, 4, 8 | The fields are observed in local 2020-2024 bronze headers and are analytically useful for explicit external-cause flagging, but the supplied official sources do not provide a field-by-field raw export dictionary for all three labels; the repository therefore documents their exact raw-label semantics as project-operational. |
| Same-AIH row collapse (`N_AIH`, `IDENT`, `SEQUENCIA`, `DT_INTER`, `DT_SAIDA`, `VAL_TOT`) | 5, 6 | AIH-level collapse is a methodological step supported by SIH methodological literature and by current repository code inspection, not by an explicit official standard for the local implementation. |
| Episode composition across AIHs (`N_AIH`, `CNES`, `CGC_HOSP`, `NASC`, `SEXO`, `MUNIC_RES`, `CEP`, `PROC_SOLIC`, `PROC_REA`, ICU-support fields) | 5, 6 | Episode composition is a methodological or project-operational layer. The current repository inspects these observed header fields when present, but the rule remains methodological unless an official source specifies the same composition logic. |

## Master bibliography

1. Brasil. Ministério da Saúde. Manual técnico operacional do Sistema de Informação Hospitalar do SUS [Internet]. Brasília, DF: Ministério da Saúde; 2012 [cited 2026 Mar 20]. Available from: https://bvsms.saude.gov.br/bvs/publicacoes/manual_tecnico_sistema_informacao_hospitalar_sus.pdf
2. Brasil. Ministério da Saúde. Auditoria no SUS: noções básicas sobre sistemas de informações [Internet]. Brasília, DF: Ministério da Saúde; 2004 [cited 2026 Mar 20]. Available from: https://bvsms.saude.gov.br/bvs/publicacoes/auditoria_sus.pdf
3. Brasil. Ministério da Saúde. Produção Hospitalar (SIH/SUS) [Internet]. Brasília, DF: DATASUS; [cited 2026 Mar 20]. Available from: https://datasus.saude.gov.br/acesso-a-informacao/producao-hospitalar-sih-sus/
4. Brasil. Ministério da Saúde. Morbidade Hospitalar do SUS (SIH/SUS) [Internet]. Brasília, DF: DATASUS; [cited 2026 Mar 20]. Available from: https://datasus.saude.gov.br/acesso-a-informacao/morbidade-hospitalar-do-sus-sih-sus/
5. Portela MC, Schramm JMA, Pepe VLE, Noronha MF, Pinto CAM, Cianeli MP. Algoritmo para a composição de dados por internação a partir do sistema de informações hospitalares do sistema único de saúde (SIH/SUS). Cad Saude Publica. 1997;13(4):771-774. doi:10.1590/S0102-311X1997000400020.
6. Bittencourt SA, Camacho LAB, Leal MC. O Sistema de Informação Hospitalar e sua aplicação na saúde coletiva. Cad Saude Publica. 2006;22(1):19-30. doi:10.1590/S0102-311X2006000100003.
7. Mathias TAF, Soboll MLMS. Confiabilidade de diagnósticos nos formulários de autorização de internação hospitalar. Rev Saude Publica. 1998;32(6):526-532. doi:10.1590/S0034-89101998000600005.
8. Tomimatsu MFAI, Andrade SM, Soares DA, Mathias TAF, Sapata MPM, Souza RKT. Qualidade da informação sobre causas externas no Sistema de Informações Hospitalares. Rev Saude Publica. 2009;43(3):413-420. doi:10.1590/S0034-89102009005000019.
9. Domingues RMSM, Meijinhos LS, Guillen LCT, Dias MAB, Saraceni V, Pinheiro RS, et al. Estudo de validação das internações obstétricas no Sistema de Informações Hospitalares do Sistema Único de Saúde para a vigilância da morbidade materna: Brasil, 2021-2022. Epidemiol Serv Saude. 2024;33:e20231252. doi:10.1590/S2237-96222024v33e20231252.pt.

## Methods note

- AIH is an administrative hospitalization authorization and payment record, not automatically a one-record-per-person longitudinal dataset [1-6].
- Admission date and discharge date must remain analytically distinct [1-4].
- Municipality of hospital location and municipality of residence must remain analytically distinct [1-4].
- Principal diagnosis and secondary or any diagnosis must remain analytically distinct [1, 6, 7, 9].
- External-cause handling must remain explicit and source-system-specific, especially when operationalized through observed raw SIH fields such as `CID_NOTIF`, `CID_ASSO`, and `CID_MORTE` [1, 3, 4, 8].
- When the pipeline collapses repeated AIH rows or links multiple AIHs into hospitalization episodes, that composition rule must be labeled as methodological or project-operational unless an official source specifies the same implementation directly [5, 6].
