# IOS analysis

Run code/IOS_scoring_and_descriptives.Rmd in RStudio, or Rscript code/run_IOS_descriptives.R . from the GitHub folder. The analysis reads participants.tsv, phenotype/ios_items.tsv and phenotype/sci_items.tsv. Excel regeneration requires writexl. Calculations were run with base R; full knitting was not tested. The supplied Excel is a verified numeric snapshot of the R TSV tables.

IOS uses the same reviewed SVS1 source records as SCI. Missing data due to human error remain missing. Questionnaire-only participants are outside scope. The raw source and intermediate files are unchanged. The single IOS response requires no scoring recode; ios_score is an identity copy.

Word cleaning-note text was checked, but visual Word rendering could not be performed because LibreOffice is unavailable.
