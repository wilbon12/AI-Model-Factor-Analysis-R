# Are All AI Models Good at the Same Things?

## Understanding the Strengths and Limitations of AI Benchmarks

**Author:** Arunice Wilbon, M.S. Applied Statistics  
**Date:** December 14, 2026

## Research Objective

This research investigates whether AI benchmark
tests measure distinct capabilities or overlapping
aspects of AI performance.

The study examines 4,575 AI evaluation records
across six benchmark tests using exploratory
factor analysis in R.

## Key Findings

- Complex reasoning and broad knowledge scores
  were strongly correlated (0.958).
- Instruction-following scores had weaker
  relationships with other benchmarks.
- A preliminary two-factor solution provided
  an interpretable representation of the data.
- Findings remained consistent across two
  sensitivity analyses.
- Additional instruction-following benchmarks
  are needed to validate the second factor.

## Research Visualization

![AI Benchmark Relationships](figures/nontechnical_summary.png)

## Why This Matters

Organizations should evaluate AI systems based
on the capabilities required for their intended
use rather than relying exclusively on a single
overall performance score.

## Statistical Methodology

- Data quality assessment
- Pearson correlation analysis
- Kaiser-Meyer-Olkin test
- Bartlett's test of sphericity
- Parallel analysis
- Minimum residual factor analysis
- Oblimin and VARIMAX rotation
- Sensitivity analysis

## Data Source

Public AI benchmark evaluation data:

https://huggingface.co/datasets/razsarusi/open-llm-leaderboard-eda

## Reproduce the Research

Open the RStudio project.

Restore the required R packages:

```r
renv::restore()
```

Run the master script:

```r
source("run_all.R")
```

Open `report.html` to view the generated report.

RStudio with Pandoc is required for report generation.

## Research Report

The research report contains a nontechnical
executive summary, visualizations, practical
implications, limitations and a technical appendix.

## Limitations

The second factor is primarily supported by
one benchmark. Related AI model families may
also introduce dependencies between observations.

The findings are exploratory and should not be
interpreted as a ranking of current AI systems.

## AI Assistance Disclosure

Generative AI assisted with code development,
statistical discussions, visualization design
and report drafting.

The author executed the analyses and reviewed
the results. Final interpretations remain the
responsibility of the author.