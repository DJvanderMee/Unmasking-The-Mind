# AQ analysis

Pilot batch 2025 is analysed as two mutually exclusive participation groups: questionnaire only and laboratory completed. Group membership comes from participants.tsv. Original laboratory recruits who did not complete a laboratory session are included in questionnaire only.

## Files to open

- `results/tables/AQ/aq_table4.xlsx`: Table 4, with a separate sheet for each group and a Scoring key sheet listing all 50 items, reverse flags and the final 0/1 points for every original response code. The reversal (5 minus the response) is shown explicitly before the binary recode.
- `results/tables/AQ/aq_results.html`: tables, scoring definitions and distribution figures.
- `documentation/AQ_manuscript_text.md`: revised manuscript section and table note, with interpretation left for review.
- `code/AQ_scoring_and_descriptives.Rmd`: the existing script, updated in place. The historical date in its filename is retained to preserve the established entry point.

## Scoring

The script starts from original-direction 1–4 responses in phenotype/aq_items.tsv. Source corrections and participant selection have already been completed and are not repeated. The AQ scoring key, including its item-1 erratum, agrees with the AQ sheet of codebook_items.xlsx.

In memory, the script aligns the 24 agreement-keyed items with 5 minus the response, converts aligned 1/2 responses to 0 and 3/4 responses to 1, and sums the binary responses. The total requires all 50 items. Each subscale requires its ten items. Incomplete scores stay missing without imputation or prorating. Raw, covariance-based Cronbach’s alpha uses complete binary-scored items, with no automatic key reversal.

The six derivative variable names are retained: aq_sum, aq_social, aq_att_switch, aq_detail, aq_communication and aq_imagination. Scores are saved under derivatives/Questionnaire scores/aq_scores.tsv, with a compact matching JSON. The derivative codebook contains an AQ sheet in addition to the preserved WHOQOL and SCS sheets.

## Reproduce

Open the R Markdown in RStudio and Knit. Knitting requires rmarkdown, knitr and Pandoc. Or, from the GitHub data root, run `Rscript code/run_AQ_descriptives.R .`. The base-R runner executes the same calculation chunks and writes a standalone HTML summary.

Install writexl once with `install.packages("writexl")` to refresh the Excel table when rerunning R. If unavailable or if Excel locks the file, the script reports that Excel was not updated; use the freshly generated TSV/HTML instead. The supplied workbook was generated from the verified TSV with full numeric precision and display formatting.

## Changes from the older report

The script no longer reads precomputed scores as analysis inputs or expects obsolete cohort/study_complete columns. The total and subscales are now calculated directly from the item-level input, using participant metadata to identify the two current groups. Old combined-sample and recruitment-cohort tables have been replaced with these groups. The established descriptive-statistics, internal-consistency and item-missingness TSV filenames and histogram filename are refreshed alongside Table 4.

Skewness and excess kurtosis use the bias-adjusted type-2 convention, matching the WHOQOL and SCS analyses. The previous AQ report used type 3. Previous numerical results and normality claims should therefore not be copied into the new text without checking the current output. Detailed recruitment and repeated-response history stays in the cleaning notes; historical scored-item descriptions and paths in those notes refer to earlier processing stages.

## Verification

The R calculation chunks ran successfully. Each participant’s six scores was independently checked against direct scoring of the original responses, and matches the existing derivative values. All descriptive statistics and alpha estimates were independently verified. Excel values match the TSV, and the WHOQOL and SCS codebook sheets were preserved. Participant metadata, item TSV/JSON and codebook_items were unchanged. Knitting was not tested here because rmarkdown and knitr are unavailable. The standalone HTML is provided.
