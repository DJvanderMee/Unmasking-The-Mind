# SCS analysis

This analysis covers pilot batch 2025 and reports questionnaire-only and laboratory-completed participants separately. Participant metadata determines the groups; item files are not altered.

## Open the results

- `results/tables/SCS/scs_table3.xlsx`: Table 3 with one sheet per group, suitable for copying into Word.
- `results/tables/SCS/scs_results.html`: tables and distribution plots.
- `documentation/SCS_manuscript_text.md`: revised methods text and table note, without pre-empting interpretation of the results.

## Reproduce the analysis

Open `code/SCS_scoring_and_descriptives.Rmd` in RStudio and Knit. The file explains every scoring and summary step. Keep it within the repository's `code` folder; the default project root is its parent folder. The batch parameter defaults to 2025.

Alternatively run `Rscript code/run_SCS_descriptives.R .` from the GitHub data directory. This runner executes the same R Markdown calculation chunks, so there is only one scoring implementation. It writes a standalone HTML summary without needing to knit.

Install `writexl` once to refresh the Excel table from R. When it is absent, TSV and HTML exports still run, but the existing Excel file is not updated. Close Excel before rerunning the export. The supplied Excel table was generated from the verified TSV and contains the same full-precision values, displayed to two decimals.

## Scoring decisions

The two scores are `scs_independent_mean` and `scs_interdependent_mean`. Each is the mean of its 15 original-direction responses (range 1–7). No items are reversed. No total or difference score is calculated. Item membership follows the SCS tab of `codebook_items.xlsx`, whose project numbering differs from the author's questionnaire order.

Singelis's instructions do not specify a missing-item allowance. The analysis explicitly requires all 15 responses in a subscale and does not impute or prorate. This rule prevents an unanswered questionnaire being assigned a zero. The present data contain complete or wholly missing SCS responses, so no partially answered subscale requires a decision.

The earlier project table used sums; these new means follow the researcher's decision to use Singelis's instructions. Older sum scores cannot be compared numerically with these means without rescaling. The derivatives codebook documents both subscale definitions.

## Wording discrepancy for later review

For SCS_20, the Dutch item in the item codebook refers to using a newly met person's first name, corresponding to the author's original wording. The English codebook item refers to talking openly with a newly met person, corresponding to the author's replacement wording. Both belong to the independent subscale. This does not change the scoring membership. The item files and codebook_items have been preserved. Verify the administered questionnaire before harmonising those wordings.

## Verification

The R calculation chunks were executed. Participant scores, descriptive statistics and Cronbach's alpha were independently checked in Python. Workbook values were checked against the exported TSV, and the existing WHOQOL codebook sheet was preserved. R Markdown knitting could not be tested here because rmarkdown and knitr are not installed; use RStudio to knit the fully annotated report. The standalone HTML summary is provided.
