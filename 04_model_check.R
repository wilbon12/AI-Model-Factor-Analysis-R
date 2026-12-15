# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 4: Check model identifiers

# Import original data
ai_data <- read.csv("data/llm_data_cleaned.csv")

# Examine model identifiers
model_id <- trimws(ai_data$Model.sha)

# Remove missing and blank identifiers
valid_id <- model_id[
  !is.na(model_id) & nzchar(model_id)
]

# Total evaluation records
print(nrow(ai_data))

# Missing or blank model identifiers
print(nrow(ai_data) - length(valid_id))

# Number of unique model identifiers
print(length(unique(valid_id)))

# Number of repeated identifiers beyond the first
print(sum(duplicated(valid_id)))