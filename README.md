

File Layout:

STAT107_STEM_Project/
├── README.md
├── 00_requirements.R
├── 01_funct_DataCleaning.R
├── 02_funct_DataProcessing.R
├── 03_funct_Plots.R
├── 04_funct_StatisticalAnalysis.R
├── 11_DataCleaning.Rmd
├── 21_DataProcessing.Rmd
├── 31_DataVisualization.Rmd
├── 41_StatisticalAnalysis.Rmd
├── FinalReport.Rmd
└── Most-Recent-Cohorts-Institution.csv.gz


Additional Files Created:

- `12_CleanedData.csv` and `12_CleanedData.RData`
- `22_DataSaving.RData` and `22_GroupSummary.csv`
- `31_GraduationHistogram.png`, `32_STEMShareHistogram.png`, and `33_GraduationBySTEMGroup.png`
- `41_StatisticalResults.RData`
- HTML outputs from the four analysis R Markdown files
- `FinalReport.pdf` (when knitted to PDF; RStudio may use a different output name if changed in the Knit settings)

File descriptions:

- `00_requirements.R`: installs (if needed) and loads every R package used in the project.
- `01_funct_DataCleaning.R`: imports required College Scorecard variables and all PCIP fields; checks required columns.
- `02_funct_DataProcessing.R`: filters to four-year institutions in the 50 states, calculates STEM shares, classifies institutions, and creates group summaries.
- `03_funct_Plots.R`: reusable functions for descriptive plots.
- `04_funct_StatisticalAnalysis.R`: reusable functions for Welch and Wilcoxon tests and the adjusted regression with state-clustered standard errors.
- `11_DataCleaning.Rmd`: imports, cleans, and saves the cleaned dataset.
- `21_DataProcessing.Rmd`: calculates STEM shares, classifies institutions, and creates the group summary.
- `31_DataVisualization.Rmd`: creates descriptive plots and summaries.
- `41_StatisticalAnalysis.Rmd`: runs hypothesis tests and the adjusted regression.
- `FinalReport.Rmd`: final report; code is hidden in the knitted output.
- `Most-Recent-Cohorts-Institution.csv.gz`: compressed source dataset. `readr::read_csv()` reads the `.gz` file directly.

Packages/installation:

The package setup script installs and loads:

- `tidyverse` (including `dplyr` and `ggplot2`)
- `readr`
- `knitr`
- `rmarkdown`
- `sandwich`
- `lmtest`

Run `source("00_requirements.R")` in RStudio. To knit the report to PDF, a LaTeX installation is also required. The recommended option is TinyTeX:

```r
install.packages("tinytex")
tinytex::install_tinytex()
```

Reproduction:

1. Run `00_requirements.R`.
2. Knit `11_DataCleaning.Rmd`. This creates `12_CleanedData.RData` and `12_CleanedData.csv`.
3. Knit `21_DataProcessing.Rmd`. This creates `22_DataSaving.RData` and `22_GroupSummary.csv`.
4. Knit `31_DataVisualization.Rmd`. This creates the three plot PNG files.
5. Knit `41_StatisticalAnalysis.Rmd`. This creates `41_StatisticalResults.RData`.
6. Knit `FinalReport.Rmd` to PDF. The final report recalculates its tables, test statistics, model estimates, and figures from the processed data.
