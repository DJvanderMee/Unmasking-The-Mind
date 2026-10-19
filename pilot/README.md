# Unmasking the Mind — Pilot Study

This folder contains the pilot dataset for Unmasking the Mind, a project
investigating individual characteristics and social interaction through
questionnaire, behavioural, physiological, and fNIRS measurements.

The pilot is identified as batch `2025`. It includes participants who
completed the laboratory study and participants who contributed
questionnaire data only.

The questionnaire component has been prepared. Additional measurement
types and their processing workflows will be added as they become
available.

## Dataset structure

Paths below are relative to this pilot folder. Planned locations may not
yet exist.

| Location | Contents | Status |
|---|---|---|
| `participants.tsv` | Participant identifiers, characteristics, participation type, batch, and partner information | Available |
| `participants.json` | Labels and coding for participant variables | Available |
| `phenotype/` | Item-level questionnaire data and matching JSON files | Available |
| `documentation/` | Project documentation, codebooks, and cleaning notes | Available |
| `code/` | Questionnaire scoring and analysis scripts | Available; additional workflows planned |
| `derivatives/Questionnaire scores/` | Participant-level questionnaire scores and matching JSON files | Available |
| `results/tables/` | Questionnaire tables and supporting analytical outputs | Available |
| `results/figures/` | Questionnaire figures | Available |
| `sub-<label>/` | Participant-specific recordings, task data, and associated metadata | Planned |
| `sourcedata/` | Original device and task exports retained before conversion; excludes raw questionnaire exports | Planned |
| `derivatives/` | Additional processed datasets, organised by workflow | Planned expansion |
| `code/fingertapping-review/` | Source code and instructions for the finger-tapping review app | Planned |
| `dataset_description.json` | Dataset-level BIDS metadata | Planned |

The dataset is being organised using BIDS conventions. BIDS compliance
has not yet been established and will be assessed when the required
data and metadata are complete.

## Getting started

- For the study background, methods, and scientific interpretation, read
  `documentation/UnmaskingTheMind_ProjectDocumentation.docx`.
- For participant characteristics and participation type, use
  `participants.tsv` and `participants.json`.
- For questionnaire responses, use the item-level files in `phenotype/`.
- For questionnaire scores, use `derivatives/Questionnaire scores/`.
- To inspect or reproduce scoring and analyses, open the corresponding
  R Markdown script in `code/`.
- For analysis-specific instructions, consult
  `documentation/Analyses_README/`.

## Participants and data linkage

Participant identifiers link the questionnaire files, score files, and
participant information.

Questionnaire and score files use `participant_id`. The identifier column
in the current participant table is named `subject_id`. Match these
columns by their values, not by row order.

Batch and participation type are recorded in `participants.tsv` rather
than repeated in every questionnaire file. Partner and dyad information
are also recorded there, where applicable.

Trait questionnaires cover the broader questionnaire sample.
Interaction-specific and other laboratory measures apply only to
laboratory participants. Questionnaire-only participants should therefore
not be counted as missing laboratory observations.

Data availability varies across instruments and items. Consult the
relevant analysis documentation for sample definitions and missing-data
rules.

## Questionnaire data

Each questionnaire or related set of items is stored as an item-level
TSV file with a matching JSON file in `phenotype/`.

The questionnaire component includes:

| Component | Measures |
|---|---|
| Trait questionnaires | Autism Spectrum Quotient (AQ), Camouflaging Autistic Traits Questionnaire (CAT-Q), WHOQOL-BREF, and Self-Construal Scale (SCS) |
| Interaction-specific measures | Subjective Closeness Index (SCI), Inclusion of Other in the Self (IOS), Social Interaction Evaluation Measure (SIEM), Interaction Affiliation and Rapport (IAR), and state self-representation items |
| State experience and attitudes | Stress items, autism perceptions, and attitudes toward autism |

Item files preserve responses in their documented response coding after
the corrections described in the cleaning notes. They do not contain
analysis-stage reverse scoring, binary AQ scoring, or calculated scale
scores.

