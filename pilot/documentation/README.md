# Pilot documentation

This folder explains the study, the shared questionnaire variables, their preparation, and the analyses. Use the guide below to find the appropriate source without duplicating definitions across documents.

| Question | Where to look |
|---|---|
| What was the study, and how are its findings interpreted? | [UnmaskingTheMind_ProjectDocumentation.docx](UnmaskingTheMind_ProjectDocumentation.docx) |
| What does an item ask, and how are responses coded? | [codebook_items.xlsx](codebook_items.xlsx) and the corresponding JSON in [phenotype](../phenotype/README.md) |
| How is a score defined and calculated? | [codebook_derivates.xlsx](codebook_derivates.xlsx) and the corresponding [analysis script](../code/README.md) |
| What corrections or selection decisions were made? | [cleaning_notes.docx](cleaning_notes.docx) or [cleaning_notes.md](cleaning_notes.md) |
| How do I run or understand a particular analysis? | [Analyses_README](Analyses_README/) and [code/README.md](../code/README.md) |
| Which source records were selected? | [Source_Selection/README.md](Source_Selection/README.md) |
| Where are tables and figures? | [results/README.md](../results/README.md) |

## Codebooks

The item codebook contains English and Dutch wording, coding, and item-level information. The score codebook contains score definitions, constituent items, reversals, calculation rules, and missing-data rules. Its filename currently retains the spelling `codebook_derivates.xlsx`.

JSON files accompanying the data provide compact labels and codes. References and detailed definitions belong in the codebooks; cleaning history belongs in the cleaning notes.

## Project text and analysis instructions

The integrated project document provides the scientific narrative. Standalone manuscript-section files, where present, are editing aids rather than a second authoritative project document.

Analysis-specific notes complement the annotated R Markdown scripts. Use the [code index](../code/README.md) to locate the current scripts.

## Preparation records

The cleaning notes describe the preparation of the shared data. [Source-selection records](Source_Selection/README.md) support that account without including full raw questionnaire exports. Original exports are not distributed here.

`item_file_checks_2025.md` records an item-file check at a particular preparation stage; it is not a replacement for the codebooks or an ongoing validation of every later change.

## Additional documentation â€” planned

Documentation for fNIRS, physiological measurements, task events, and finger-tapping processing will be added with those data and workflows. Workflow-specific instructions will be linked from their own folders.
