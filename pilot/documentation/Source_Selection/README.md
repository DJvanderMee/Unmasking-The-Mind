# Source selection and manual coding

This folder contains records supporting the preparation of the pilot questionnaire data and the existing manual coding used by one analysis. It does not contain full raw questionnaire exports.

## Files

| File | Purpose |
|---|---|
| [sci_response_selection.tsv](sci_response_selection.tsv) | SCI selection audit, including retained/excluded records, item responses used in review, and reasons |
| [siem_source_selection.tsv](siem_source_selection.tsv) | Selected source records for SIEM |
| [iar_source_selection.tsv](iar_source_selection.tsv) | Selected source records for affiliation and rapport |
| [sr_source_selection.tsv](sr_source_selection.tsv) | Selected source records for self representation, with reasons |
| [state_attitudes_source_selection.tsv](state_attitudes_source_selection.tsv) | Selected baseline, post-interaction, and exit records for state experience and attitudes |
| [autism_manual_coding.tsv](autism_manual_coding.tsv) | Existing researcher-assigned categories for open-ended autism-perception responses; input to the state/attitudes analysis |

## Audit columns

Not every file contains every column.

| Column | Meaning |
|---|---|
| `subject_id` | Shared participant identifier; corresponds to `subject_id` in the participant table |
| `source_row` | One-based record position in the specific source export used for preparation; not a participant identifier |
| `StartDate`, `EndDate` | Survey timestamps from that source record; they are not automatically laboratory dates |
| `retained` | Whether the record was selected; present in the SCI audit |
| `reason` | Recorded selection rationale, where included |
| `sci_1`, `sci_2` | SCI responses included in the selection audit |
| `Source` | Source group: `baseline`, `post`, or `exit`, in the state/attitudes audit |

A source-row number is meaningful only for its original export; a later or reordered export may have different row positions. Source filenames, corrections, and detailed selection rules are documented in the [cleaning notes](../Notes/cleaning_notes.md).

## Manual autism-response coding

`autism_manual_coding.tsv` contains one row per coded response and the following category indicators:

| Variable | Category |
|---|---|
| `autism_explicitly_discussed` | Autism explicitly discussed |
| `verbal_communication` | Verbal communication differences or difficulties |
| `eye_contact` | Eye-contact differences or difficulties |
| `focused_interests` | Focused or special interests |
| `body_language` | Body-language differences |
| `rapport` | Rapport |
| `stimming` | Perceived stimming |

`1` indicates that the category was assigned and `0` that it was not assigned to an answered response. Multiple categories can apply. An answered response assigned no categories remains in the response denominator.

People without an open-ended response are absent from this coding-input file. Their category values remain missing in the participant-level derivative output; absence of a response is not coded as seven zeros.

The categories describe the researcher's coding of participants' observations. They do not establish an interaction partner's diagnosis. The [state/attitudes script](../../code/State_attitudes_scoring_and_descriptives.Rmd) counts these existing assignments; it does not classify the text automatically.

## fNIRS source selection

[fnirs_file_mapping.tsv](fnirs_file_mapping.tsv) records selected source and destination paths with SHA-256 hashes. [fnirs_selection.md](fnirs_selection.md) describes the selection scope. These are provenance records, not extra recordings; source paths can point outside the shared dataset.
