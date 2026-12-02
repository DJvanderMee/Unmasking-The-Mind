# Questionnaire item data

This folder contains prepared item-level questionnaire responses for the Unmasking the Mind pilot, batch `2025`. Each TSV has a matching JSON containing item labels, response coding, and units where applicable.

## Files and coverage

| TSV file | Measure | Applicable sample |
|---|---|---|
| [aq_items.tsv](aq_items.tsv) | Autism Spectrum Quotient (AQ) | Broader questionnaire sample |
| [catq_items.tsv](catq_items.tsv) | Camouflaging Autistic Traits Questionnaire (CAT-Q) | Broader questionnaire sample |
| [who_qol_items.tsv](who_qol_items.tsv) | WHOQOL-BREF | Broader questionnaire sample |
| [scs_items.tsv](scs_items.tsv) | Self-Construal Scale (SCS) | Broader questionnaire sample |
| [sci_items.tsv](sci_items.tsv) | Subjective Closeness Index (SCI) | Laboratory participants |
| [ios_items.tsv](ios_items.tsv) | Inclusion of Other in the Self (IOS) | Laboratory participants |
| [siem_items.tsv](siem_items.tsv) | Social Interaction Evaluation Measure (SIEM) | Laboratory participants |
| [iar_items.tsv](iar_items.tsv) | Interaction Affiliation and Rapport (IAR) | Laboratory participants |
| [sr_items.tsv](sr_items.tsv) | State self-representation items | Laboratory participants |
| [stress_items.tsv](stress_items.tsv) | Baseline, immediate post-interaction, and retrospective stress | Laboratory participants |
| [autism_perceptions_items.tsv](autism_perceptions_items.tsv) | Autism perceptions, attitudes, and optional open-ended response | Laboratory participants |

Coverage describes who was eligible for a measure; it does not imply that every eligible participant answered it.

## Identifiers and missing values

Each file uses `subject_id`, matching the same column in [participants.tsv](../participants.tsv) Match by identifier values, never row position. Batch, participation type, and partner information are held in that participant table.

`n/a` indicates unavailable responses. A participant may also be absent from a questionnaire file. Use participant metadata and the relevant analysis instructions to establish the eligible sample before counting missing data. Questionnaire-only participants were not assessed on laboratory measures.

## Responses and scores

Items retain their documented response coding after the corrections recorded in the cleaning notes. They have not undergone analysis-stage reverse scoring or binary AQ scoring and do not contain calculated scale scores. Response scales vary between items; read the corresponding JSON rather than assuming one common range.

Score calculations are implemented in [code](../code/README.md), and participant-level scores are stored in [Questionnaire scores](../derivatives/Questionnaire%20scores/README.md).

For English and Dutch wording, questionnaire references, and item definitions, consult the [item codebook](../documentation/Codebooks/codebook_items.xlsx). Preparation decisions are documented separately in the [cleaning notes](../documentation/Notes/cleaning_notes.md).

## Data completeness

The [Data Coverage Report](../data_coverage_report.md) reports fully answered, partly answered and entirely missing questionnaires, separately for the laboratory and questionnaire-only groups. Use it with [data_availability.xlsx](../data_availability.xlsx) when defining an analysis sample. Response completeness is distinct from score eligibility.
