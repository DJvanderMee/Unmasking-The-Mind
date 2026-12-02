# fNIRS data codebook

## Sharing scope

The fNIRS release is intended to contain selected raw optical recordings for conversation and fingertapping only. No optical-density transformation, haemoglobin conversion, filtering, motion correction, channel rejection, ROI extraction, synchrony estimation or paper-specific analysis is performed for this sharing update. Such processing will be defined and documented with individual papers. This statement concerns fNIRS; existing questionnaire and behavioural outputs have their own documented scope.

File selection, removal of byte-identical copies, filename standardisation and format conversion are preparation steps, not signal analysis. A folder named Intermediate alone does not identify the signal representation. The 95 files containing signal data store dataType 1, raw-DC measurements in mV.

## How to read the codebook

SNIRF is an HDF5 container, not a table of questionnaire items. The Excel codebook contains:

- **Guide:** scope, verified properties and outstanding metadata.
- **Fields:** meaning, units and location of signal, channel, optode and trigger fields.
- **Recordings:** one metadata inventory row for every shared SNIRF file.
- **Triggers:** stored labels and event-row counts per file; these are not inferred task meanings.

There are 56 measurement columns in each signal-bearing file, two wavelengths (760 and 850 nm), eight stored source positions and fifteen detector positions. Each column is identified by its source, detector and wavelength indices in measurementList. Position units are mm and time units are s. A source-detector pair measured at two wavelengths contributes two measurement columns.

The inventory time span is last stored time minus first stored time; median_time_step is the median of adjacent stored time differences. These describe the file, not task-window selection or quality-control results.

## Current completeness issue

There are 98 selected filenames: 52 conversation and 46 fingertapping. Three conversation SNIRF containers (sub-utm006, sub-utm009, sub-utm144) contain metadata but no signal-data block. They must not be counted as usable recordings. These three recordings are recorded as missing signal data, as agreed with the researcher. No recovery is planned as part of this release. Their original .nirs counterparts remain unchanged in the Intermediate Conversation folder. The other 95 files contain one signal-data block each; this is a structural check, not full SNIRF validation or a signal-quality assessment.

## BIDS documentation

The current filename pattern is sub-<ID>_task-<task>_nirs.snirf. The current dyad/sub/nirs directory hierarchy is project-specific. The proposed standard BIDS placement is sub-<ID>/nirs/ at the pilot root; directories have not been moved in this documentation update.

For a BIDS release, the human-readable codebook accompanies, rather than replaces, acquisition JSON, channel TSV and relevant optode/coordinate-system and event metadata. These sidecars still need to be completed and validated. Device settings, anatomical coordinate frames and channel-quality labels must be supported by acquisition documentation. The stored trigger labels observed here are 9, 10, 11 and 12; their task-specific meanings are documented in the Trigger codes sheet of the codebook.

## References and provenance

- [BIDS NIRS specification](https://bids-specification.readthedocs.io/en/stable/modality-specific-files/near-infrared-spectroscopy.html)
- [SNIRF specification](https://github.com/fNIRS/snirf/blob/master/snirf_specification.md)
- [Selected-file mapping](../Source_Selection/fnirs_file_mapping.tsv)
- [File selection notes](../Source_Selection/fnirs_selection.md)

Metadata were read directly from all 98 shared files on 11 November 2026. No signal samples or embedded metadata were modified.

## Absolute task intervals

Per-person Excel trigger tables are stored at `dyad-<IDs>/sub-<ID>/events/sub-<ID>_triggers.xlsx`. The [physiology codebook](../Codebooks/codebook_phys.xlsx) defines their columns and original NIRS codes. Starts are absolute acquisition-clock times. Endpoints are calculated using documented block durations; tapping breaks have no separate recorded trigger and use code `n/a`. No UTC or device-clock correction is applied. Detailed selections belong in the [cleaning notes](cleaning_notes.md). These Excel tables use project conventions and are not standard BIDS events.tsv sidecars.

## Current data coverage

For participant counts, complete and partial dyads, absent recordings and cross-measure overlap, see the [Data Coverage Report](../../data_coverage_report.md). It distinguishes SNIRF containers with no signal samples from absent files. File coverage does not imply signal quality or suitability for analysis.
