# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 6: Correlation visualization

library(corrplot)

# Run our previous correlation script
source("05_correlation.R")

# Create a folder for visualizations
dir.create("figures", showWarnings = FALSE)

# Create a reusable plotting function
draw_heatmap <- function() {
  corrplot(
    cor_matrix,
    method = "color",
    type = "upper",
    addCoef.col = "black",
    tl.col = "black",
    tl.srt = 45,
    diag = FALSE,
    col = colorRampPalette(
      c("#B2182B", "white", "#2166AC")
    )(200),
    title = "Relationships Between AI Benchmarks",
    mar = c(0, 0, 3, 0)
  )
}

# Display visualization in RStudio
draw_heatmap()

# Save a high-resolution image
png(
  "figures/correlation_heatmap.png",
  width = 2400,
  height = 2000,
  res = 300
)

draw_heatmap()

dev.off()