# Questionnaire scores

This folder contains participant-level questionnaire scores for the pilot dataset. Each TSV has a matching JSON providing labels and coding. Item-level responses are stored separately in [phenotype](../../phenotype/README.md).

## Files

| TSV | Contents |
|---|---|
| [aq_scores.tsv](aq_scores.tsv) | AQ total and five domain scores |
| [catq_scores.tsv](catq_scores.tsv) | CAT-Q total and subscale scores |
| [who_qol_scores.tsv](who_qol_scores.tsv) | Four WHOQOL-BREF domains and two global items; no total score |
| [scs_scores.tsv](scs_scores.tsv) | Independent and interdependent self-construal scores |
| [sci_scores.tsv](sci_scores.tsv) | SCI composite closeness score |
| [ios_scores.tsv](ios_scores.tsv) | Single-item IOS score |
| [siem_scores.tsv](siem_scores.tsv) | Exploratory SIEM score |
| [iar_scores.tsv](iar_scores.tsv) | Exploratory affiliation and rapport scores |
| [sr_scores.tsv](sr_scores.tsv) | Provisional self-representation composites and standalone items |
| [stress_scores.tsv](stress_scores.tsv) | Three separate single-item stress scores |
| [autism_perceptions_scores.tsv](autism_perceptions_scores.tsv) | Separate partner-likelihood, autism-knowledge, and friendship items |
| [autism_response_categories.tsv](autism_response_categories.tsv) | Researcher-assigned categories for open-ended responses |

## Using the scores

Join `subject_id` to `subject_id` in [participants.tsv](../../participants.tsv). Use that table to select batch and participation type. Laboratory-specific scores do not apply to questionnaire-only participants.

Read [codebook_derivates.xlsx](../../documentation/Codebooks/codebook_derivates.xlsx) for exact variable definitions, constituent items, reversals, score ranges, and missing-data rules. The filename of this codebook retains its existing spelling.

Scores do not all use the same calculation: some are sums, some means or transformed domains, and some retain a single item's value. `n/a` is missing, not zero. Do not reverse or rescore these outputs a second time.

SIEM, IAR, and SR include exploratory composites. Their presence here does not establish that they are validated scales; consult the project documentation and relevant analysis before reuse.

## Reproduction

The [analysis scripts](../../code/README.md) calculate scores from the shared item files and participant metadata. The manual category output additionally uses [autism_manual_coding.tsv](../../documentation/Source_Selection/autism_manual_coding.tsv).

Score changes should be made through the scoring workflow rather than by manually editing individual output cells.

Aggregated statistics and figures are stored in [results](../../results/README.md). Cleaning decisions are documented in the [cleaning notes](../../documentation/Notes/cleaning_notes.md).

## Score availability and response completeness

The [Data Coverage Report](../../data_coverage_report.md) distinguishes questionnaire response completeness from the availability of existing score fields. Its score-coverage table describes the stored values without recalculating or validating them. Use the [participant-level inventory](../../data_availability.xlsx) and the relevant scoring rules for outcome-specific sample selection.
