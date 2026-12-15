# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 10: Compare rotation methods

library(psych)

source("09_factor_analysis.R")

# Two-factor VARIMAX solution
model_varimax <- fa(
  benchmarks,
  nfactors = 2,
  fm = "minres",
  rotate = "varimax"
)

# Display Oblimin loadings
cat("\nOBLIMIN ROTATION\n")
print(model_2$loadings, cutoff = 0)

# Display VARIMAX loadings
cat("\nVARIMAX ROTATION\n")
print(model_varimax$loadings, cutoff = 0)

# Correlation between Oblimin factors
cat("\nFACTOR CORRELATIONS\n")
print(model_2$Phi)

# Compare residual errors
print(data.frame(
  Rotation = c("Oblimin", "Varimax"),
  RMSR = c(model_2$rms, model_varimax$rms)
))