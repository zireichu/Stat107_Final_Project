# Install missing packages, then load all packages used by the project.
packages <- c("tidyverse", "readr", "knitr", "rmarkdown", "sandwich", "lmtest")
missing <- setdiff(packages, rownames(installed.packages()))
if (length(missing) > 0) install.packages(missing)
invisible(lapply(packages, library, character.only = TRUE))
