# Confirmed WHOQOL response-code corrections

The researcher verified errors in the Qualtrics response coding. WHOQOL-BREF item 02 is corrected from old SPSS codes 1, 2, 4, 5, 6 to response categories 1, 2, 3, 4, 5. Item 26 is corrected from old SPSS codes 1, 4, 5, 6, 7 to response categories 1, 2, 3, 4, 5. These are one-to-one encoding corrections that preserve the selected answers and their original direction. No reverse scoring, sums, means or derived scores are applied. Missing values remain n/a. Raw source files are unchanged. The TSV, JSON and Codebook_items now describe the corrected 1–5 response coding. Earlier notes about retaining nonconsecutive storage codes are superseded. Corrections must not be reapplied to a fresh Qualtrics export that already uses corrected values. No claim is made that Qualtrics itself was changed by this local-file update. Changed nonmissing cells: item 02 310; item 26 333. All participant IDs, row order and other item responses are unchanged.

## Previous preparation record

# Pilot batch 2025 item-file checks

## Item files for pilot batch 2025

This current item-level preparation supersedes historical statements below about binary AQ exports, 26 exported CAT-Q fields, and batch pilot. The requested batch is 2025, as already recorded in the current participant table. This update changes only the four item TSV/JSON pairs and these cleaning notes. It does not calculate scores, revise analysis scripts, alter raw data. The one researcher-requested editorial correction to WHOQOL item 11 is also made in Codebook_items.

## Files and participants

phenotype/aq_items.tsv contains 50 AQ items; catq_items.tsv contains 25 standard CAT-Q items; who_qol_items.tsv contains 26 WHOQOL-BREF items; scs_items.tsv contains 30 SCS items. Each has a matching JSON dictionary and exactly 351 unique participant IDs. Tables contain participant_id and item responses only. Batch and demographics are not repeated. The current participants.tsv uses the column name subject_id; questionnaire participant_id values match those subject_id values exactly. All 351 link to batch 2025. The additional 13 demographics-only people are not invented as questionnaire respondents.

The documented laboratory selection is retained: 90 participants from the cumulative March 2026 screening SAV plus three retained CSV records within that 90, using the existing exclusions and progress rule. The six excluded identifiers remain utm100, utm285, utm480, utm070, utm463 and utm451. The later cumulative export has 388 records, one excluded for missing ID. The other 387 records reduce to 261 participants by most populated responses across the 132 questionnaire fields, earliest StartDate for ties, and source row order for remaining ties. All retained source rows agree with the existing AQ response-selection audit. Different attempts are not combined. Repeat submissions resulted from automatic credit-assignment problems; the researcher reports that participants received additional credits for their effort.

## Response values and missingness

Missing or blank source answers are n/a. No reverse scoring, binary AQ scoring, sums, means, subscales, transformations or imputation are performed. For AQ only, the documented SPSS export-code correction 6 to 1 is retained because both represent Definitely agree. This restores original response category coding 1–4, without reversing any item or dichotomizing responses. All other numeric SAV response codes are retained unchanged.

The three laboratory CSV records store response labels rather than SPSS numeric codes. Every CSV item response is matched exactly to the SAV value label before exporting the matching storage code. This preserves the selected answer and resolves differing CSV category numbers versus SAV storage codes. In particular, WHOQOL item 26 CSV response “3 - Regelmatig / Quite often” corresponds to SAV storage code 5, not code 3. This is an encoding conversion, not reverse scoring or score calculation. The source files remain unchanged.

## CAT-Q item mapping

Codebook_items now names the 25 standard items cat_q_1 through cat_q_25. They map to source CAT_Q_2 through CAT_Q_26 respectively. The researcher confirmed that item numbers in the labels, rather than the erroneous source column suffixes, define the 25 items. The complete label-number sequence 1 through 25 was verified exactly once across source CAT_Q_2 through CAT_Q_26. Source CAT_Q_1 is labelled only 2 without numbered question text and is not exported as a CAT-Q item. It remains in the raw sources. English wording is used in both AQ and CAT-Q JSON entries. Responses keep their original direction; later scoring must use the new standard-item mapping rather than the previous 26-column export.

## WHOQOL BREF renaming

The Item_index sheet supplies a one-to-one mapping of 26 source variables to whoqol_bref_01 through whoqol_bref_26, exported in item_number order. Codebook_items uses the same corrected names. SAV uses WHOQOL_BREF where the index uses WHOQOL-BREF; this punctuation difference is handled explicitly without merging names. WHOQOL-BREF5_1 is item 10, energy; WHOQOL-BREF5_1.0 is item 15, mobility. The original CSV contains two columns literally named WHOQOL-BREF5_1; its question-text metadata distinguishes item 10 from item 15. R disambiguates the second CSV occurrence as WHOQOL-BREF5_1.1, which is explicitly aligned to SAV WHOQOL_BREF5_1.0. All 26 mappings are unique. No reverse-scoring flags from the index are applied.

## Wording and codebook discrepancies

WHOQOL-BREF item 11 reads “Kun je je accepteert uiterlijk accepteren?” in the index, Codebook_items, the screening SAV variable label and the original CSV question-text row. The English wording is “Are you able to accept your bodily appearance?” The apparent Dutch error therefore predates this preparation and is not introduced by the renaming. At the researcher request, the Dutch wording is corrected to Kun je je uiterlijk accepteren? in Codebook_items and the JSON. The original exported wording is recorded here for provenance. This editorial correction changes no response and does not imply that respondents saw the corrected version. No standalone administered questionnaire form or relevant Qualtrics QSF was located; the exported question text is the available evidence of administered wording.

The WHOQOL codebook currently describes a generic Strongly disagree to Strongly agree scale. The source instead has item-specific response labels, such as quality, satisfaction, extent and frequency. JSON Levels follow those source labels. Item 02 uses storage codes 1, 2, 4, 5, 6; item 26 uses 1, 4, 5, 6, 7. These are retained, not changed to 1–5. The codebook needs a later correction to describe actual storage coding; no score recoding is performed here.

The SCS codebook gives named agreement categories for all seven points, while the source labels name only endpoints and the neutral point; the intermediate labels are simply 2, 3, 5 and 6. JSON retains the source-supported labels. Whether the expanded intermediate wording was shown to respondents cannot be established from the available exports and should be reviewed before changing the codebook.

## Validation and later analysis

Checked source selection, 351 unique IDs in each table, linkage to participants, exact codebook column names, complete JSON coverage, valid stored codes, and the unique WHOQOL index mapping. Every numeric response is compared against its retained source value, allowing only the documented AQ 6-to-1 correction and exact CSV-label encoding conversion. Missing item-cell counts: AQ 300, CAT-Q 154, WHOQOL-BREF 156 and SCS 120. These counts include entirely unanswered questionnaires. No participant is dropped for item missingness.

Derivative score files and descriptive scripts are untouched in this phase. Existing scripts and historical results refer to earlier scored AQ and CAT-Q export conventions and must not be treated as compatible with these new item files until the planned scoring-script revision. Future scripts must apply all scoring recodes explicitly and save scores under derivates/Questionnaire scores. Codebook_derivates was not changed or used to calculate values.

## Sources used

Codebook_items.xlsx; whoqol_bref_item_index.xlsx, Item_index and Notes sheets; the existing Word cleaning notes; AUT-NL-screening_2026-03-24.sav; AUT-NL-screening_October 6, 2025_08.12.csv; AUT-NL-Social_Wellbeing_2026-06-29.sav; and the previously verified AQ response-selection audit. The historical source-selection rules are retained as documented. No raw export is copied into the GitHub sharing outputs.
