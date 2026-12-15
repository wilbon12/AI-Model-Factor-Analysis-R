# Project: AI Model Factor Analysis
# Author: Arunice Wilbon
# Step 13: Factor loading visualization

library(psych)

source("09_factor_analysis.R")

# Extract factor loadings
L <- as.matrix(model_2$loadings)

# Identify factors by their loading patterns
f1 <- which.max(abs(L["GPQA", ]))
f2 <- which.max(abs(L["IFEval", ]))

stopifnot(f1 != f2)

L <- L[, c(f1, f2)]

# Maintain consistent factor directions
L[, 1] <- L[, 1] * sign(L["GPQA", 1])
L[, 2] <- L[, 2] * sign(L["IFEval", 2])

# Create a reusable visualization
draw_loadings <- function() {
  
  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par))
  
  par(mfrow = c(1, 2),
      mar = c(5, 8, 4, 2))
  
  barplot(
    rev(L[, 1]),
    names.arg = rev(rownames(L)),
    horiz = TRUE,
    las = 1,
    col = "steelblue",
    xlim = c(-0.3, 1.1),
    xlab = "Factor Loading",
    main = "Reasoning and Knowledge"
  )
  
  abline(v = 0)
  
  barplot(
    rev(L[, 2]),
    names.arg = rev(rownames(L)),
    horiz = TRUE,
    las = 1,
    col = "seagreen",
    xlim = c(-0.3, 1.1),
    xlab = "Factor Loading",
    main = "Possible Instruction-Following Dimension"
  )
  
  abline(v = 0)
}

# Create figures folder if needed
dir.create("figures", showWarnings = FALSE)

# Save high-resolution visualization
png(
  "figures/factor_loadings.png",
  width = 3600,
  height = 1800,
  res = 300
)

draw_loadings()

dev.off()

# Display visualization
draw_loadings()