# Unmasking-The-Mind

# Study data and reproducible analyses

This repository brings together study data, documentation, and scripts for the pilot study and a planned follow-up study.

## Status

The repository is under development and currently private. The pilot dataset is being prepared first, starting with the questionnaire data and their accompanying variable descriptions.

The structure is designed to follow the Brain Imaging Data Structure (BIDS). BIDS compliance will be checked once the required data files and metadata are in place.

## Repository structure

Each study will have its own dataset directory. The pilot is stored in `pilot/`; a separate directory for the follow-up study will be added later.

The following structure is being built within `pilot/`:

| Location | Contents |
|---|---|
| `phenotype/` | Questionnaire and assessment data, with accompanying JSON descriptions |
| `sub-<label>/` | Participant-specific recordings and task data |
| `docs/` | Supporting documentation, including the questionnaire codebook |
| `code/` | Data preparation and analysis scripts, including R Markdown source files |
| `derivatives/` | Generated analysis outputs and reports |

The organisation of participant-specific recordings will be finalised for the fNIRS, VU-AMS, behavioural, task, and condition-timing data.

## Questionnaire data and codebook

Each questionnaire or concept is represented by a `.tsv` data file and a corresponding `.json` file in `phenotype/`.

The JSON files describe the variables and their coding. Each TSV includes a `participant_id` column linking its records to the dataset’s participant identifiers.

An Excel codebook in `docs/` provides a consolidated overview, with separate tabs for each questionnaire or concept. Its variable definitions will be kept consistent with the JSON files.

## Project report and reproducibility

The project report brings together the research rationale, hypotheses, methods, data descriptions, and analyses. It is stored in docs/.

The analytical outputs included in the report each have their own R Markdown script, covering analyses such as descriptive statistics, factor analyses, and reliability estimates.

These R Markdown scripts and any supporting code are stored in code/. They read the questionnaire TSV files and their accompanying metadata and generate outputs stored in derivatives/.

The project report references the relevant scripts and outputs so that the reported analyses can be reproduced. Instructions for running the analyses and the required software dependencies will be added when the analysis workflow is ready.
