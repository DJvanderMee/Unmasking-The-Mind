
# VU-AMS task labels

This folder contains [task labels](labels/README.md) for the raw VU-AMS recordings collected as part of the *Unmasking the Mind* pilot study (batch `2025`). All participant label files are stored directly in `labels/`.

## Available label versions

| Label type | Filename suffix | Description |
| --- | --- | --- |
| Full-condition labels | `_conversation_fingertapping_icg.lbl` | Labels covering complete task conditions |
| 30-second epoch labels | `_conversation_fingertapping_epoch30s_icg.lbl` | Labels dividing conditions into intervals of at most 30 seconds, retaining shorter final intervals |

Use the corresponding configuration files and instructions in [code/vuams](../../code/vuams/README.md). Code `999` is retained as a technical lead-in and is not an analysis condition.

The [label guide](labels/README.md) describes timing sources, partner-based recovery, availability and provenance.

## Raw recordings and supporting files

Due to GitHub file size limitations, the original full-session VU-AMS `.7fs` recordings are hosted separately on [Zenodo](https://doi.org/10.5281/zenodo.24747296).

The associated task labels, event workbooks, configuration files and documentation remain available on GitHub.

| Resource | Location |
| --- | --- |
| Raw VU-AMS recordings (`.7fs`) | [Zenodo](https://doi.org/10.5281/zenodo.24747296) |
| VU-DAMS task labels | [labels/](labels/README.md) |
| Configuration files and instructions | [code/vuams/](../../code/vuams/README.md) |
| Individual event workbooks | `pilot/dyad-*/sub-*/events/` |
| Physiological codebook | [codebook_phys.xlsx](../../documentation/Codebooks/codebook_phys.xlsx) |
| Cleaning and timing documentation | [cleaning_notes.md](../../documentation/Notes/cleaning_notes.md) |
| Participant metadata | [participants.tsv](../../participants.tsv) |
| Data availability overview | [data_availability.xlsx](../../data_availability.xlsx) |

The externally hosted recordings and the supporting files use the same participant identifiers, allowing them to be linked across both repositories.

## Processing status

This release provides raw recordings and task labels. The label-generation scripts do not preprocess physiological signals or extract physiological features.

File availability is not an assessment of signal quality or suitability for analysis.

When using the VU-AMS recordings, please reference both the main GitHub repository and the corresponding Zenodo dataset.
