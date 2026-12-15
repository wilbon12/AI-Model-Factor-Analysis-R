# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 1: Download and verify data

dir.create("data", showWarnings = FALSE)

# Verified dataset revision
revision <- "eebf923ed8964a6ed107b3efaede0997818d6523"

# Exact dataset location
url <- paste0(
  "https://huggingface.co/datasets/",
  "razsarusi/open-llm-leaderboard-eda/",
  "resolve/", revision,
  "/llm_data_cleaned.csv"
)

# Local dataset
data_file <- "data/llm_data_cleaned.csv"

# Expected SHA-256 fingerprint
expected_hash <- paste0(
  "064cef6e1aef9dfafca2e0adb6764dd11",
  "d18401e629eac2d5feeba9cf59694f8"
)

# Download only if needed
if (!file.exists(data_file)) {
  download.file(url, data_file, mode = "wb")
}

# Verify dataset fingerprint
actual_hash <- digest::digest(
  data_file,
  algo = "sha256",
  file = TRUE,
  serialize = FALSE
)

if (actual_hash != expected_hash) {
  stop("Dataset verification failed.")
}

cat("Dataset verified successfully.\n")

# Import verified data
ai_data <- read.csv(data_file)

print(dim(ai_data))