# SIEM staged analysis

Open code/SIEM_scoring_and_descriptives.Rmd in RStudio. Install psych and writexl for analysis and Excel export; knitting also needs rmarkdown, knitr and Pandoc. The base-R runner executes the same chunks and requires psych. Parallel analyses use 1,000 iterations and can take several minutes.

The Excel workbook contains the item table, provisional composite, factorability, MSA, loadings, fit, parallel analysis, score adequacy, decision review, correlations, recoding key and sample flow. Inspect each stage before interpreting the provisional four-item score. All seven original items remain in phenotype/siem_items.tsv. Cleaning details and correction provenance are in cleaning_notes and siem_source_selection.tsv.

The calculation chunks were executed with psych 2.6.3. Full knitting and visual Word rendering were not tested. The R environment reported that psych was built under R 4.4.3 while execution used R 4.4.2; model execution completed. Independent ML verification is recorded in the task checks.
