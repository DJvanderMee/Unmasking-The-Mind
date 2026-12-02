
# Unmasking the Mind pilot dataset

This folder contains the pilot dataset (batch `2025`), combining questionnaire responses with laboratory behavioural, fNIRS and VU-AMS recordings. Availability differs by participant and task.

Due to GitHub file size limitations, the original VU-AMS recordings are hosted separately on [Zenodo](https://doi.org/10.5281/zenodo.24747296). All associated event workbooks, label files, configuration files and documentation remain available in this repository. Together, the GitHub and Zenodo repositories constitute the shared pilot dataset.

Start with [data_availability.xlsx](data_availability.xlsx): one overview row per participant identifier, with separate sheets for questionnaire-item and score coverage. It distinguishes absent files, missing responses and SNIRF containers without signal data. The snapshot includes the 349 identifiers in `participants.tsv`. Researcher-confirmed participation and naming corrections are documented in the cleaning notes.

For status definitions, questionnaire coverage examples and dyad-counting rules, read the [availability overview README](data_availability_README.md).

For aggregate complete, partial and missing-data counts, read the [data coverage report](data_coverage_report.md), also available as an [HTML reading copy](data_coverage_report.html). It reports participant, dyad and cross-measure coverage as of 18 November 2026.

## Current structure

| Location | Contents |
| --- | --- |
| [participants.tsv](participants.tsv) and [participants.json](participants.json) | Participant characteristics, batch, participation type and partner information |
| [phenotype](phenotype/README.md) | Prepared questionnaire items with compact JSON labels and response coding |
| `dyad-<IDs>/beh/` | Raw dyad finger-tapping logs as TSV/JSON |
| `dyad-<IDs>/sub-<ID>/nirs/` | Selected conversation and finger-tapping SNIRF files |
| `dyad-<IDs>/sub-<ID>/events/` | One `sub-<ID>_triggers.xlsx` per existing subject folder, containing absolute task intervals |
| [derivatives](derivatives/README.md) | Questionnaire scores, reviewed finger-tapping outputs and VU-AMS derivatives |
| [code](code/README.md) | Questionnaire analyses, reviewed-tapping conversion utility, VU-DAMS configurations and review app |
| [results](results/README.md) | Generated questionnaire tables, figures and supporting outputs |
| [documentation](documentation/README.md) | Project document, codebooks, notes, manuals and paradigm scripts |
| [output](output/README.md) | Presentation-specific material, separate from the questionnaire `results/` folder |

### Externally hosted data

| Data | Location | Contents |
| --- | --- | --- |
| VU-AMS recordings | [Zenodo](https://doi.org/10.5281/zenodo.24747296) | Available full-session raw `.7fs` recordings |

The externally hosted VU-AMS recordings use the same participant identifiers as the GitHub dataset and can therefore be linked to the corresponding participant metadata, dyad membership, event workbooks and VU-DAMS label files.

For example, a participant's trigger table is at `dyad-utm003utm249/sub-utm003/events/sub-utm003_triggers.xlsx`.

Dyad-level behaviour describes the pair; individual recordings and trigger tables are associated with the individual participant. Do not infer keyboard-seat assignment from the order of IDs in a dyad name.

## Linkage and availability

Join participant-level tables by `subject_id`, never by row order. Batch and participation type are held in `participants.tsv`.

Questionnaire-only participants are not expected to have laboratory measures. The availability workbook reports observed data separately from these metadata and flags disagreements without correcting them.

VU-AMS availability refers to the original recordings included in the externally hosted Zenodo dataset. The relocation of these recordings does not change their availability within the shared pilot dataset.

`n/a` indicates missing questionnaire values; a row can also be absent. The availability workbook counts nonmissing fields and identifies rows containing no responses. Counts include optional text and do not replace questionnaire-specific scoring or missing-data rules.

The researcher-confirmed participation, partner-link and utm492-to-utm494 naming errors have been corrected. The nonexistent utm004 entry has been removed and utm336 is questionnaire-only; their absent recording folders are not treated as missing laboratory data. Missing recordings for actual laboratory participants are not imputed.

## Recordings and task times

### Recording availability

| Recording type | Available files | Files containing signal data | Storage location |
| --- | ---: | ---: | --- |
| Conversation fNIRS | 52 | 49 | GitHub: `dyad-<IDs>/sub-<ID>/nirs/` |
| Finger-tapping fNIRS | 46 | 46 | GitHub: `dyad-<IDs>/sub-<ID>/nirs/` |
| Full-session VU-AMS | 47 | Not assessed | [Zenodo](https://doi.org/10.5281/zenodo.24747296) |

Conversation fNIRS files for utm006, utm009 and utm144 contain no signal block and are recorded as missing. Presence of signals is not a signal-quality assessment.

The 47 available full-session VU-AMS `.7fs` files are raw recordings. No physiological preprocessing or feature extraction is supplied by this preparation step. A file's presence does not establish the quality of its contents.

Only selected raw optical fNIRS data are shared here. fNIRS processing and scientific analyses will be documented at paper level.

The [VU-AMS guide](derivatives/vuams/README.md) describes the task labels accompanying the externally hosted raw recordings. The existing questionnaire scores and reviewed behavioural outputs have their own scope under `derivatives/`.

### Task timings

Trigger workbooks are stored in `dyad-<IDs>/sub-<ID>/events/` and provide the timing information required for interpreting both the fNIRS recordings on GitHub and the VU-AMS recordings on Zenodo.

These workbooks contain absolute start and end times, duration in seconds, original trigger code, name and task.

Conversation endpoints use documented protocol durations. Tapping rounds last 24 seconds, with three intervening 3-second breaks. Break rows have code `n/a` because they are calculated intervals without a separate recorded trigger.

See the [physiology codebook](documentation/Codebooks/codebook_phys.xlsx) for field definitions and the [cleaning notes](documentation/Notes/cleaning_notes.md) for timing selections and corrections.

Header-only trigger workbooks represent unavailable timing, not a complete recording.

### Working with the VU-AMS recordings

The following resources should be used together when working with the VU-AMS data.

| Resource | Location |
| --- | --- |
| Original full-session `.7fs` recordings | [Zenodo](https://doi.org/10.5281/zenodo.24747296) |
| Participant metadata and dyad membership | [participants.tsv](participants.tsv) |
| Recording availability | [data_availability.xlsx](data_availability.xlsx) |
| Physiological codebook | [codebook_phys.xlsx](documentation/Codebooks/codebook_phys.xlsx) |
| Individual event workbooks | `dyad-<IDs>/sub-<ID>/events/` |
| VU-AMS documentation | [derivatives/vuams/README.md](derivatives/vuams/README.md) |
| VU-DAMS label files | [derivatives/vuams/labels/](derivatives/vuams/labels/README.md) |
| VU-DAMS configuration files | `code/vuams/` |
| Cleaning and timing documentation | [cleaning_notes.md](documentation/Notes/cleaning_notes.md) |

## Questionnaires and reproducibility

Prepared item files preserve documented response coding after cleaning corrections. Reverse scoring, binary AQ scoring and score calculations occur in the annotated [analysis scripts](code/README.md), with outputs in [Questionnaire scores](derivatives/Questionnaire%20scores/README.md). Some interaction-specific composites are exploratory.

| Resource | Contents |
| --- | --- |
| [codebook_items.xlsx](documentation/Codebooks/codebook_items.xlsx) | Questionnaire items, response coding and definitions |
| [codebook_derivates.xlsx](documentation/Codebooks/codebook_derivates.xlsx) | Derived variables, questionnaire scores and scoring rules |
| [Project document](documentation/UnmaskingTheMind_ProjectDocumentation.docx) | Scientific narrative, research rationale, methods and analyses |

The filename `codebook_derivates.xlsx` retains its existing spelling.

Original questionnaire exports are not included. Preparation utilities requiring private exports cannot run from this folder alone. Questionnaire analyses are reproducible from the prepared item files onward.

## VU-AMS labels

Ready-to-import [VU-DAMS labels](derivatives/vuams/labels/README.md) are stored together in `derivatives/vuams/labels/`, without participant subfolders.

Two label versions are available per participant where the required timing information is available:

| Label type | Filename suffix | Description |
| --- | --- | --- |
| Full-condition labels | `_icg.lbl` | Labels covering complete task conditions |
| 30-second epoch labels | `_epoch30s_icg.lbl` | Labels dividing task conditions into intervals of at most 30 seconds |

Shorter intervals retain their actual duration, including the 24-second finger-tapping rounds.

Use [code/vuams/label_codes.cfg](code/vuams/label_codes.cfg) and the corresponding configuration files in `code/vuams/` for the condition definitions.

Technical code `999` is retained as an import lead-in and is not an analysis condition.

These are task-label exports, not preprocessed physiological signals. They are intended for use with the original VU-AMS recordings hosted on [Zenodo](https://doi.org/10.5281/zenodo.24747296).

## Planned additions

- `dataset_description.json` and any further metadata needed for a formal BIDS release.
- Additional measurement types, where collected and prepared for sharing.
- Paper-specific signal-processing and analysis workflows, with their own inputs, outputs and documentation.
- A `sourcedata/` area if additional original exports are later selected for sharing; this directory is currently absent.

The current dyad hierarchy, `subject_id` tables, native `.7fs` recordings, VU-DAMS label files and Excel trigger tables are project-specific conventions. This folder is not presented as a validated BIDS dataset.

Preserve the existing paths when running scripts; generated outputs may be overwritten on rerun.

## Access, reuse and attribution

Access, reuse and attribution are governed by the repository's licence and accompanying documentation.

The externally hosted VU-AMS recordings are subject to the licence and attribution requirements specified in the corresponding [Zenodo record](https://doi.org/10.5281/zenodo.24747296).

When using the VU-AMS recordings, please reference both the main GitHub repository and the corresponding Zenodo dataset.
