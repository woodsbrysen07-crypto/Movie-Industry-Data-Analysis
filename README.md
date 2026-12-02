# Movie Industry Data Analysis

This project explores whether movie production budgets are associated with box-office gross revenue and compares gross revenue across genres.

## Research questions
1. Are larger production budgets associated with higher box-office gross revenue?
2. Does box-office gross revenue vary across movie genres?

## Dataset
The dataset is the Movie Industry CSV from Daniel Grijalva's movie-stats repository:
https://raw.githubusercontent.com/danielgrijalva/movie-stats/refs/heads/master/movies.csv

The analysis found a Pearson correlation of approximately **0.740** between budget and gross among records with valid positive values for both variables. This indicates a strong positive association, not proof that a larger budget causes higher revenue. Among genres with at least 20 movies, Animation had the highest median gross in the analyzed dataset.

## Project folders
- `Data/` — dataset and data notes
- `Proposal/` — project proposal
- `Project/` — R/R Markdown analysis, report, figures, and tables
- `Presentation/` — presentation slides

## Reproducing the analysis
Download the CSV from the link above into `Data/movies.csv`, open the R Markdown file in RStudio, install the listed packages if needed, and knit the report to HTML.

Results describe patterns in this dataset and should not be interpreted as causal findings.