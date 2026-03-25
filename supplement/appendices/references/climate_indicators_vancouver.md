# Climate Indicators: Vancouver Reference Set

Reference numbers in the map below correspond to the numbered master bibliography.

## Indicator-to-reference map

| Indicator | Reference numbers | Scope note |
| --- | --- | --- |
| `TMAX_C` | 1-6, 16 | Measurement, station practice, source provenance, reanalysis fallback, and metadata governance. |
| `RH_MIN_PCT` | 1-6, 16 | Humidity measurement practice, source provenance, reanalysis fallback, and metadata governance. |
| `RH_MEAN_PCT` | 1-6, 16 | Humidity measurement practice, source provenance, reanalysis fallback, and metadata governance. |
| `RH_MAX_PCT` | 1-6, 16 | Humidity measurement practice, source provenance, reanalysis fallback, and metadata governance. |
| `HEAT_INDEX_C` | 1, 2, 5-8, 16, 17 | Physiological and operational basis from Steadman and Rothfusz, applied within project-specific daily inputs and interpreted against maternal or perinatal heat-index usage literature. |
| `HEATWAVE_LEN_P95` | 2, 5, 6, 9-15, 16 | Percentile-based heatwave framing, extreme-index lineage, epidemiologic context, and data-management governance. |

## Master bibliography

1. World Meteorological Organization. Guide to Instruments and Methods of Observation. WMO-No. 8. 2021/2018 ed. Geneva: World Meteorological Organization; 2021.
2. World Meteorological Organization. Guide to Climatological Practices. WMO-No. 100. 3rd ed. Geneva: World Meteorological Organization; 2011.
3. Instituto Nacional de Meteorologia (BR). BDMEP – Dados Históricos [Internet]. Brasília: INMET; [cited 2026 Mar 19]. Available from: https://portal.inmet.gov.br/servicos/bdmep-dados-hist%C3%B3ricos
4. Instituto Nacional de Meteorologia (BR). Estações Automáticas [Internet]. Brasília: INMET; [cited 2026 Mar 19]. Available from: https://portal.inmet.gov.br/servicos/esta%C3%A7%C3%B5es-autom%C3%A1ticas
5. Hersbach H, Bell B, Berrisford P, Hirahara S, Horányi A, Muñoz-Sabater J, et al. The ERA5 global reanalysis. Q J R Meteorol Soc. 2020;146(730):1999-2049. doi:10.1002/qj.3803.
6. Muñoz-Sabater J, Dutra E, Agustí-Panareda A, Albergel C, Arduini G, Balsamo G, et al. ERA5-Land: a state-of-the-art global reanalysis dataset for land applications. Earth Syst Sci Data. 2021;13(9):4349-4383. doi:10.5194/essd-13-4349-2021.
7. Steadman RG. The assessment of sultriness. Part I: A temperature-humidity index based on human physiology and clothing science. J Appl Meteorol. 1979;18(7):861-873. doi:10.1175/1520-0450(1979)018<0861:TAOSPI>2.0.CO;2.
8. Rothfusz LP. The heat index "equation" (or, more than you ever wanted to know about heat index). Technical Attachment SR 90-23. Fort Worth (TX): National Weather Service, Southern Region Headquarters; 1990.
9. Perkins SE, Alexander LV. On the measurement of heat waves. J Climate. 2013;26(13):4500-4517. doi:10.1175/JCLI-D-12-00383.1.
10. Anderson GB, Bell ML. Heat waves in the United States: mortality risk during heat waves and effect modification by heat wave characteristics in 43 U.S. communities. Environ Health Perspect. 2011;119(2):210-218. doi:10.1289/ehp.1002313.
11. Diniz FR, Gonçalves FLT, Sheridan S. Heat Wave and Elderly Mortality: Historical Analysis and Future Projection for Metropolitan Region of São Paulo, Brazil. Atmosphere. 2020;11(9):933. doi:10.3390/atmos11090933.
12. Moraes SL de, Almendra R, Barrozo LV. Impact of heat waves and cold spells on cause-specific mortality in the city of São Paulo, Brazil. Int J Hyg Environ Health. 2022;239:113861. doi:10.1016/j.ijheh.2021.113861.
13. Frich P, Alexander LV, Della-Marta P, Gleason B, Haylock M, Klein Tank AMG, et al. Observed coherent changes in climatic extremes during the second half of the twentieth century. Clim Res. 2002;19:193-212. doi:10.3354/cr019193.
14. Zhang X, Hegerl GC, Zwiers FW, Kenyon J. Avoiding inhomogeneity in percentile-based indices of temperature extremes. J Climate. 2005;18(11):1641-1651. doi:10.1175/JCLI3366.1.
15. Kephart JL, Sánchez BN, Moore J, Schinasi LH, Bakhtsiyarava M, Ju Y, et al. City-level impact of extreme temperatures and mortality in Latin America. Nat Med. 2022;28(8):1700-1705. doi:10.1038/s41591-022-01872-6.
16. World Meteorological Organization. Guidelines on Climate Data Management. WMO/TD-No. 1376. Geneva: World Meteorological Organization; 2007.
17. Brimicombe C, Conway F, Portela A, Lakhoo D, Roos N, Gao C, et al. A scoping review on heat indices used to measure the effects of heat on maternal and perinatal health. BMJ Public Health. 2024;2(1):e000308. doi:10.1136/bmjph-2023-000308.

## Methods note

`HEAT_INDEX_C` is grounded in Steadman's physiological formulation and apparent-temperature framework together with the Rothfusz regression used operationally by the U.S. National Weather Service [7,8].

If `HEAT_INDEX_C` is derived from daily `TMAX_C` plus daily `RH_MEAN_PCT`, it must be described as a project-defined daily heat-stress proxy rather than as a direct implementation of an hourly operational heat-index standard.

The maternal and perinatal health literature uses multiple heat indices in practice. If the project selects one operational formulation, that choice should be documented explicitly rather than implied to be the unique standard for maternal or perinatal heat research [17].

`HEATWAVE_LEN_P95` is a project-defined percentile-based heatwave duration metric informed by the heatwave-measurement and climate-extremes literature [9,13,14]. It must not be labelled an ETCCDI index unless the implementation exactly matches the ETCCDI definition, including threshold construction, base-period handling, and run-length rules.
