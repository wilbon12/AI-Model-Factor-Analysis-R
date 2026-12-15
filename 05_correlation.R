# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 5: Preliminary correlation analysis

# Import original data
ai_data <- read.csv("data/llm_data_cleaned.csv")

# Select six benchmark variables
benchmarks <- ai_data[, c(
  "IFEval",
  "BBH",
  "MATH.Lvl.5",
  "GPQA",
  "MUSR",
  "MMLU.PRO"
)]

# Calculate Pearson correlation matrix
cor_matrix <- cor(benchmarks, method = "pearson")

# Display correlations to three decimal places
print(round(cor_matrix, 3))