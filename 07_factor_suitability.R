# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 7: Factor analysis suitability

library(psych)

# Run our correlation analysis
source("05_correlation.R")

# Kaiser-Meyer-Olkin test
kmo_result <- KMO(cor_matrix)

print(kmo_result)

# Bartlett's test of sphericity
bartlett_result <- cortest.bartlett(
  cor_matrix,
  n = nrow(benchmarks)
)

print(bartlett_result)