Matching JSON files provide item labels and response codes, with units
where relevant. Missing responses are represented as `n/a`.

## Questionnaire scores

Participant-level scores are stored separately in
`derivatives/Questionnaire scores/`.

The R Markdown scripts perform the required scoring recodes, reverse
scoring, and score calculations. Each script explains the applicable
missing-data rules.

Depending on the measure, an output may be a sum score, mean score,
transformed domain score, or a single-item score retaining its original
value. Not every questionnaire has a total score.

Some interaction-specific composites are exploratory. Their definitions
and limitations are described in the score codebook, analysis scripts,
and project documentation.

## Codebooks and cleaning documentation

Two Excel codebooks provide complementary information:

- `documentation/codebook_items.xlsx` contains item wording, response
  coding, and item-level information.
- `documentation/codebook_derivates.xlsx` contains score definitions,
  constituent items, reversals, calculations, and missing-data rules.

The score codebook currently retains the filename
`codebook_derivates.xlsx`.

Data preparation and corrections are documented in:

- `documentation/cleaning_notes.docx`
- `documentation/cleaning_notes.md`

These notes describe source selection, duplicate handling, corrections,
exclusions, and remaining limitations. Supporting record-selection files
are stored in `documentation/Source_Selection/`.

That folder also contains `autism_manual_coding.tsv`, which records
existing researcher-assigned categories for the optional open-ended
autism-perception responses and serves as an analysis input.

Detailed cleaning information is kept in the cleaning notes rather than
repeated in the item JSON files.

## Analysis scripts and reproducibility

Annotated R Markdown scripts are stored in `code/`. They explain the
inputs, scoring procedures, and analyses used to generate the
questionnaire outputs.

Supporting `run_*.R` scripts provide an alternative way to execute the
analysis code. Requirements and execution instructions are described in
the scripts and in `documentation/Analyses_README/`.

Questionnaire analyses begin with the prepared TSV files shared here.
Original questionnaire exports are not included. Any preparation utility
that requires those private exports cannot be run from this folder alone.

Retain the directory structure and use the intended dataset root when
running an analysis. Rerunning scripts may overwrite generated scores,
tables, and figures.

## Tables and figures

Analytical outputs are grouped by questionnaire or analysis:

- `results/tables/` contains Excel and TSV tables, available HTML
  summaries, and supporting outputs such as scoring keys, sample counts,
  reliability estimates, and exploratory model diagnostics.
- `results/figures/` contains distributions, Q–Q plots, association plots,
  and other figures generated by the scripts.

Excel tables support inspection and transfer into the project document.
TSV files provide machine-readable versions of the results.

## Recordings and task data — planned

The following components will be added as their preparation is completed:

- fNIRS recordings and associated metadata.
- VU-AMS physiological measurements.
- Finger-tapping task data.
- Experimental condition and event timings.

Participant-specific data will be organised under `sub-<label>/`.
Original device and task exports retained before conversion will be
stored separately in `sourcedata/`.

File formats and metadata will follow the applicable BIDS conventions.
The intended formats include SNIRF for fNIRS recordings, compressed TSV
with JSON metadata for physiological signals where applicable, and
event files for condition timings.

Processed datasets will be stored under `derivatives/`, organised by
workflow. Each workflow will document its inputs, processing steps,
outputs, and any manual review decisions.

## Finger-tapping review app — planned

The source code for the Shiny app used to review finger-tapping data will
be added under `code/fingertapping-review/`.

Its README will explain how to launch the app locally, the required
packages, expected inputs, review controls, and exported outputs.

Cleaned finger-tapping data and exported review decisions are intended
to be stored under `derivatives/fingertapping/`. Original measurements
will remain separate from cleaned outputs.

A hosted version, if provided, will be linked separately.

## Project documentation

`documentation/UnmaskingTheMind_ProjectDocumentation.docx` contains the
integrated scientific description of the pilot study, including its
rationale, methods, measures, and reported analyses.

The document provides the scientific narrative. The accompanying scripts
show how scores and analytical outputs are calculated.
