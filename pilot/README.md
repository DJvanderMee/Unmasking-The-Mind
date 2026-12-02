# Unmasking the Mind pilot dataset

This folder contains the pilot dataset (batch `2025`), combining questionnaire responses with laboratory behavioural, fNIRS and VU-AMS recordings. Availability differs by participant and task.

Start with [data_availability.xlsx](data_availability.xlsx): one overview row per participant identifier, with separate sheets for questionnaire-item and score coverage. It distinguishes absent files, missing responses and SNIRF containers without signal data. The snapshot includes the 349 identifiers in `participants.tsv`. Researcher-confirmed participation and naming corrections are documented in the cleaning notes.

For status definitions, questionnaire coverage examples and dyad-counting rules, read the [availability overview README](data_availability_README.md).

For aggregate complete, partial and missing-data counts, read the [data coverage report](data_coverage_report.md), also available as an [HTML reading copy](data_coverage_report.html). It reports participant, dyad and cross-measure coverage as of 18 November 2026.

## Current structure

| Location | Contents |
|---|---|
| [participants.tsv](participants.tsv) and [participants.json](participants.json) | Participant characteristics, batch, participation type and partner information |
| [phenotype](phenotype/README.md) | Prepared questionnaire items with compact JSON labels/coding |
| `dyad-<IDs>/beh/` | Raw dyad finger-tapping logs as TSV/JSON |
| `dyad-<IDs>/sub-<ID>/nirs/` | Selected conversation and fingertapping SNIRF files |
| `dyad-<IDs>/sub-<ID>/vuams/` | Available full-session raw `.7fs` recordings |
| `dyad-<IDs>/sub-<ID>/events/` | One `sub-<ID>_triggers.xlsx` per existing subject folder; absolute task intervals |
| [derivatives](derivatives/README.md) | Questionnaire scores, reviewed finger-tapping outputs and VU-AMS derivatives |
| [code](code/README.md) | Questionnaire analyses, reviewed-tapping conversion utility and review app |
| [results](results/README.md) | Generated questionnaire tables, figures and supporting outputs |
| [documentation](documentation/README.md) | Project document, codebooks, notes, manuals and paradigm scripts |
| [output](output/README.md) | Presentation-specific material; separate from the questionnaire `results/` folder |

For example, a participant's trigger table is at `dyad-utm003utm249/sub-utm003/events/sub-utm003_triggers.xlsx`. Dyad-level behaviour describes the pair; individual recordings and trigger tables belong inside the participant folder. Do not infer keyboard-seat assignment from the order of IDs in a dyad name.

## Linkage and availability

Join participant-level tables by `subject_id`, never by row order. Batch and participation type are held in `participants.tsv`. Questionnaire-only participants are not expected to have laboratory measures. The availability workbook reports observed data separately from these metadata and flags disagreements without correcting them.

`n/a` indicates missing questionnaire values; a row can also be absent. The availability workbook counts nonmissing fields and identifies rows containing no responses. Counts include optional text and do not replace questionnaire-specific scoring or missing-data rules.

The researcher-confirmed participation, partner-link and utm492-to-utm494 naming errors have been corrected. The nonexistent utm004 entry has been removed and utm336 is questionnaire-only; their absent recording folders are not treated as missing laboratory data. Missing recordings for actual laboratory participants are not imputed.

## Recordings and task times

The shared fNIRS set has 52 conversation filenames and 46 fingertapping filenames. Forty-nine conversation files and all 46 fingertapping files contain signal data. Conversation files for utm006, utm009 and utm144 contain no signal block and are recorded as missing. Presence of signals is not a signal-quality assessment.

There are 47 available full-session VU-AMS `.7fs` files. These are raw recordings; no physiological preprocessing or feature extraction is supplied by this preparation step. A file's presence does not establish the quality of its contents.

Only selected raw optical fNIRS data are shared here. fNIRS processing and scientific analyses will be documented at paper level. The [VU-AMS guide](derivatives/vuams/README.md) describes the task labels accompanying the raw recordings. The existing questionnaire scores and reviewed behavioural outputs have their own scope under `derivatives/`.

Trigger workbooks contain absolute start and end times, duration in seconds, original trigger code, name and task. Conversation endpoints use documented protocol durations. Tapping rounds last 24 seconds, with three intervening 3-second breaks. Break rows have code `n/a` because they are calculated intervals without a separate recorded trigger. See the [physiology codebook](documentation/Codebooks/codebook_phys.xlsx) for field definitions and the [cleaning notes](documentation/Notes/cleaning_notes.md) for timing selections and corrections. Header-only trigger workbooks represent unavailable timing, not a complete recording.

## Questionnaires and reproducibility

Prepared item files preserve documented response coding after cleaning corrections. Reverse scoring, binary AQ scoring and score calculations occur in the annotated [analysis scripts](code/README.md), with outputs in [Questionnaire scores](derivatives/Questionnaire%20scores/README.md). Some interaction-specific composites are exploratory.

Use [codebook_items.xlsx](documentation/Codebooks/codebook_items.xlsx) for items and [codebook_derivates.xlsx](documentation/Codebooks/codebook_derivates.xlsx) for scores; the latter filename retains its existing spelling. The [project document](documentation/UnmaskingTheMind_ProjectDocumentation.docx) provides the scientific narrative. Original questionnaire exports are not included. Preparation utilities requiring private exports cannot run from this folder alone.

## Planned additions

- `dataset_description.json` and any further metadata needed for a formal BIDS release.
- Additional measurement types, where collected and prepared for sharing.
- Paper-specific signal-processing and analysis workflows, with their own inputs, outputs and documentation.
- A `sourcedata/` area if additional original exports are later selected for sharing; this directory is currently absent.

The current dyad hierarchy, `subject_id` tables, `.7fs` files and Excel trigger tables are project conventions. This folder is not presented as a validated BIDS dataset. Preserve the existing paths when running scripts; generated outputs may be overwritten on rerun.

## VU-AMS labels

Ready-to-import [VU-DAMS labels](derivatives/vuams/labels/README.md) are stored together in `derivatives/vuams/labels/`, with one file per participant and no participant subfolders. Use [code/vuams/label_codes.cfg](code/vuams/label_codes.cfg) for the condition definitions. These are task-label exports, not preprocessed physiological signals.
