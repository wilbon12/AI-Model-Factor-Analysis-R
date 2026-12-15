# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 14: Nontechnical visualization

source("05_correlation.R")

# Select benchmark relationships
scores <- c(
  cor_matrix["BBH", "MMLU.PRO"],
  cor_matrix["IFEval", "MMLU.PRO"],
  cor_matrix["IFEval", "BBH"],
  cor_matrix["IFEval", "MATH.Lvl.5"],
  cor_matrix["IFEval", "GPQA"],
  cor_matrix["IFEval", "MUSR"]
)

labels <- c(
  "Complex reasoning & broad knowledge",
  "Instructions & broad knowledge",
  "Instructions & complex reasoning",
  "Instructions & advanced math",
  "Instructions & scientific knowledge",
  "Instructions & multistep reasoning"
)

# Reusable chart function
draw_summary <- function() {
  
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par))
  
  par(mar = c(5, 24, 5, 3))
  
  positions <- barplot(
    rev(scores),
    names.arg = rev(labels),
    horiz = TRUE,
    las = 1, cex.names = 0.85,
    col = rev(c("steelblue", rep("seagreen", 5))),
    border = NA,
    xlim = c(0, 1.1),
    main = "Not All AI Tests Measure the Same Thing",
    xlab = "Correlation between test scores"
  )
  
  text(
    rev(scores) + 0.02,
    positions,
    labels = sprintf("%.2f", rev(scores)),
    pos = 4
  )
}

# Save visualization
dir.create("figures", showWarnings = FALSE)

png(
  "figures/nontechnical_summary.png",
  width = 4200,
  height = 2100,
  res = 300
)

draw_summary()

dev.off()

# Display visualization
draw_summary()