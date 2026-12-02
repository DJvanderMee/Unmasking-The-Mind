# Pilot documentation

| Information needed | Location |
|---|---|
| Study rationale and methods | [Project document](UnmaskingTheMind_ProjectDocumentation.docx) |
| Questionnaire wording and response codes | [Item codebook](Codebooks/codebook_items.xlsx) |
| Questionnaire score definitions | [Score codebook](Codebooks/codebook_derivates.xlsx) |
| Behavioural columns | [Behavioural codebook](Codebooks/codebook_behavioral.xlsx) |
| fNIRS fields, VU-AMS inventory and absolute trigger definitions | [Physiology codebook](Codebooks/codebook_phys.xlsx) |
| Corrections, exclusions and restart selections | [Word cleaning notes](Notes/cleaning_notes.docx) or [Markdown cleaning notes](Notes/cleaning_notes.md) |
| fNIRS sharing scope | [fNIRS notes](Notes/notes_nirs.md) |
| Participant data availability | [Availability workbook](../data_availability.xlsx) |
| Running analyses | [Analysis notes](Analyses_README/) and [code index](../code/README.md) |
| Source selections and existing manual coding | [Source-selection guide](Source_Selection/README.md) |
| App and device instructions | [Manuals](Manuals/README.md) |
| Task implementation materials | [Paradigms](Paradigms/README.md) |

The [Codebooks guide](Codebooks/README.md) distinguishes item, score, recording and trigger definitions. JSON sidecars provide compact labels/codes; references and detailed definitions belong in codebooks. Cleaning decisions belong in the cleaning notes, not in trigger data tables.

The VU-AMS sheet in the physiology codebook contains an inventory with fields for manual assessment; blanks do not mean that a feature was assessed and found absent. File availability is checked independently in the root availability workbook.

Individual trigger Excel files are data and reside at `dyad-<IDs>/sub-<ID>/events/`, not in this documentation folder. Paper-specific analyses and additional acquisition metadata can be added later.

Standalone reports and historical checks such as `item_file_checks_2025.md` describe their own preparation stage; they are not a substitute for the current codebooks or a fresh data-quality assessment. Local `_backups` and editor history, where present, are not additional dataset versions to analyse.

## Data coverage report

The [standalone coverage report](../data_coverage_report.md) provides complete, partial and missing-data counts for questionnaires, recordings, task timings and overlapping measurements. An [HTML reading copy](../data_coverage_report.html) and [participant-level workbook](../data_availability.xlsx) accompany it.

## VU-AMS condition labels

Use the [label guide](../derivatives/vuams/labels/README.md), [configuration](../code/vuams/label_codes.cfg) and [export instructions](../code/vuams/README.md). Condition codes in these files differ from the NIRS marker codes in the physiology workbook.

## VU-AMS release scope

The [VU-AMS guide](../derivatives/vuams/README.md) documents the full-condition and 30-second task labels accompanying the raw recordings.
