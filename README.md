# R for Data Science: study repository

My workspace for learning R during my data science minor.

## Getting started

1. Install **R**: https://cran.r-project.org
2. Install **RStudio Desktop** (the usual editor for R): https://posit.co/download/rstudio-desktop/
3. Clone this repository, then open `r-data-science.Rproj` in RStudio.
   Opening the project sets the working directory, so paths like `data/students.csv` work.
4. Open a script in `scripts/` and run it line by line with **Ctrl+Enter** (**Cmd+Enter** on Mac).

## Structure

```
.
├── r-data-science.Rproj      RStudio project file
├── data/
│   └── students.csv          small practice dataset (made up)
├── scripts/
│   ├── 01_basics.R           variables, types, logic, loops, functions
│   ├── 02_vectors_and_data_frames.R
│   ├── 03_import_and_explore.R   read a CSV, summaries, groups, a linear model
│   └── 04_visualization.R    histogram, boxplot, bar chart, scatter plot
└── output/                   plots and results (not committed to git)
```

The scripts use only base R, so they run without installing any packages.

## Useful packages to install later

```r
install.packages(c("tidyverse", "readxl", "rmarkdown"))
```

- **tidyverse**: `dplyr` (data manipulation), `ggplot2` (plots), `readr`, `tidyr` and more
- **readxl**: read Excel files
- **rmarkdown**: reports that combine code, results and text

## Resources

- *R for Data Science* (free online book): https://r4ds.hadley.nz
- RStudio cheatsheets: https://posit.co/resources/cheatsheets/
- In R, `?function_name` opens the help page for any function
