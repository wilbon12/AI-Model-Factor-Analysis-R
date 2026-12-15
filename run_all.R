# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Master Script: Reproduce the research

cat("Starting research project...\n")

# Data preparation and quality checks
source("01_import.R")
source("02_examine.R")
source("03_quality.R")
source("04_model_check.R")

# Generate analysis, figures and report
rmarkdown::render(
  "report.Rmd",
  output_file = "report.html",
  envir = new.env()
)

cat("\nResearch project completed.\n")
cat("Open report.html to view the results.\n")