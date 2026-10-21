# Unmasking the Mind — Pilot Study

This folder contains the pilot dataset for Unmasking the Mind, a project investigating individual characteristics and social interaction through questionnaire, behavioural, physiological, and fNIRS measurements.

The pilot is identified as batch `2025`. It includes participants who completed the laboratory study and participants who contributed questionnaire data only. The questionnaire component has been prepared. Additional measurement types and processing workflows will be added as they become available.

## Dataset structure

Paths are relative to this pilot folder. Planned locations may not yet exist.

| Location | Contents | Status |
|---|---|---|
| `participants.tsv` and `participants.json` | Participant identifiers, characteristics, batch, participation type, and partner information | Available |
| [phenotype](phenotype/README.md) | Item-level responses and matching JSON files | Available |
| [documentation](documentation/README.md) | Project document, codebooks, cleaning notes, and analysis instructions | Available |
| [code](code/README.md) | Annotated questionnaire scoring and analysis scripts | Available; additional workflows planned |
| [derivatives/Questionnaire scores](derivatives/Questionnaire%20scores/README.md) | Participant-level questionnaire scores and matching JSON | Available |
| [results](results/README.md) | Tables, figures, and supporting analytical outputs | Available |
| `sub-<label>/` | Participant-specific recordings, task data, and metadata | Planned |
| `sourcedata/` | Original device and task exports retained before conversion; excludes raw questionnaire exports | Planned |
| `derivatives/` | Additional processed datasets, organised by workflow | Planned expansion |
| `code/fingertapping-review/` | Finger-tapping review app and instructions | Planned |
| `dataset_description.json` | Dataset-level BIDS metadata | Planned |

The dataset is being organised using BIDS conventions. BIDS compliance has not yet been established and will be assessed when the required data and metadata are complete.

## Getting started

1. Read [the project document](documentation/UnmaskingTheMind_ProjectDocumentation.docx) for the study rationale, methods, and scientific interpretation.
2. Use [participants.tsv](participants.tsv) and [participants.json](participants.json) to define the participants relevant to your analysis.
3. Use [phenotype](phenotype/README.md) for item responses or [Questionnaire scores](derivatives/Questionnaire%20scores/README.md) for scores.
4. Consult the codebooks for definitions and [code/README.md](code/README.md) to reproduce the analyses.

## Participants and linkage

All shared participant-level tables use `subject_id`. Join by identifier values, never by row order. Batch, participation type, and partner information are stored in the participant table rather than repeated in each questionnaire file.

Trait questionnaires cover the broader questionnaire sample. Interaction-specific and other laboratory measures apply only to laboratory participants. Questionnaire-only participants should not be counted as missing laboratory observations.

Data availability varies across instruments and items. Missing responses are represented as `n/a`; an absent questionnaire row is also possible. Use the relevant analysis instructions to establish eligibility and missing-data rules.

## Questionnaire items and scores

The questionnaire component includes AQ, CAT-Q, WHOQOL-BREF, SCS, SCI, IOS, SIEM, affiliation and rapport, state self-representation, stress, and autism-perception items.

Each item TSV has a matching JSON containing labels and response coding. Prepared item files preserve the documented response coding after the corrections described in the cleaning notes. Analysis-stage reversals, binary AQ scoring, and scale calculations are performed in the R Markdown scripts.

Scores are stored separately under `derivatives/Questionnaire scores/`. Depending on the measure, they are sums, means, transformed domain scores, single-item values, or existing manually coded categories. Some interaction-specific composites are exploratory; consult their definitions and limitations before reuse.

## Documentation and reproducibility

- [codebook_items.xlsx](documentation/codebook_items.xlsx): wording, response coding, and item-level information.
- [codebook_derivates.xlsx](documentation/codebook_derivates.xlsx): score definitions, items, reversals, calculations, and missing-data rules. This filename retains its existing spelling.
- [cleaning_notes.docx](documentation/cleaning_notes.docx) and [cleaning_notes.md](documentation/cleaning_notes.md): preparation decisions, corrections, source selection, and limitations, organised in project-document order.
- [Analysis instructions](documentation/Analyses_README/): questionnaire-specific guidance.
- [Source selection](documentation/Source_Selection/README.md): selection audits and supporting manual coding.

Analyses start from the prepared TSVs shared here. Original questionnaire exports are not included. Preparation utilities that require private exports cannot run from this folder alone.

Retain the folder structure and use the pilot root when executing scripts. Rerunning an analysis may overwrite its generated scores, tables, and figures. Required packages and execution examples are listed in [code/README.md](code/README.md).

## Recordings and task data — planned

fNIRS recordings, VU-AMS physiological measurements, finger-tapping data, and experimental event timings will be added as their preparation is completed.

Participant-specific data will be organised under `sub-<label>/`. Original device and task exports retained before conversion will be stored separately in `sourcedata/`. Intended formats include SNIRF for fNIRS, compressed TSV with JSON metadata for physiological signals where applicable, and event files for timings.

Processed datasets will be organised by workflow under `derivatives/`. Each workflow will document its inputs, processing steps, outputs, and manual review decisions.

## Finger-tapping review app — planned

The Shiny app source will be added under `code/fingertapping-review/`, with instructions for installation, local launch, expected inputs, review controls, and exported outputs.

Cleaned finger-tapping data and review decisions are intended for `derivatives/fingertapping/`. Original measurements will remain separate. A hosted app, if provided, will be linked separately.
