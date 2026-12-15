# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 8: Determine number of factors

library(psych)

# Run previous correlation analysis
source("05_correlation.R")

# Create a reusable function
draw_parallel <- function() {
  
  set.seed(123)
  
  fa.parallel(
    benchmarks,
    fa = "fa",
    fm = "minres",
    n.iter = 100,
    quant = 0.95,
    main = "Determining the Number of AI Factors"
  )
}

# Display parallel analysis
parallel_result <- draw_parallel()

# Create folder if needed
dir.create("figures", showWarnings = FALSE)

# Save high-resolution visualization
png(
  "figures/parallel_analysis.png",
  width = 2400,
  height = 1800,
  res = 300
)

draw_parallel()

dev.off()

# Display recommended number of factors
print(parallel_result$nfact)