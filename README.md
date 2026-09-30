# Unmasking-The-Mind

This project combines questionnaire data with behavioural, physiological, and fNIRS measurements to investigate individual characteristics and social interaction. It includes a pilot study and a follow-up study.

This repository brings together study data, supporting documentation, processing tools, and analysis code. Each study has its own dataset directory, organised using Brain Imaging Data Structure (BIDS) conventions.

The repository is currently private and under development. The sections below describe its agreed organisation and documentation practices. Progress and outstanding tasks are tracked separately.

## Repository structure

The pilot dataset is stored in `pilot/`. A separate dataset directory will hold the follow-up study.

| Location within `pilot/` | Contents |
|---|---|
| `phenotype/` | Questionnaire and assessment data, with accompanying JSON descriptions |
| `sub-<label>/` | Participant-specific recordings, task data, and associated condition timings |
| `docs/` | Project description, questionnaire codebook, and a Word document describing questionnaire corrections |
| `code/` | R Markdown analysis files, supporting scripts, and the finger-tapping review Shiny app |
| `derivatives/` | Processed data, exported cleaning decisions, analytical outputs, and generated reports |
| `sourcedata/` | Original recording and task exports retained before conversion to BIDS; excludes the original questionnaire export |
| `dataset_description.json` | Dataset-level BIDS metadata |
| `participants.tsv` | Participant identifiers and participant characteristics |
| `participants.json` | Descriptions of participant-table variables, where applicable |

Participant identifiers are used consistently across questionnaire tables, participant records, recordings, and processed outputs. BIDS compliance will be checked when the required data and metadata are complete.

## Questionnaire data and codebook

Each questionnaire or concept is represented by a separate `.tsv` data file and a corresponding `.json` file in `phenotype/`.

The TSV files contain the shared questionnaire data. The JSON files describe the variables, response codes, units where relevant, and derived scores where included. Each questionnaire table contains a `participant_id` column linking its records to the participant table.

An Excel codebook in `docs/` provides a consolidated, human-readable overview. It contains an overview tab and separate tabs for each questionnaire or concept, including item descriptions, coding, reverse scoring, and scale calculations. Variable definitions are kept consistent between the codebook and JSON files.

## Questionnaire corrections

The shared questionnaire TSV files incorporate corrections to errors in the Qualtrics questionnaire setup and export mapping. The original questionnaire export and the scripts used to make these corrections are not included in this repository.

A Word document in `docs/` describes the changes made, including the affected variables, the original issues, the corrections applied, and the rationale for those corrections. It also records any exclusions, unrecoverable information, or remaining limitations. The project description provides a concise summary.

Questionnaire analyses are reproducible from the shared TSV files onward. The documentation explains how those files were prepared, but the repository does not support rerunning the corrections on the original export.

## Recordings, task data, and processed outputs

For fNIRS, VU-AMS, finger tapping, and condition-timing data, original measurements are preserved separately from processed outputs.

Original device and task exports retained before conversion to BIDS are stored in `sourcedata/`. Unprocessed measurements converted to BIDS formats are stored in the participant directories. Processed data and analytical outputs are stored in `derivatives/`, organised by processing workflow.

File formats follow the requirements of each measurement type. Raw BIDS fNIRS recordings use SNIRF. Continuous physiological signals use compressed TSV files with accompanying JSON metadata. Condition timings are represented as events associated with the relevant recordings.

Processing scripts and, where applicable, exported manual review decisions document how the original measurements become the processed datasets.

## Project description

The project description is stored in `docs/` as one integrated document. It covers the research rationale, hypotheses, methods, data descriptions, and reported analyses.

The document is maintained separately from the R Markdown scripts that generate its analytical outputs. It provides the scientific narrative and refers to the relevant scripts and outputs.

## Analysis scripts and reproducibility

All analyses performed on a given input text file are collected in one R Markdown file. Each R Markdown file includes the instructions needed to run the analyses, including input files, required packages, and relevant software versions.

R Markdown files and supporting analysis scripts are stored in `code/`. They generate the descriptive statistics, factor analyses, reliability estimates, and other analytical outputs used in the project description.

Generated reports, tables, figures, and processed datasets are stored in `derivatives/`. The relationship between each analysis script, its inputs, and its outputs is documented so that the reported analyses can be reproduced.

For questionnaire data, these analyses begin with the shared, corrected TSV files.

## Finger-tapping review app

The source code for the Shiny app used to review and clean finger-tapping data is stored in `code/fingertapping-review/`.

App-specific documentation explains how to launch it locally, the required packages, expected input files, review controls, and exported outputs.

Original finger-tapping measurements are preserved separately from cleaned data. Cleaned datasets and exported review decisions are stored in `derivatives/fingertapping/`, allowing manual cleaning choices to be traced.

The repository shares the app’s source code for local use. A hosted, browser-accessible version would be provided separately.
