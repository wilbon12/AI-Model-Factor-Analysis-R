# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 11: Sensitivity analysis

library(psych)

# Run previous correlation analysis
source("05_correlation.R")

# Identify valid model identifiers
model_id <- trimws(ai_data$Model.sha)

valid <- !is.na(model_id) & nzchar(model_id)

# Average scores within each model identifier
unique_models <- aggregate(
  benchmarks[valid, ],
  by = list(Model_ID = model_id[valid]),
  FUN = mean
)

# Remove identifier from statistical variables
benchmarks_unique <- unique_models[, -1]

# Display number of unique identifiers
cat("\nUNIQUE IDENTIFIERS\n")
print(nrow(benchmarks_unique))

# Calculate new correlation matrix
cor_unique <- cor(benchmarks_unique)

# Compare correlation matrices
cat("\nCORRELATION DIFFERENCES\n")
print(round(cor_unique - cor_matrix, 4))

# Largest absolute correlation difference
cat("\nMAXIMUM CORRELATION DIFFERENCE\n")
print(max(abs(cor_unique - cor_matrix)))

# Repeat two-factor analysis
model_sensitivity <- fa(
  benchmarks_unique,
  nfactors = 2,
  fm = "minres",
  rotate = "oblimin"
)

cat("\nSENSITIVITY FACTOR LOADINGS\n")
print(model_sensitivity$loadings, cutoff = 0)

cat("\nFACTOR CORRELATIONS\n")
print(model_sensitivity$Phi)