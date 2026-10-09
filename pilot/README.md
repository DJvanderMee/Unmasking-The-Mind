# Unmasking the Mind review package

Prepared 6 October 2026 for researcher review. Nothing has been published remotely.

- participants.tsv and participants.json: 364 participants across the reviewed sources; demographics is authoritative.
- phenotype/: AQ and CAT-Q items and sum scores, each with a JSON dictionary; 351 records in each file. Join by participant_id.
- documentation/: fresh codebook and cleaning notes, starting with demographics. Historical questionnaire notes are retained with their version context.
- code/: descriptive R Markdown and base-R runners, adapted to this folder.
- results/: refreshed tables and figures. The lab-completed subset contains 51 questionnaire records, out of 54 lab completers overall.

AQ items are existing binary scored items. CAT-Q retains all 26 source fields; the first extra field is excluded from scoring. Missing values are n/a. The 13 demographics-only people are retained in participants.tsv but have no questionnaire rows. Available later-cohort age, gender, language and full neurotype checklist responses are included. The separate autism variable preserves the original checkbox coding; no later-cohort neurotype classification is inferred. high_aq uses AQ >=26 independently of neurotype.

Run from a terminal with R installed: Rscript code/run_AQ_descriptives.R . (and the equivalent CATQ runner). To knit a Word report, render the Rmd with project_root set to the absolute path of this directory; rmarkdown is required. The calculations were executed; knitting was not available in this environment.

This uses the BIDS phenotype organization; it is not a validated complete imaging BIDS dataset. Original raw data and prior project files remain unchanged. This package supplies reviewed exports and descriptive scripts; raw-source cleaning pipelines remain in the project.

participation_type separates 54 laboratory_completed participants from 310 questionnaire_only participants. Previously matched or waiting noncompleters are questionnaire_only. cohort preserves original recruitment source; it is not the actual-participation grouping.

All current records have batch = pilot exclusively in participants.tsv. Future batches can be added without changing this field structure.

Phenotype item files contain participant_id plus items only. Score files contain participant_id plus calculated scores only. Cohort, batch, completion and participation type are joined from participants.tsv by the descriptive scripts.
