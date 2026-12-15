# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 3: Data quality assessment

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

# Check data types
str(benchmarks)

# Check missing values
print(colSums(is.na(benchmarks)))

# Examine descriptive statistics
print(summary(benchmarks))

# Count identical records in original data
print(sum(duplicated(ai_data)))