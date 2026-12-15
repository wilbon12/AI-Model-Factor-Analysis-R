# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 12: Raw score sensitivity analysis

library(psych)

source("05_correlation.R")

# Select raw benchmark scores
raw_benchmarks <- ai_data[, c(
  "IFEval.Raw",
  "BBH.Raw",
  "MATH.Lvl.5.Raw",
  "GPQA.Raw",
  "MUSR.Raw",
  "MMLU.PRO.Raw"
)]

# Use consistent benchmark names
names(raw_benchmarks) <- names(benchmarks)

# Check missing values
print(colSums(is.na(raw_benchmarks)))

# Identify complete records
valid_raw <- complete.cases(
  raw_benchmarks, benchmarks
)

print(sum(valid_raw))

# Compare correlation matrices
cor_raw <- cor(raw_benchmarks[valid_raw, ])
cor_adjusted <- cor(benchmarks[valid_raw, ])

print(round(cor_raw - cor_adjusted, 4))

# Largest correlation difference
print(max(abs(cor_raw - cor_adjusted)))

# Repeat factor analysis using raw scores
model_raw <- fa(
  raw_benchmarks[valid_raw, ],
  nfactors = 2,
  fm = "minres",
  rotate = "oblimin"
)

print(model_raw$loadings, cutoff = 0)

print(model_raw$Phi)