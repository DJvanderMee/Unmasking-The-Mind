# Participant data availability

[data_availability.xlsx](data_availability.xlsx) shows which data are present for each participant identifier in the shared pilot folder. Use it to find available measurements and identify missing data before selecting an analysis sample.

**Inventory date: 18 November 2026.** This is a static snapshot, not a live workbook. Adding, removing or correcting data does not automatically update it. Availability does not establish signal quality, successful preprocessing or suitability for a particular analysis.

For aggregate completeness and missing-data counts, see the [data coverage report](data_coverage_report.md). It distinguishes fully answered questionnaires from partial and entirely missing responses, and reports complete, partial and absent dyad coverage.

## Which participants are included?

The workbook contains the 349 IDs in [participants.tsv](participants.tsv). The former extra folder identifier utm492 was confirmed by the researcher to be a human naming error for utm494 and has been corrected. The participant table currently classifies 54 participants as laboratory-completed and 295 as questionnaire-only.

The inventory combines identifiers found in the participant table, shared questionnaire items and scores, individual recording folders and dyad behavioural filenames. `subject_id` is the join key; do not join by row number. Participant characteristics are copied from the participant table without resolving conflicts against recording folders.

Questionnaire-only participants are not expected to have laboratory measurements. An `absent` laboratory file for such a participant should not be counted as an unsuccessfully collected observation. Conversely, a metadata classification does not override files that are actually present.

## Workbook sheets

| Sheet | What it shows |
|---|---|
| **Overview** | Participant metadata, recording location, questionnaire-set counts, recording availability, trigger-interval counts, behavioural-file availability and review notes |
| **Questionnaire items** | Nonmissing item fields for each questionnaire, per identifier |
| **Questionnaire scores** | Nonmissing score fields for each score dataset, per identifier |
| **Definitions** | Field and status definitions for interpreting the workbook |

Filter the tables to select identifiers and measurements. Keep `review_note` visible when defining a sample. No questionnaire responses or scores are calculated or altered by this inventory.

## Reading the Overview sheet

| Column | Meaning |
|---|---|
| `subject_id` | Shared participant identifier |
| `in_participants` | `1`: present in participants.tsv; `0`: encountered elsewhere in the shared data only |
| `batch`, `participation_type` | Values from participants.tsv; missing metadata are not inferred from filenames |
| `participant_dyad_id` | Dyad identifier from participants.tsv |
| `recording_folder` | Existing individual folder, relative to the pilot root; `absent` if none was found |
| `item_sets_with_responses` | Number of item datasets containing at least one nonmissing field for this ID; not a count of fully completed questionnaires |
| `score_sets_with_values` | Number of score datasets containing at least one nonmissing value; not a count of individual scores |
| `nirs_conversation`, `nirs_fingertapping` | Presence of a matching SNIRF file and whether it contains signal samples |
| `vuams_fullsession` | Presence of a nonempty full-session .7fs recording; contents and signal quality have not been assessed |
| `conversation_intervals` | Number of conversation-task rows in the person's trigger workbook, including rests; normally five |
| `tapping_intervals` | Number of tapping-round rows; normally four |
| `tapping_break_intervals` | Number of calculated between-round breaks; normally three |
| `fingertapping_beh` | Presence of a nonempty original behavioural TSV for the dyad named in its filename |
| `fingertapping_reviewed` | Presence of a nonempty reviewed behavioural TSV; not an independent reassessment of the review |
| `review_note` | Identified metadata or identity conflicts; `none` means no such automatic flag, not that all data have passed quality control |

### Availability values

| Value | Interpretation |
|---|---|
| `signal_present` | SNIRF contains a nonempty signal-data array. Quality and analysis suitability remain unassessed. |
| `no_signal_data` | A SNIRF container exists, but it contains no signal samples. Do not count it as available signal data. |
| `file_present` | A nonempty VU-AMS .7fs file exists. It has not been decoded or quality-checked for this inventory. |
| `present` | A behavioural TSV exists and contains data rows. |
| `absent` | No matching file was found at the shared location. This says nothing about private source folders or collection eligibility. |
| `empty_file` | A matching file exists but is empty under the applicable file/content check. |
| `unreadable` | A matching SNIRF file could not be inspected. |
| `multiple_files` | More than one matching SNIRF file was found; no unique file was selected by the inventory. |

A zero interval count means no rows for that task were found in the trigger workbook. It can reflect a missing workbook, a header-only workbook or a task absent from that workbook. It is not a measured zero-duration task. Trigger-table presence alone does not prove that matching VU-AMS signals are available.

## Reading questionnaire coverage

Cells in the questionnaire sheets use **observed fields / total fields**:

