# CAT-Q analysis

The analysis covers pilot batch 2025, with questionnaire-only and laboratory-completed participants reported separately. Group membership is read from participants.tsv. Original laboratory recruits who did not complete the laboratory session belong to questionnaire only.

## Open the outputs

- `results/tables/CATQ/catq_table5.xlsx`: Table 5 in separate group sheets and a Scoring key sheet for all 25 items. The key shows every reversal and the scored value for each original response from 1 through 7.
- `results/tables/CATQ/catq_results.html`: tables, definitions and distribution plots.
- `documentation/CATQ_manuscript_text.md`: revised manuscript section and table note, leaving statistical interpretation for review.
- `code/CATQ_scoring_and_descriptives.Rmd`: existing script updated in place, retaining its established filename.

## Scoring and missing data

The original item responses are read from phenotype/catq_items.tsv. These columns already represent standard items 1–25; no export-index shift is applied again. Items 3, 12, 19, 22 and 24 are reversed as 8 minus the response in a working copy. Other items are unchanged. The total is a 25-item sum (25–175), Compensation a nine-item sum (9–63), and Masking and Assimilation eight-item sums (8–56).

Every constituent item is required for a valid score. No missing response is replaced with zero, imputed or prorated. Complete subscales remain available in partially answered questionnaires. The four derivative variables retain their existing names: catq_total, catq_compensation, catq_masking and catq_assimilation. Their TSV and minimal JSON are stored under derivatives/Questionnaire scores.

Cronbach’s alpha uses complete, direction-aligned item responses separately for each score and group. No scale sum is included as an extra item and no automatic key changes are made during reliability estimation.

## Run the analysis

Open the R Markdown in RStudio and Knit. Knitting needs rmarkdown, knitr and Pandoc. Alternatively, run `Rscript code/run_CATQ_descriptives.R .` from the GitHub data directory. The runner executes the same calculation chunks and creates a standalone HTML summary.

Excel export requires writexl (`install.packages("writexl")`, once). Close the Excel workbook before rerunning. If the package is absent or the workbook cannot be written, the script reports that Excel was not refreshed; use the current TSV or HTML. The supplied Excel workbook was generated from the verified TSV with full numeric precision and display formatting.

## Changes from historical reports

The old combined-sample and recruitment-cohort summaries are replaced by the two current participation groups. The script uses the same type-2 adjusted skewness and excess kurtosis as WHOQOL, SCS and AQ, replacing the historical type-3 convention. It reads original items and calculates scores itself, without requiring precomputed scores as inputs or obsolete participant columns.

Established descriptive, reliability, missingness and sample-count tables are refreshed alongside Table 5. The existing distribution figure and Compensation inspection PDF are also refreshed for the current groups. Detailed participant-selection and source-variable history stays in the cleaning notes. Historical counts and storage paths in the earlier manuscript should not be carried forward as current descriptions.

## Verification

R calculation chunks ran successfully. All four participant scores reproduce the existing corrected derivative values and were independently verified using a response lookup table. All eight summary rows and their alpha estimates were independently checked, including partial-response handling. Excel values and its 25-item scoring key were verified. Earlier derivatives-codebook sheets were preserved. Participant metadata, item files and codebook_items were unchanged. Full knitting was not tested because rmarkdown and knitr are unavailable here; the standalone HTML summary is provided.
