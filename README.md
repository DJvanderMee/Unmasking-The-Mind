
# Unmasking the Mind

This project combines questionnaire, behavioural, physiological and fNIRS data to investigate individual characteristics and social interaction. It includes a pilot study and a planned follow-up study.

The repository contains study data, documentation, processing tools and analysis code. Its organisation draws on BIDS conventions, with project-specific extensions for dyads, absolute event timings and native VU-AMS files. Full BIDS compliance is not claimed.

Due to GitHub file size limitations, the original VU-AMS recordings are hosted separately on [Zenodo](https://doi.org/10.5281/zenodo.24747296). All associated documentation, event timings, label files and processing configurations remain available in this GitHub repository.

## Repository structure

The pilot dataset, identified as batch 2025, is stored in `pilot/`. A separate dataset directory will be added for the follow-up study.

| Location within `pilot/` | Contents |
| --- | --- |
| `participants.tsv` and `participants.json` | Participant characteristics, participation type and dyad membership |
| `phenotype/` | Questionnaire item responses and matching JSON labels and response codes |
| `dyad-*/beh/` | Original finger-tapping behavioural data in TSV/JSON format |
| `dyad-*/sub-*/nirs/` | Unprocessed conversation and finger-tapping fNIRS recordings in SNIRF format |
| `dyad-*/sub-*/events/` | Individual Excel files containing absolute task start times, end times and durations |
| `documentation/` | Project description, codebooks, cleaning notes, manuals and task materials |
| `code/` | Questionnaire analyses, supporting scripts, label configurations and the finger-tapping review app |
| `derivatives/Questionnaire scores/` | Calculated questionnaire scores, separate from item responses |
| `derivatives/fingertapping/` | Reviewed behavioural data and review checkpoints |
| `derivatives/vuams/labels/` | Full-condition and 30-second VU-DAMS label files |
| `results/` | Questionnaire tables, figures and analytical outputs |
| `data_availability.xlsx` | Participant-level data availability overview |
| `data_coverage_report.md` | Aggregate completeness and missing-data report |

### Externally hosted data

| Data | Location | Contents |
| --- | --- | --- |
| VU-AMS recordings | [Zenodo](https://doi.org/10.5281/zenodo.24747296) | Original full-session VU-AMS recordings in native `.7fs` format |

The Zenodo dataset forms an integral part of the pilot dataset and should be used in conjunction with the documentation and supporting files available on GitHub.

Further datasets, processing workflows and paper-specific analyses will be added as they become available. Folder-specific READMEs provide detailed instructions.

## Participant identifiers and data coverage

Participant-level tables use `subject_id` to link records. Join files by this identifier, not by row order. Batch, participation type and partner information are held in `participants.tsv`.

The same participant identifiers are used in the externally hosted VU-AMS recordings, allowing these recordings to be linked to the corresponding participant information, dyad membership, event workbooks and label files on GitHub.

The pilot register contains 349 participants: 54 laboratory participants forming 27 dyads and 295 questionnaire-only participants. Laboratory measures are not expected for questionnaire-only participants.

Consult the following resources before selecting an analysis sample:

- [Data availability guide](https://github.com/DJvanderMee/Unmasking-The-Mind/blob/main/pilot/data_availability_README.md)
- [Participant-level data availability overview](https://github.com/DJvanderMee/Unmasking-The-Mind/blob/main/pilot/data_availability.xlsx)
- [Data Coverage Report](https://github.com/DJvanderMee/Unmasking-The-Mind/blob/main/pilot/data_coverage_report.md)

Each inventory describes its stated snapshot. File availability and response completeness do not establish signal quality or final analysable sample sizes. VU-AMS availability refers to the recordings hosted on Zenodo rather than files stored directly on GitHub.

## Questionnaire items and scores

Each questionnaire or concept has a separate item-level TSV and matching JSON file in `phenotype/`.

Item files preserve response coding after documented corrections to questionnaire setup or export errors. They do not contain scoring reversals or calculated scale scores. JSON files provide concise item labels and response codes; detailed explanations and references are held in the codebooks.

The Excel codebooks in `documentation/Codebooks/` distinguish:

| Codebook component | Contents |
| --- | --- |
| Item definitions | Wording, response coding and questionnaire references |
| Derived variables | Score definitions, subscales, reverse scoring and calculation rules |
| Behavioural data | Finger-tapping variables |
| Physiological data | Recording metadata and trigger definitions in `codebook_phys.xlsx` |

Questionnaire scoring is performed in the annotated scripts under `code/`. Calculated scores are saved separately in `derivatives/Questionnaire scores/`.

## Cleaning documentation and reproducibility

The shared questionnaire files incorporate documented corrections, participant-ID mappings, duplicate-response selections and exclusions.

These decisions are recorded in `documentation/Notes/cleaning_notes.docx` and its Markdown counterpart. Raw questionnaire exports are not included in the shared repository.

Questionnaire analyses are reproducible from the prepared item files onward. Reconstructing earlier preparation steps may require private source files that are not distributed here.

## Physiological recordings and task timings

The shared physiological recordings comprise unprocessed SNIRF files for fNIRS and native `.7fs` files for VU-AMS.

| Recording type | File format | Storage location |
| --- | --- | --- |
| Conversation fNIRS | `.snirf` | GitHub: `pilot/dyad-*/sub-*/nirs/` |
| Finger-tapping fNIRS | `.snirf` | GitHub: `pilot/dyad-*/sub-*/nirs/` |
| Full-session VU-AMS | `.7fs` | [Zenodo](https://doi.org/10.5281/zenodo.24747296) |

The presence of these recordings does not establish signal quality or suitability for analysis.

### Event timings

Individual event workbooks are stored on GitHub in `pilot/dyad-*/sub-*/events/`. They contain absolute start and end times, durations, task names and trigger information.

These workbooks provide the timing information required for interpreting both the fNIRS recordings hosted on GitHub and the VU-AMS recordings hosted on Zenodo.

Timing sources, corrections and intervals recovered from confirmed dyad partners are documented in the cleaning notes.

### VU-DAMS label files

VU-DAMS label files are stored together in `pilot/derivatives/vuams/labels/`, with two versions per participant where timings are available:

| Label file type | Filename suffix | Description |
| --- | --- | --- |
| Full-condition labels | `_icg.lbl` | Labels covering complete task conditions |
| 30-second epoch labels | `_epoch30s_icg.lbl` | Labels dividing task conditions into intervals of at most 30 seconds |

Shorter intervals retain their actual duration, including the 24-second finger-tapping rounds. Technical code `999` is retained as an import lead-in and is not an analysis condition.

Use the corresponding configuration files in `pilot/code/vuams/`.

These `.lbl` files and Excel event workbooks are project-specific timing formats, not standard BIDS `events.tsv` files.

### Working with the VU-AMS recordings

To work with the VU-AMS data, the following resources should be used together:

| Resource | Location |
| --- | --- |
| Original physiological recordings | [Zenodo](https://doi.org/10.5281/zenodo.24747296) |
| Participant information and dyad membership | `pilot/participants.tsv` |
| Physiological codebook | `pilot/documentation/Codebooks/codebook_phys.xlsx` |
| Individual event workbooks | `pilot/dyad-*/sub-*/events/` |
| VU-DAMS label files | `pilot/derivatives/vuams/labels/` |
| VU-DAMS configuration files | `pilot/code/vuams/` |
| Cleaning and timing documentation | `pilot/documentation/Notes/` |

The external storage of the original VU-AMS recordings does not change their relationship to the other data modalities within the project.

## Project description and analyses

The integrated project description is stored in `documentation/UnmaskingTheMind_ProjectDocumentation.docx`. It presents the research rationale, methods, data descriptions and analyses.

Annotated R Markdown files in `code/` explain questionnaire scoring and descriptive analyses. Depending on the measure, outputs include:

- Descriptive statistics
- Reliability estimates
- Exploratory factor analyses
- Distribution plots

Questionnaire tables and figures are stored in `results/`; calculated participant-level scores are stored in `derivatives/Questionnaire scores/`.

The [code README](https://github.com/DJvanderMee/Unmasking-The-Mind/blob/main/pilot/code/README.md) describes inputs, dependencies and execution instructions.

## Finger-tapping review app

The Shiny app for reviewing finger-tapping data is available in `code/fingertapping-review/`.

Its README and manual explain local installation, inputs, review controls and output files. Original measurements remain separate from reviewed data and checkpoints in `derivatives/fingertapping/`.

The repository provides the app's source code for local use. A hosted version may be added separately.

## Planned additions

The repository will be extended with:

- The follow-up study dataset and supporting documentation.
- Additional acquisition and processing metadata.
- Paper-specific physiological and fNIRS workflows.
- Further analysis scripts and associated outputs.

## Access, reuse and attribution

Access, reuse and attribution are governed by the repository's licence and accompanying documentation.

The VU-AMS recordings hosted on Zenodo are subject to the licence and attribution requirements specified in the corresponding Zenodo record.

When using the VU-AMS recordings, please reference both the main GitHub repository and the corresponding Zenodo dataset.