| Example | Meaning |
|---|---|
| `50/50` | The participant has nonmissing values in all 50 non-ID fields of that dataset row. |
| `47/50` | Three fields are missing in an existing row. |
| `0/50` | The row exists, but all 50 fields are missing. |
| `no_row` | No row with this identifier exists in that dataset. |

Blank strings, `n/a`, `NA`, `NaN`, `null` and `none` are treated as missing, irrespective of letter case. **Numeric zero is a valid observed value.** Optional free-text fields count when nonempty. Consequently, a ratio is a field-coverage count, not a score, a clinical assessment or a questionnaire-specific completion rule. Use the codebook and scoring script to determine whether a particular score can be calculated.

The item sheets refer to [phenotype](phenotype/README.md). Score coverage refers to [derivatives/Questionnaire scores](derivatives/Questionnaire%20scores/README.md). A participant can have incomplete item data but an available score under a scale's missing-data rule, or have item responses without a corresponding score.

## Participants and complete dyads

The following counts use the **recording-folder pairings**. A complete dyad has the specified data for both individuals; completeness does not imply acceptable signal quality or consistency with all participant metadata.

| Measurement | Participants with data | Complete dyads |
|---|---:|---:|
| Conversation fNIRS with signal samples | 49 | 24 |
| Finger-tapping fNIRS with signal samples | 46 | 23 |
| Both fNIRS tasks | 43 | 21 |
| At least one fNIRS task | 52 | 26 |
| Full-session VU-AMS recording file | 47 | 23 |

These groups overlap and must not be added together. The 98 SNIRF filenames include three conversation containers without signal data (`utm006`, `utm009`, `utm144`); the table excludes those containers from signal availability.

Behavioural logs are dyad-level data and are listed as available for both IDs named in the dyad filename. Count unique dyads or unique files when reporting behavioural recordings; counting participant rows would count the same dyad file twice. ID order does not identify Z/M keyboard seats. Do not reinterpret a folder-name match as a confirmed identity correction.

## Confirmed corrections and remaining missing data

The researcher confirmed the following human errors on 12 November 2026: utm003 and utm249 participated in the laboratory and are partners; utm156 and utm366 are partners; the old links to utm004 and utm336 were removed; the utm492 folder/file identifier was corrected to utm494. These decisions are recorded in the cleaning notes and reflected in this snapshot.

The researcher confirmed that utm004 was a nonexistent entry created through human error; it has been removed from the participant register and all-missing score placeholders. utm336 is questionnaire-only, with its complete trait-questionnaire data retained and its erroneous lab date cleared. Those laboratory assignments belonged to utm156 and utm366. No recording folders are expected for utm004 or utm336; their absence is not counted as missing laboratory data.

Existing analysis outputs have not been regenerated as part of these metadata corrections. Analyses that depend on participation type or partner assignment should be rerun before using their results as reflecting the corrected metadata.

## Scope and updating

This workbook describes the files currently shared here, not all data ever collected. Aggregate results, presentation materials, manuals, installers and review checkpoints are not counted as additional participant observations. Questionnaire scores are inventoried separately from item responses.

When the shared files or participant metadata change, regenerate the inventory from the actual files, update the snapshot date and recheck the participant and dyad counts. Editing an availability cell does not change the underlying data. Preserve the distinction between absent files, empty containers, missing questionnaire rows and partially answered rows.

Field definitions and timing conventions are in the [codebooks](documentation/Codebooks/README.md). Preparation corrections and restart selections are in the [cleaning notes](documentation/Notes/cleaning_notes.md). For the overall folder structure, see the [main README](README.md).

## VU-AMS label availability

The [label availability table](derivatives/vuams/labels/label_availability.tsv) records the 23 November 2026 condition-label export separately from this workbook snapshot. It reports conversation blocks, tapping rounds, missing conditions and VU-AMS recording presence. See the [label guide](derivatives/vuams/labels/README.md).

## Restored conversation timing

The participant workbook was refreshed after the 23 November 2026 restoration of five utm006 conversation intervals from its original VU-AMS label. The earlier dated coverage report predates this correction: complete conversation timing sets are now 52 after the dyad cross-check on 25 November 2026, while conversation fNIRS signal availability remains 49 participants. File/timing availability and physiological signal availability are separate.


## Dyad cross-check

All 27 dyads were checked on 25 November 2026. Missing shared conversation intervals were restored for utm144 from utm006 and for utm009 from utm164. Existing individual timestamps were retained. Partner-derived rows use `trigger_code = n/a`; their source is recorded in `documentation/Notes/dyad_event_crosscheck.json` and the cleaning notes. This is shared task timing, not evidence of available NIRS signal or verified VU-AMS clock synchronization. Both members of dyad utm373-utm494 still lack events.
