# religion-netherlands-2036
Religion in the Netherlands, 2036: EVS forecast

Individual assignment "Religion in Europe, 2036" (Sociology, KSE). The project calculates believing, belonging and practice by birth cohort and survey wave for the Netherlands, forecasts each dimension to 2036 with a prediction range, and tests the forecast on a past wave (back-cast).

## Data
EVS Trend File 1981-2017 (ZA7503, v3.0.0), 5 waves, Netherlands only (S003 = 528).
Source: GESIS, https://search.gesis.org/research_data/ZA7503?lang=en (doi: 10.4232/1.14021). Free after registration. The data file is not included in this repository because of GESIS terms of use.

## How to run
1. Download `ZA7503_v3-0-0.sav` from GESIS (SPSS format) and save it in the same folder as the script under the name `ZA7503.sav`.
2. In R, install the packages once: `install.packages(c("haven", "dplyr", "ggplot2"))`.
3. Open `religion code.R` in RStudio and run it. It saves the tables and plots (PNG) to the project folder.

## Files
- `religion code.R`: analysis code
- `results.pdf`: tables with cohorts
- `Losing my religion.pdf`: claim checked against a source
- `AI Log`: https://claude.ai/share/1a4ebf8f-6f6b-454c-91d0-9a4c42591e5e
