# VU-AMS condition labels

This folder contains 52 participant label files for importing task intervals into VU-DAMS. All `.lbl` files are stored directly here; identify each participant by the `sub-utm...` filename prefix. Use the shared [label_codes.cfg](../../../code/vuams/label_codes.cfg). The files were prepared on 23 November 2026.

The [availability table](label_availability.tsv) covers all 54 laboratory participants. Forty-six have all four tapping rounds. Tapping times are unavailable for utm007, utm156, utm190, utm286, utm366, utm373, utm494 and utm499. No label file is generated for utm373 or utm494 because their event tables contain no intervals. Labels can exist without a shared VU-AMS recording; consult `vuams_file_available` before selecting recordings.

## Format and condition codes

Each data line contains an absolute start timestamp, absolute end timestamp and condition code. Timestamps use `dd-mm-yy/HH:MM:SS`; fractional seconds are truncated to match the supplied label format. Exact timestamps remain in `dyad-<IDs>/sub-<ID>/events/sub-<ID>_triggers.xlsx`. No timezone conversion or recording-start offset is applied.

| Code | Condition |
|---|---|
| 10 | Rest1 |
| 11 | Conversation1 |
| 12 | Rest2 |
| 13 | Conversation2 |
| 14 | Rest3 |
| 15 | Fingertapping1 |
| 16 | Fingertapping2 |
| 17 | Fingertapping3 |
| 18 | Fingertapping4 |
| 999 | Technical lead-in; exclude from scientific analysis |

Code 999 precedes the first available condition by 60 seconds. It preserves the researcher's existing workaround for VU-DAMS skipping the first label; it is not a measured task block. Each tapping round lasts 24 seconds. The three-second pauses have no condition code and are not exported. These condition codes differ from the NIRS trigger codes defined in the physiology codebook.

## Provenance and scope

The [export script](../../../code/vuams/build_vuams_labels.py) reads the shared event workbooks and configuration. [source_hashes.json](source_hashes.json) records their SHA-256 hashes using repository-relative paths. Corrections and export decisions are documented in the [cleaning notes](../../../documentation/Notes/cleaning_notes.md). The original intermediate labels remain outside the sharing repository.

This folder follows the BIDS separation of derived outputs from raw recordings, with pipeline metadata in [dataset_description.json](../dataset_description.json). `.lbl` files and this flat layout are program-specific supplementary outputs, not standard BIDS `events.tsv` files or a claim of full BIDS validation. The labels have not been import-tested in VU-DAMS or checked against VU-AMS recording boundaries. Physiological signals are unchanged. The repository-wide coverage report retains its stated snapshot date; this label table documents the newer export.

## Restored conversation timing

Conversation intervals are retained independently of NIRS signal availability. On 23 November 2026, five missing utm006 intervals were restored from its original VU-AMS label file, preserving original start/end times rather than standard protocol durations. There are now 52 complete conversation timing sets (26 dyads), following partner-based recovery for utm009 and utm144 on 25 November 2026. Only utm373 and utm494 have no task events available from either partner. See the [cleaning notes](../../../documentation/Notes/cleaning_notes.md) for the full audit. This timing correction does not establish NIRS signal availability.


## Dyad cross-check

All 27 dyads were checked on 25 November 2026. Missing shared conversation intervals were restored for utm144 from utm006 and for utm009 from utm164. Existing individual timestamps were retained. Partner-derived rows use `trigger_code = n/a`; their source is recorded in `documentation/Notes/dyad_event_crosscheck.json` and the cleaning notes. This is shared task timing, not evidence of available NIRS signal or verified VU-AMS clock synchronization. Both members of dyad utm373-utm494 still lack events.

## Separate 30-second label version

Each of the 52 participants with available events now has two files in this folder:

- `sub-<ID>_conversation_fingertapping_icg.lbl`: original full-condition labels; use [label_codes.cfg](../../../code/vuams/label_codes.cfg).
- `sub-<ID>_conversation_fingertapping_epoch30s_icg.lbl`: condition intervals split into consecutive segments of at most 30 seconds; use [label_codes_epoch30s.cfg](../../../code/vuams/label_codes_epoch30s.cfg).

Epoch codes concatenate the original condition code and the one-based epoch number: 11 becomes 111, 112, …, 119, 1110. Names in the configuration also retain the original condition and epoch index. Numbering restarts within each condition. No gaps are filled and no interval crosses a condition boundary. Short final intervals are retained at their real duration, including the 24-second tapping rounds (codes 151, 161, 171, 181). Technical code 999 remains unchanged and outside the analysis-condition configuration.

The [provenance file](epoch30s_provenance.json) records code mappings, original-file hashes and short-interval durations. [build_epoch30s_labels.py](../../../code/vuams/build_epoch30s_labels.py) reproduces this version without modifying the originals. All 52 outputs were checked for preserved condition boundaries and total duration. Import into VU-DAMS has not been tested. The existing availability table describes participants and full-condition files, not a count of both versions.

These split labels include short tapping intervals and retain all full-condition boundaries.
