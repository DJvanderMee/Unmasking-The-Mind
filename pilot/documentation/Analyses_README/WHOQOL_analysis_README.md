# WHOQOL-BREF scoring and reporting

The annotated analysis is `code/WHOQOL_BREF_scoring_and_descriptives.Rmd`.
It reads the corrected original-direction item TSV and the participant table.
No raw-source imports or item-file corrections occur in this analysis.

The report contains four 0–100 domain scores and the two individual global
questions on their original 1–5 scales. No total score is calculated, following
the researcher's decision. Alpha is calculated for domains only. The script
documents its formula, reverse items, missing-data rules and statistical conventions.

Run from the GitHub data directory:

```r
rmarkdown::render(
  "code/WHOQOL_BREF_scoring_and_descriptives.Rmd",
  params = list(project_root = normalizePath("."), batch = "2025")
)
```

Or use base R without installing report-rendering packages:

```text
Rscript code/run_WHOQOL_descriptives.R .
```

The runner executes the R Markdown's actual calculation chunks. It does not
contain a second copy of the scoring code. Both routes write the same score
TSV/JSON, results tables, figures and HTML results summary.

The two groups are questionnaire_only and laboratory_completed, using
participation_type rather than original recruitment source. Sample counts
distinguish absent questionnaire rows from wholly missing responses.

Scores are saved in `derivatives/Questionnaire scores/who_qol_scores.tsv` and
`who_qol_scores.json`. JSON contains only labels and coding. Formulae and
missing-data rules are in `documentation/Codebooks/codebook_derivates.xlsx` and the Rmd.
Results are under `results/tables/WHOQOL` and `results/figures/WHOQOL`.

The calculations were executed in R and independently checked in Python.
The current environment lacks rmarkdown and knitr, so knitting the Rmd itself
was not tested here. The base-R HTML summary is available for immediate review.

The old prose claiming normal distributions and particular reliability levels
must be checked against these newly calculated results. It has not been inserted
as an automatic conclusion. No participant or item files are changed by this analysis.
