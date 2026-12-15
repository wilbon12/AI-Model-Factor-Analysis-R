# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 9: Exploratory factor analysis

library(psych)

# Run previous correlation analysis
source("05_correlation.R")

# Extract one factor
model_1 <- fa(
  benchmarks,
  nfactors = 1,
  fm = "minres",
  rotate = "none"
)

# Extract two factors
model_2 <- fa(
  benchmarks,
  nfactors = 2,
  fm = "minres",
  rotate = "oblimin"
)

# Extract three factors
model_3 <- fa(
  benchmarks,
  nfactors = 3,
  fm = "minres",
  rotate = "oblimin"
)

# Display factor loadings
print(model_1$loadings, cutoff = 0)
print(model_2$loadings, cutoff = 0)
print(model_3$loadings, cutoff = 0)

# Compare residuals and degrees of freedom
comparison <- data.frame(
  Factors = c(1, 2, 3),
  RMSR = c(model_1$rms, model_2$rms, model_3$rms),
  DF = c(model_1$dof, model_2$dof, model_3$dof)
)

print(comparison)

# Examine three-factor communalities
print(model_3$communality)

# Examine correlations between factors
print(model_3$Phi)