# Unmasking the Mind cleaning notes

Organised on 20 October 2026 to follow the questionnaire sections of UnmaskingTheMind_ProjectDocumentation.docx. Earlier records are retained under their relevant measure for traceability. Their dated descriptions of prior scores, counts, paths and processing phases are historical, not instructions to repeat those steps.

## 4.1 Demographics and dyad composition

Current file convention: all shared tabular participant identifiers use subject_id. Identifier values, participant membership and responses are unchanged by this naming update. The pilot batch is 2025. Current participant fields are defined in participants.json; older decisions below describe their development.

### Questionnaire-only records without responses excluded 18 November 2026

At the researcher's request, 14 questionnaire-only IDs with no observed responses in any shared questionnaire item file were excluded from the shared release. These are sub-qonly23579, sub-qonly26523, sub-qonly26713, sub-qonly26734, sub-utm113, sub-utm192, sub-utm239, sub-utm241, sub-utm259, sub-utm272, sub-utm285, sub-utm321, sub-utm451, sub-utm469. Ten IDs had no item rows; the four sub-qonly IDs had entirely missing rows in AQ, CAT-Q, SCS and WHOQOL-BREF. The 14 register entries and those four empty rows in each of the four item files and corresponding score files were removed. No observed responses or score values were removed or changed. These records are excluded for absence of questionnaire responses, not classified as nonexistent participants. Private raw sources and historical selection audits are unchanged. The shared register now contains 349 participants: 54 laboratory-completed and 295 questionnaire-only. The two laboratory participants without trait responses, sub-utm032 and sub-utm108, remain because they have laboratory data. Recording coverage is unchanged. Earlier register counts in these chronological notes describe earlier snapshots; the current coverage report and inventory use the reduced release denominator. Existing analytical results were not recalculated.

### Erroneous utm004 entry removed and utm336 classification corrected 12 November 2026

The researcher confirmed that utm004 does not represent an actual participant and was entered through human error. It is removed from participants.tsv and from eight questionnaire-score tables that contained only all-missing placeholder rows for this ID. There were no questionnaire item rows or recordings for utm004. utm336 is a real questionnaire-only participant with complete AQ, CAT-Q, SCS and WHOQOL-BREF item responses; those data remain unchanged. Its laboratory_completed classification and lab_date were erroneous and are changed to questionnaire_only and n/a. The erroneous laboratory assignments under utm004 and utm336 belonged to utm156 and utm366. Their corrected reciprocal pairing is retained. The participant table and availability overview now contain 363 participants: 54 laboratory_completed and 309 questionnaire_only. Missing recording folders for utm004 or utm336 are no longer reported as lost laboratory data. Earlier statements that utm004 completed a laboratory session, or that these two absent folders represented missing recordings, are superseded by this researcher confirmation. Original private sources and historical analysis outputs are retained for provenance; analyses using participant eligibility require rerunning to reflect the corrected register.

### Confirmed human-error corrections 12 November 2026

The researcher confirmed that the participation, partner-link and recording-folder discrepancies described below reflected human error. The participant table and shared folder names were corrected accordingly; questionnaire responses, signal samples and original private source files were not changed.

utm003 and utm249 are laboratory-completed participants and reciprocal partners, with dyad_id utm003_utm249. Their lab_date is 16 May 2025, supported by both participants' conversation and fingertapping SNIRF acquisition dates. Their previous questionnaire-only classification and missing partner/date fields were incorrect.

The confirmed pairing is utm156 with utm366 (the researcher explicitly clarified the initial 146 wording as 156). Their partner links are reciprocal and dyad_id is utm156_utm366. The prior links utm156-utm336 and utm366-utm004 were removed in both directions; partner_id and dyad_id for utm004 and utm336 are missing. The researcher subsequently confirmed that these laboratory assignments belonged to utm156 and utm366: utm004 is removed as nonexistent, and utm336 is questionnaire-only with no lab_date; see the final correction above.

The folder/file identifier utm492 was a human naming error for utm494. The shared sub-utm492 folder and sub-utm492_triggers.xlsx filename are renamed to sub-utm494 and sub-utm494_triggers.xlsx under dyad-utm373utm494. The trigger workbook is header-only, so no observation IDs or values required changing inside it. utm494 already exists in participants.tsv; no participant is added, removed or merged in that table. Historical source names remain historical provenance.

The intermediate correction temporarily produced 364 register entries (56 laboratory_completed and 308 questionnaire_only). The final researcher confirmation above supersedes those counts: the current register contains 363 participants (54 laboratory_completed and 309 questionnaire_only). Recording availability counts are unchanged: conversation fNIRS 49 participants/24 complete recording-folder dyads, fingertapping fNIRS 46/23, both tasks 43/21, and VU-AMS 47/23. The absence of recording folders for utm004 and utm336 is expected after the final correction and is not classified as missing laboratory data.

Existing analysis tables, figures and paper-specific results are not recalculated in this metadata correction. Results that select participants by participation_type or partner_id reflect their original run until the relevant analysis is rerun. The existing questionnaire item and score values are unchanged.

### Demographics decisions   6 October 2026

The demographics file is the authoritative source for participant-level study

information. The researcher approved the following changes and confirmations.

- dyad_match_id is renamed to partner_id. Every nonmissing partner link is checked in both directions. The original matching workbook retains its source column name; the main script renames it on import.

- The researcher explicitly confirmed the exit-survey ID corrections utm601 → utm054 and utm602 → utm114.

- neurotype no longer uses AQ to infer group membership. The seven previously

  inferred values (utm263, utm468, utm499, utm500, utm483, utm003, utm249) are missing.

  Existing source-based group values, including four documented project-record

  entries, are retained. This field is not a verified-diagnosis indicator.

- high_aq is a separate derived indicator: 1 when AQ total is >=26, 0 below

  26, and missing without a valid AQ total. The inclusive threshold differs from

  the old inference rule (>26). It does not overwrite neurotype.

- Midpoint-imputed ages for utm006, utm032, utm156 and utm316 are missing: the

  available 18–20 category does not establish an exact age. The separately

  participant-confirmed age correction for utm337 remains 19. Existing missing

  ages remain missing, and the validated age 34 for utm239 is retained.

- Dyad neurotype and age difference are recalculated. A missing component makes

  the corresponding dyad summary missing rather than retaining the old result.

- The researcher confirmed that the retrospectively filled “never met” responses

  were validated against lab notes. These values are retained unchanged.

- utm004, utm032 and utm108 completed the laboratory session but never completed

  the questionnaires, despite intending to do so afterward. Their questionnaire

  data remain missing; this is confirmed nonresponse, not an unresolved ID mismatch.

- Completion status is unchanged: 54 laboratory completers overall, including

  51 with records in the existing 90-person trait-questionnaire exports.

#### Later cohort demographics

Age, gender, Dutch first-language status, other first-language text and all 12 neurotype checkbox fields are included from the same retained source row used for AQ and CAT-Q. This uses the cumulative AUT-NL-Social_Wellbeing_2026-06-29.sav export and the saved response-selection audit. No records were combined across attempts. Missing-ID records remain excluded. Repeated submissions followed automatic credit-assignment problems; participants received extra credits for their effort. Selection retains the most complete questionnaire record, earliest StartDate for ties, then source row order.

Nonnumeric ages were set to missing (1 selected record). Checkbox values retain 1 for selected and n/a for unselected or unavailable; absence of a tick is not treated as an explicit negative. Laboratory-only fields remain missing for the later cohort.

The researcher requested a standalone autism variable and retention of the full multiple-response checklist for later processing. autism copies the original Autism checkbox (1 selected; n/a unselected or unavailable). No allistic classification is inferred from other choices. The laboratory neurotype field remains unchanged by this later-cohort addition and missing for the later cohort. The source checklist remains intact.

#### Actual participation group

The researcher requested classification by actual laboratory participation. participation_type is laboratory_completed for 54 participants and questionnaire_only for the other 310, including previously matched or waiting people who never completed a lab session. This classification does not assert questionnaire completeness. Recruitment source remains available separately in cohort. Existing matching and completion records are retained for provenance. There is no plan to recontact these former recruits when collection resumes approximately a year later.

#### Collection batch

All 364 participants belong to batch pilot. This field is stored exclusively in participants.tsv. Questionnaire item files contain only subject_id and items; score files contain only subject_id and calculated scores. Analyses join participant information from participants.tsv. Future data collection may use new batch labels such as 2026. Recruitment source and actual participation remain separate variables.

#### Current review package

The participant index contains 364 people: 103 laboratory-recruitment participants and 261 later questionnaire-only participants. Each questionnaire file retains 351 records. Available later-cohort demographic responses are included; unavailable fields are missing; high_aq is calculated wherever an AQ total is available. Questionnaire-only study completion is not_applicable.

AQ and CAT-Q item and score files are separate under phenotype. Both scales use sums. Completion labels are refreshed from demographics; the earlier frozen 47-person subset is superseded. The laboratory-completed analysis subset now has 51 questionnaire records. Descriptive calculations are rerun on these exports.

The original project files are unchanged. The standalone demographics revision was run and checked; the historical raw-source demographics pipeline was not rerun. Historical questionnaire cleaning notes follow for traceability; their earlier completion counts and storage paths describe previous versions and are superseded by this section.

## 4.2 Shared questionnaire preparation

The following records describe preparation stages shared by the trait questionnaires. Measure-specific decisions are grouped below. No raw source exports were modified during the identifier and path update.

### Item files for pilot batch 2025

This current item-level preparation supersedes historical statements below about binary AQ exports, 26 exported CAT-Q fields, and batch pilot. The requested batch is 2025, as already recorded in the current participant table. This update changes only the four item TSV/JSON pairs and these cleaning notes. It does not calculate scores, revise analysis scripts, alter raw data. The one researcher-requested editorial correction to WHOQOL item 11 is also made in Codebook_items.

#### Files and participants

phenotype/aq_items.tsv contains 50 AQ items; catq_items.tsv contains 25 standard CAT-Q items; who_qol_items.tsv contains 26 WHOQOL-BREF items; scs_items.tsv contains 30 SCS items. Each has a matching JSON dictionary and exactly 351 unique participant IDs. Tables contain subject_id and item responses only. Batch and demographics are not repeated. The current participants.tsv uses the column name subject_id; questionnaire subject_id values match those subject_id values exactly. All 351 link to batch 2025. The additional 13 demographics-only people are not invented as questionnaire respondents.

The documented laboratory selection is retained: 90 participants from the cumulative March 2026 screening SAV plus three retained CSV records within that 90, using the existing exclusions and progress rule. The six excluded identifiers remain utm100, utm285, utm480, utm070, utm463 and utm451. The later cumulative export has 388 records, one excluded for missing ID. The other 387 records reduce to 261 participants by most populated responses across the 132 questionnaire fields, earliest StartDate for ties, and source row order for remaining ties. All retained source rows agree with the existing AQ response-selection audit. Different attempts are not combined. Repeat submissions resulted from automatic credit-assignment problems; the researcher reports that participants received additional credits for their effort.

#### Response values and missingness

Missing or blank source answers are n/a. No reverse scoring, binary AQ scoring, sums, means, subscales, transformations or imputation are performed. For AQ only, the documented SPSS export-code correction 6 to 1 is retained because both represent Definitely agree. This restores original response category coding 1–4, without reversing any item or dichotomizing responses. All other numeric SAV response codes are retained unchanged.

The three laboratory CSV records store response labels rather than SPSS numeric codes. Every CSV item response is matched exactly to the SAV value label before exporting the matching storage code. This preserves the selected answer and resolves differing CSV category numbers versus SAV storage codes. In particular, WHOQOL item 26 CSV response “3 - Regelmatig / Quite often” corresponds to SAV storage code 5, not code 3. This is an encoding conversion, not reverse scoring or score calculation. The source files remain unchanged.

#### Validation and later analysis

Checked source selection, 351 unique IDs in each table, linkage to participants, exact codebook column names, complete JSON coverage, valid stored codes, and the unique WHOQOL index mapping. Every numeric response is compared against its retained source value, allowing only the documented AQ 6-to-1 correction and exact CSV-label encoding conversion. Missing item-cell counts: AQ 300, CAT-Q 154, WHOQOL-BREF 156 and SCS 120. These counts include entirely unanswered questionnaires. No participant is dropped for item missingness.

Derivative score files and descriptive scripts are untouched in this phase. Existing scripts and historical results refer to earlier scored AQ and CAT-Q export conventions and must not be treated as compatible with these new item files until the planned scoring-script revision. Future scripts must apply all scoring recodes explicitly and save scores under derivatives/Questionnaire scores. Codebook_derivates was not changed or used to calculate values.

#### Sources used

Codebook_items.xlsx; whoqol_bref_item_index.xlsx, Item_index and Notes sheets; the existing Word cleaning notes; AUT-NL-screening_2026-03-24.sav; AUT-NL-screening_October 6, 2025_08.12.csv; AUT-NL-Social_Wellbeing_2026-06-29.sav; and the previously verified AQ response-selection audit. The historical source-selection rules are retained as documented. No raw export is copied into the GitHub sharing outputs.

### Historical cleaning notes

### Unmasking the Mind cleaning notes

Review version 6 October 2026

This document starts with the reviewed demographics decisions and the merged participant data. Historical AQ and CAT-Q cleaning notes follow. Current decisions supersede historical completion counts and file locations.

20 October 2026 maintenance: shared TSV/JSON identifiers and analysis joins were aligned to subject_id; script output paths use derivatives/Questionnaire scores; AQ and CAT-Q runner targets use the current R Markdown filenames; source-selection paths use documentation/Source_Selection. The six folder READMEs were added. Historical statements that scoring scripts had not yet been revised refer to earlier preparation stages.

## 4.2.1 Trait questionnaires

### WHO Quality of life

Current prepared coding uses consecutive 1–5 categories. The later correction below supersedes the initial decision to retain nonconsecutive source codes. Source wording and mapping evidence are retained.

#### WHOQOL BREF renaming

The Item_index sheet supplies a one-to-one mapping of 26 source variables to whoqol_bref_01 through whoqol_bref_26, exported in item_number order. Codebook_items uses the same corrected names. SAV uses WHOQOL_BREF where the index uses WHOQOL-BREF; this punctuation difference is handled explicitly without merging names. WHOQOL-BREF5_1 is item 10, energy; WHOQOL-BREF5_1.0 is item 15, mobility. The original CSV contains two columns literally named WHOQOL-BREF5_1; its question-text metadata distinguishes item 10 from item 15. R disambiguates the second CSV occurrence as WHOQOL-BREF5_1.1, which is explicitly aligned to SAV WHOQOL_BREF5_1.0. All 26 mappings are unique. No reverse-scoring flags from the index are applied.

#### Wording and codebook discrepancies

WHOQOL-BREF item 11 reads “Kun je je accepteert uiterlijk accepteren?” in the index, Codebook_items, the screening SAV variable label and the original CSV question-text row. The English wording is “Are you able to accept your bodily appearance?” The apparent Dutch error therefore predates this preparation and is not introduced by the renaming. At the researcher request, the Dutch wording is corrected to Kun je je uiterlijk accepteren? in Codebook_items and the JSON. The original exported wording is recorded here for provenance. This editorial correction changes no response and does not imply that respondents saw the corrected version. No standalone administered questionnaire form or relevant Qualtrics QSF was located; the exported question text is the available evidence of administered wording.

The WHOQOL codebook currently describes a generic Strongly disagree to Strongly agree scale. The source instead has item-specific response labels, such as quality, satisfaction, extent and frequency. JSON Levels follow those source labels. Item 02 uses storage codes 1, 2, 4, 5, 6; item 26 uses 1, 4, 5, 6, 7. These are retained, not changed to 1–5. The codebook needs a later correction to describe actual storage coding; no score recoding is performed here.

### WHOQOL response coding corrections

The researcher verified errors in the Qualtrics response coding. WHOQOL-BREF item 02 is corrected from old SPSS codes 1, 2, 4, 5, 6 to response categories 1, 2, 3, 4, 5. Item 26 is corrected from old SPSS codes 1, 4, 5, 6, 7 to response categories 1, 2, 3, 4, 5. These are one-to-one encoding corrections that preserve the selected answers and their original direction. No reverse scoring, sums, means or derived scores are applied. Missing values remain n/a. Raw source files are unchanged. The TSV, JSON and Codebook_items now describe the corrected 1–5 response coding. Earlier notes about retaining nonconsecutive storage codes are superseded. Corrections must not be reapplied to a fresh Qualtrics export that already uses corrected values. No claim is made that Qualtrics itself was changed by this local-file update. Changed nonmissing cells: item 02 310; item 26 333. All participant IDs, row order and other item responses are unchanged.

### Self Construal Scale

Current metadata follows the item codebook labels, as requested by the researcher. The earlier discrepancy is retained below. The scoring script uses two 15-item means and applies no reverse scoring; the previous claim that several items were reversed is not part of the current workflow.

The SCS codebook gives named agreement categories for all seven points, while the source labels name only endpoints and the neutral point; the intermediate labels are simply 2, 3, 5 and 6. JSON retains the source-supported labels. Whether the expanded intermediate wording was shown to respondents cannot be established from the available exports and should be reviewed before changing the codebook.

### Autism Quotient

Current item files preserve 1–4 responses; binary scoring and reversals occur only in the analysis script. The following historical record includes earlier combined scored exports and earlier sample descriptions.

### AQ cleaning, scoring and verification

#### Data included

The combined AQ file contains 351 unique participants, with 50 dichotomized

items, one total score and five subscales, plus recruitment cohort and laboratory

study-completion status. It is one TSV with one JSON describing all 59 columns.

| Population | Retained participants | Complete AQ | No AQ responses |

|---|---:|---:|---:|

| Original laboratory recruitment | 90 | 90 | 0 |

| Later questionnaire-only recruitment | 261 | 255 | 6 |

| Combined | 351 | 345 | 6 |

The researcher confirmed that the later questionnaire-only cohort was recruited

after laboratory recruitment closed and does not overlap with the original

cohort. UTM IDs were assigned when people were contacted for laboratory

participation; numeric IDs belong to the questionnaire-only recruitment system.

This nonoverlap is researcher-provided information, not inferred from ID formats.

#### Additional-cohort cleaning and repeated responses

The source is the cumulative AUT-NL-Social_Wellbeing_2026-06-29.sav file. The

batch named AUT-NL-Social_Wellbeing_June 29, 2026_03.37.sav was appended to earlier

data by the pre-existing questionnaire-only script. The cumulative file has 388

records. One completed record lacks a participant ID and is excluded by explicit

researcher instruction. Its answers are not included in the shared dataset.

According to the researcher, issues with automatic credit assignment caused some

participants to complete the questionnaire more than once. Participants received

additional credits for their extra effort. These records represent repeated

attempts rather than distinct participants or planned repeated measurements.

For each nonblank numeric ID:

1. Count populated responses across all 132 substantive questionnaire fields:

   30 SCS, 50 AQ, 26 CAT-Q and 26 WHOQOL fields. Administrative fields, free-text

   group labels and demographics do not increase completeness. Missing and blank

   values do not count as responses.

2. Keep the record with the highest count. No responses are combined across attempts.

3. If counts tie, retain the earliest StartDate (the first attempt).

4. If dates tie, use the earlier source-file row. Missing dates would sort after

   recorded dates; none are missing in this source.

Of 387 identified records, 261 participants remain and 126 surplus records are

removed. There are 85 IDs with repeated records; the previously mentioned 38

were specifically IDs with multiple complete but differing AQ responses, not

all repeated IDs. The source also has 18 repeated nonblank ResponseId records,

so the 126 surplus records must not be interpreted as 126 distinct extra survey

submissions. The same participant-selection rule handles both cases.

The retained record is selected across the whole questionnaire, providing a

consistent basis for later CAT-Q, SCS and WHOQOL processing. This update scores

and exports AQ only. The six retained participants without AQ responses remain

in the combined file with missing AQ items and scores, not zero scores.

AQ_response_selection.tsv records the selected source row, number of source

records, completeness and tie count per questionnaire-only participant.

AQ_sample_flow.tsv records the aggregate inclusion and exclusion counts.

The reproducible implementation is prepare_expanded_AQ.R.

#### Historical cleaning steps

The preprocessing script combined a March 2026 SPSS screening export with an

October 2025 CSV export. The CSV contained two metadata rows, which were removed.

Administrative fields were removed from the CSV, its column names were assigned

from the SPSS export by position, and both exports were converted to character

data before appending. ExternalReference was renamed to subject_id, and

column names were converted to lowercase.

The script excluded six specified identifiers associated with erroneous or

replaced survey links. In the available combined exports, this removed two rows:

103 rows became 101. Participants with a recorded progress value other than 100

were then removed, leaving 90. The exclusion operated by participant identifier.

The positional column-renaming step is fragile: the incoming column-name vectors

are not identical. The present AQ output was nevertheless reproduced exactly.

Future imports should use an explicitly verified column mapping. No general

preprocessing changes for other questionnaires were made during this AQ review.

#### Response coding and scoring

The original response categories are:

| Category | Meaning |

|---|---|

| 1 | Definitely agree |

| 2 | Slightly agree |

| 3 | Slightly disagree |

| 4 | Definitely disagree |

In the SPSS export, category 1 is stored numerically as 6 for all 50 AQ items.

The CSV uses strings beginning with the response category. The original script

takes the first character, replaces 6 with 1 and converts the result to numeric.

The correction 6 → 1 is therefore supported by the source value labels.

Items 2, 4, 5, 6, 7, 9, 12, 13, 16, 18, 19, 20, 21, 22, 23, 26, 33, 35, 39,

41, 42, 43, 45 and 46 are reverse-scored (1 ↔ 4, 2 ↔ 3). After this alignment,

1–2 become 0 and 3–4 become 1. A value of 1 indicates higher autistic-trait

endorsement. Other values become missing. The shared items are these scored

binary values, not the original four response categories.

| Score | Item numbers | Possible range |

|---|---|---|

| aq_sum | 1–50 | 0–50 |

| aq_social | 1, 11, 13, 15, 22, 36, 44, 45, 47, 48 | 0–10 |

| aq_att_switch | 2, 4, 10, 16, 25, 32, 34, 37, 43, 46 | 0–10 |

| aq_detail | 5, 6, 9, 12, 19, 23, 28, 29, 30, 49 | 0–10 |

| aq_communication | 7, 17, 18, 26, 27, 31, 33, 35, 38, 39 | 0–10 |

| aq_imagination | 3, 8, 14, 20, 21, 24, 40, 41, 42, 50 | 0–10 |

The original laboratory-recruitment script used sums with na.rm = TRUE,

without prorating or a minimum answered-item threshold. Every original AQ item

is observed, so its 90 participants' stored scores are preserved exactly.

In the added cohort, retained AQ responses are either fully observed or entirely

missing. Entirely missing AQ item sets yield missing scores. No partial-item

scoring rule is introduced: the new preprocessing stops for explicit review if

a future source contains a retained partially completed AQ item set.

#### Conversion and codebook

Laboratory-recruitment subject_id becomes subject_id with the prefix

sub-: utm003 becomes sub-utm003. Questionnaire-only numeric IDs receive

sub-qonly, keeping both identifier systems distinct. The original 90 records

come first, followed by the new cohort in numeric-ID order. Missing values are

written n/a.

The JSON documents all 59 columns, including bilingual item text, scoring, cohort

and study completion. study_complete = not_applicable identifies questionnaire-

only participants and must not be interpreted as laboratory dropout. The separate

sample-status lookup from the previous version is obsolete: its information is

now included directly in the combined AQ TSV/JSON pair.

The central codebook's AQ tab is updated to match the combined file. Other

questionnaire content and formatting are preserved. Raw source files and the

original 90-person .txt file are retained as historical inputs.

#### Descriptive analyses

The combined AQ TSV is the sole input for the descriptive analysis. It reports

the full sample, laboratory-recruitment cohort, questionnaire-only cohort and

the original laboratory-completed subset (47 people). Every table and the

score-distribution figure are regenerated from the combined data.

Descriptives report available-score N and missing scores separately. Means,

sample SDs and reliability use available data: the full population is 351, while

345 participants contribute AQ scores. The six participants with no AQ responses

remain visible in sample counts and missingness outputs.

Raw Cronbach's alpha uses the predefined scored items without automatic item

reversal and complete-item cases per scale. Type-3 skewness and excess kurtosis

are defined explicitly in the script. The original 90-person and 47-person

subset results are retained as separately labelled analyses, not pooled into

questionnaire-only completion status.

The base-R analysis regenerates TSV tables and a figure without Java or psych.

The Excel result workbook is a readable snapshot of those tables. It is not

automatically regenerated by the R script.

#### Verification results

- Original raw-data audit reproduced all 4,500 original scored AQ items and 540 scores.

- Expansion preserves every original item and score exactly.

- Independently checked all 261 retained questionnaire-only source rows against

  maximum completeness, earliest date and source-row tie-breaking.

- Verified all 13,050 added AQ item cells, including 300 missing cells, directly

  against original response codes and the item scoring key.

- Combined IDs are unique; the one response without an ID is excluded.

- Re-executed the descriptive R Markdown calculation chunks from the combined TSV.

- Full-sample AQ total: N = 345, missing = 6, mean = 18.61, SD = 8.38,

  observed range = 4–44, raw alpha = 0.8694.

- Source cumulative SPSS MD5: 9ef15941e3840ab0c4c30b399cb4813b.

R Markdown-to-Word rendering remains untested because rmarkdown and knitr

are not installed in the available R environment. Its calculation chunks and

the generated tables/figure are executed directly using run_AQ_descriptives.R.

The original historical append script is retained; the reproducible expanded

preprocessing starts from the existing cumulative export.

#### Sharing in BIDS

These are questionnaire components prepared for integration into BIDS, not a

standalone validated BIDS dataset. In the eventual repository, put questionnaire

TSV/JSON pairs in phenotype/ and ensure their participant identifiers match

participants.tsv. Repository-level metadata and final paths must be set when

the repository is assembled. The analysis currently uses the local project

layout requested for this review.

Sources: UTM_Questionnaire1_processing.Rmd,

AUT-NL-screening_2026-03-24.sav,

AUT-NL-screening_October 6, 2025_08.12.csv,

AUT-NL_AQ.txt, AUT-NL_Demographics_Info.txt, and

UTM_Questionnaire_Codebook_20260617.xlsx,

AUT-NL-Social_Wellbeing_2026-06-29.sav, and the researcher's clarification about cohort nonoverlap and credit-related repeat submissions.

Method references: [AQ publication](https://doi.org/10.1023/A:1005653411471),

[BIDS phenotype files](https://bids-specification.readthedocs.io/en/stable/modality-agnostic-files/phenotypic-and-assessment-data.html),

[psych alpha](https://www.personality-project.org/r/psych/help/alpha.html).

### Camouflaging Autistic Traits Questionnaire

The current standard 25-item mapping is recorded first. The earlier processing review is retained as historical context; its 26-field and prior-score descriptions do not define the current item file.

#### CAT-Q item mapping

Codebook_items now names the 25 standard items cat_q_1 through cat_q_25. They map to source CAT_Q_2 through CAT_Q_26 respectively. The researcher confirmed that item numbers in the labels, rather than the erroneous source column suffixes, define the 25 items. The complete label-number sequence 1 through 25 was verified exactly once across source CAT_Q_2 through CAT_Q_26. Source CAT_Q_1 is labelled only 2 without numbered question text and is not exported as a CAT-Q item. It remains in the raw sources. English wording is used in both AQ and CAT-Q JSON entries. Responses keep their original direction; later scoring must use the new standard-item mapping rather than the previous 26-column export.

### CAT-Q processing review   3 October 2026

#### Scope and retained sample

The combined AUT-NL_CATQ.tsv and matching JSON contain 351 unique participants:

90 laboratory-recruitment participants and 261 later questionnaire-only participants.

The researcher confirmed that the cohorts do not overlap. Laboratory IDs use

sub-utm and questionnaire-only IDs use sub-qonly, consistently with AQ. The 47

laboratory completers are a subset of the original 90, not an additional cohort.

All 90 laboratory participants have complete standard CAT-Q responses. Among

261 questionnaire-only participants, 251 have all 25 items, 4 have partial

responses, and 6 have none. All retained participants and available answers remain.

#### Source selection and repeated responses

The original source is Data/Intermediate/Questionnaires/AUT-NL_CATQ.txt. Its

item responses are preserved; its previously calculated scores are superseded.

The later source is the cumulative AQ_Masking_SCS_QoL/Data/

AUT-NL-Social_Wellbeing_2026-06-29.sav, which includes the June 29 batch.

Its MD5 is 9ef15941e3840ab0c4c30b399cb4813b.

Of 388 source records, one without a participant ID is excluded, as requested.

The remaining 387 records represent 261 IDs; 126 surplus records across 85

repeated IDs are removed. For each ID, retain the record with the most populated

values across the same 132 exported fields used in AQ selection (30 SCS, 50 AQ,

26 CAT-Q export fields and 26 WHOQOL fields). Ties use earliest StartDate,

then original source-row order. Answers are never combined across attempts.

The selection is checked against AQ_response_selection.tsv and is identical.

The CAT-Q review establishes that one of those 132 fields is an extra survey

row rather than a substantive item. The historical ranking is retained to keep

the agreed response selection consistent across questionnaires. It should be

described as 132 exported fields, not 132 substantive questionnaire items.

The extra field contributes to that historical completeness ranking but never

to CAT-Q scores or reliability. No participant selection was silently changed.

According to the researcher, automatic credit-assignment problems led participants

to complete the questionnaire multiple times; they received extra credits for

their effort. The 38 IDs discussed earlier were the subset with differing complete

AQ responses, not the total number of repeated IDs. There are also 18 repeated

nonblank ResponseIds; the 126 removed records are not necessarily distinct submissions.

#### Historical laboratory cleaning

UTM_Questionnaire1_processing.Rmd combined the cumulative March 24 screening

SPSS export with the October 6, 2025 CSV, aligned columns, removed CSV metadata

rows and specified erroneous IDs, and removed IDs with incomplete survey progress.

It extracted numeric response categories and exported 90 participants. The current

review keeps that participant set and verifies its 26 response fields against

those sources. It does not rerun exclusions for other questionnaires.

#### Item mapping and corrected scoring

The validated CAT-Q has 25 items (Hull et al., 2019). In these surveys,

CAT_Q_1 is an extra row labelled “2”, without a substantive CAT-Q statement.

CAT_Q_2 through CAT_Q_26 correspond to standard items 1 through 25.

This mapping is present in the laboratory SPSS labels and all five available

untruncated questionnaire-only batch dictionaries. The cumulative later export

truncates its long labels before the item text, so the batch labels were checked.

The TSV retains cat_q_1 through cat_q_26 as original numeric responses.

Separately, catq_item_1 through catq_item_25 contain the correctly mapped,

scored items. Standard items 3, 12, 19, 22 and 24 are reversed using 8 - response.

All other scored items equal the corresponding source response.

Compensation: items 1, 4, 5, 8, 11, 14, 17, 20, 23 (range 9–63).

Masking: items 2, 6, 9, 12, 15, 18, 21, 24 (range 8–56).

Assimilation: items 3, 7, 10, 13, 16, 19, 22, 25 (range 8–56).

Total: all 25 standard scored items (range 25–175).

The earlier laboratory script summed 26 export columns, used unshifted subscale

indices, and did not reverse the five items. The later exploratory script also

used provisional subscale assignments. These scores must not be interpreted as

validated CAT-Q scores. CATQ_historical_score_comparison.tsv preserves the original

laboratory scores alongside corrected scores for traceability; original TXT and

raw exports remain untouched.

#### Missing responses and statistics

A total or subscale score requires every item in that score; otherwise it is n/a.

No missing response is replaced with zero, and no imputation or prorating occurs.

The four partial questionnaires have missing Compensation items; their complete

Masking and Assimilation subscales remain usable. Thus total and Compensation

have n = 341, whereas Masking and Assimilation have n = 345 in the combined sample.

The combined total mean is 89.01 (SD 23.46), with raw Cronbach’s alpha .916.

The readable R Markdown uses AUT-NL_CATQ.tsv as its sole data input. It checks

IDs, value ranges and stored scores, then describes the combined sample, each

cohort and the laboratory-completion subset. SD uses n - 1. Skewness and excess

kurtosis use type-3 definitions. Alpha uses the correctly scored item matrix,

complete cases within each scale, and no automatic key changes. The total/subscale

sum is never included as an extra reliability item.

#### Reproduction and outputs

From the project root:

r

Shell commands, with Rscript available on PATH

Rscript Script/R/Preprocessing/prepare_expanded_CATQ.R .

Rscript Script/R/Descriptives/run_CATQ_descriptives.R .


The cleaning script requires the standard R foreign package and the existing AQ

selection audit. The descriptive runner executes the R Markdown chunks without

requiring knitr. Knitting a Word report additionally requires rmarkdown, knitr

and Pandoc. All calculation chunks were executed; a knitted report was not produced.

TSV tables are in Output/Tables/CATQ and figures in Output/Figures/CATQ. The Excel

workbook is a formatted snapshot of the TSV tables and should be refreshed after

rerunning analyses on changed data. Legacy root-level CAT-Q table and compensation

PDF copies are refreshed to match. The updated project documentation is dated

2026-10-03 and preserves the preceding AQ review.

The TSV/JSON use BIDS-style participant identifiers and metadata. This review

does not create or validate a complete BIDS dataset or publish files to GitHub.

Source for the standard measure and scoring:

Hull et al. (2019), https://doi.org/10.1007/s10803-018-3792-6.

Item wording is retained from the existing project codebook; Dutch wording has

not been independently retranslated or psychometrically validated in this review.

## 4.2.2 Interaction specific self report measures

### 4.2.2.1 Subjective Closeness Index

### SCI laboratory questionnaire review 14 October 2026

#### SCI source and item preparation

SCI was collected immediately after the laboratory interaction in AUT-NL-SVS1_March 24, 2026_03.21.sav, not in the exit questionnaire. The earlier AUT-NL_social_interaction_variables.txt combined records from both questionnaires. SCI_1_1 and SCI_2_1 were renamed sci_1 and sci_2. Original integer responses 1–7 were retained with no reversal or score calculation in the item file. English/Dutch wording and endpoints were checked against AUT-NL-SVS1_Qualtrics_Export.qsf. The administered grammatical omission in Dutch item 2 was retained verbatim.

#### Participant identifiers and duplicate selection

Four test records were excluded from the 47-row raw SVS1 export. Identifier case and whitespace were standardised, the documented utm601→utm054 and utm602→utm114 mapping was retained in the preparation code, and the sub- prefix was added. All 40 unique remaining source participants match laboratory_completed participants in batch 2025 in participants.tsv. No questionnaire-only rows were created.

#### Confirmed utm032 correction

On 14 October 2026, the researcher explicitly confirmed the response submitted on 13 January 2026 as the true response for utm032. Retained source row 31: StartDate 2026-01-13 04:39:16; EndDate 2026-01-13 04:56:36; SCI=(2, 5). Excluded source row 32: StartDate 2026-01-13 04:36:44; EndDate 2026-01-14 06:39:32; SCI=(2, 2). Both were marked complete and contained IOS and all nine subsequent state-masking responses. Partner utm184 submitted SVS1 on 13 January; both partners have lab_date 2026-01-13. Timestamps are reported as exported without timezone adjustment. This decision selects the 13 January source record; later processing of other SVS1 measures must use the same confirmed record rather than mix entries. Those other measures have not been reprocessed here.

#### Other repeated records

For utm316, the SCI response (1, 2) was retained and the attempt with both SCI answers missing was excluded. For utm494, both SCI records were (2, 2); the first submitted record was retained. The first-submitted rule applies among nonempty SCI responses, with original row order as a tie-breaker. Unreviewed conflicting duplicate responses cause the preparation script to stop. The original raw and intermediate files remain unchanged. The response-selection audit records every non-test source row and its disposition.

#### SCI outputs and analysis

The item TSV contains 40 unique laboratory participants: 38 have both SCI answers and two have neither. The earlier figure of 40 complete responses counted duplicate rows rather than unique respondents. The analysis starts from all 54 laboratory-completed participants in batch 2025, separately identifies 14 participants without an SCI item row, and excludes questionnaire-only participants from all denominators. The mean requires both original items; missing data remain missing. The script reports item/composite descriptives, Pearson correlation, Spearman–Brown reliability and raw alpha, plus histograms and Q–Q plots. Skewness and excess kurtosis use type-2 adjustments. Conventional correlation P/CI are labelled unadjusted for dyad dependence. Final tables are in results/tables/SCI, figures in results/figures/SCI, and scores in derivatives/Questionnaire scores/sci_scores.tsv. JSON contains labels/coding only; processing details remain here.

### 4.2.2.2 Inclusion of Other in the Self Scale

### IOS laboratory questionnaire review 14 October 2026

#### Source and response coding

IOS is stored as Connectedness__1 in AUT-NL-SVS1_March 24, 2026_03.21.sav. The Qualtrics QSF contains the pictorial instructions in IOS_1 (QID816), referencing a graphic and seven numbered pairs of circles, followed by the response question Connectedness (QID825), How well are you connected? / Hoe goed ben je verbonden? Codes 1–7 are preserved as diagram numbers. The binary image is referenced in the QSF rather than embedded; no replacement image or invented verbal response categories were added.

#### Record selection and missingness

The IOS item file uses exactly the 40 retained SVS1 source records in sci_response_selection.tsv, including the researcher-confirmed 13 January record for utm032. No separate IOS-driven duplicate selection was performed. The 13 January decision also governs subsequent SVS1 measures. All 40 IDs match laboratory_completed participants in batch 2025. There are 21 observed IOS responses and 19 missing responses among these rows; another 14 laboratory-completed participants have no retained SVS1 row. The researcher confirmed on 14 October 2026 that substantial IOS missingness resulted from human error during administration. No missing response was filled, and questionnaire-only participants are excluded from missing-data denominators. The previous manuscript count of 40 IOS respondents and maximum of 5 are inconsistent with the verified source data.

#### Analysis and outputs

The single IOS response is used unchanged, with no reverse scoring or composite calculation. The separate ios_score is an explicit identity copy. Cronbach alpha and Spearman–Brown reliability are not applicable to a single item. Descriptives, seven-category frequencies and plots use observed responses. Pearson and Spearman associations use the same 21 participants with IOS and both SCI items. The SCI mean is recalculated from sci_items.tsv inside the IOS script. P values and Pearson confidence intervals are conventional and unadjusted for dyad dependence. SD uses n−1; adjusted skewness and excess kurtosis use type-2 formulas. Results describe the observed-response subset and should not be assumed representative of all laboratory participants.

### 4.2.2.3 Social Interaction Evaluation Measure

### SIEM laboratory questionnaire review 16 October 2026

#### Source and coding

SIEM is taken from AUT-NL-Exit Questionnaire_March 24, 2026_03.35.sav. One test record is excluded, leaving 46 unique identified records. IDs are lowercased, the confirmed utm601→utm054 and utm602→utm114 corrections applied, and sub- prefixes added. All IDs match laboratory_completed participants in batch 2025. The source contains one record per identified participant; the SVS1 duplicate selection for SCI/IOS does not apply to this separate exit export. Eight of the 54 laboratory-completed participants have no exit record. Raw files are unchanged.

#### Item preparation

All seven specified source names are preserved. SIEM1_1 has a documented Qualtrics coding error: the Meaningful endpoint was stored as 10 instead of 8. One non-test response is corrected to 8, following the earlier preprocessing script. Other responses retain original coding. The JSON contains only labels and codes. Initiation and influence are not reversed in the item file: 1 denotes self and 8 denotes other. Their analysis-only reversal is 9 minus response. Conflict is not reversed. English item labels and Dutch labels follow the supplied item list and source metadata. The original legacy Excel codebook could not be reopened during this review because access was denied; source labels and existing preprocessing code provided the coding evidence.

#### Staged exploratory analysis

The researcher explicitly chose reproduction and checking of the existing path: seven-item descriptives; six items after excluding conflict; five after excluding influence; four after excluding initiation. Exclusions are transparent planned stages rather than an automated selection algorithm. The script reports floor frequencies, complete-case N, all pair correlations, overall/item KMO, Bartlett tests, parallel analysis, ML loadings, communalities, uniquenesses, model fit and factor-score adequacy. Parallel analysis uses 1,000 iterations, seed 20251016, Pearson correlations and the 95th-percentile criterion; mean reference eigenvalues and 95th percentiles are separately named. Initiation and influence are self-oriented in the analysis; the source coding remains intact.

#### Composite and interpretation

The provisional composite includes four items, not five: SIEM1_1, SIEM23_1, SIEM23_2 and SIEM4_1. The mean requires all four; missing remains n/a. No constituent item is reversed. Raw alpha uses those four items without automatic key changes. The final scale is study-specific and exploratory, not a standard validated SIEM total. Fit after same-sample selection is not independent validation. Conventional fit P values and confidence intervals do not adjust for dyadic dependence. No comfort item was administered among these seven, so it was removed from the manuscript description. Factor-score adequacy is distinct from reliability of the mean score.

#### Outputs and verification

The annotated R Markdown reads item data and participants.tsv, performs all analysis recodes internally and writes separate scores, TSV/Excel tables and figures. Missingness is counted only among laboratory-completed participants in the selected batch. Descriptive moments use type-2 adjusted skewness/excess kurtosis and sample SD. The old 48-person count is not reused; the verified raw export has 46 unique non-test participants. Source and intermediate files are unchanged. Full knitting and Word layout were not tested; the calculation chunks were executed and Excel outputs were checked.

### 4.2.2.4 Interaction Affiliation and Rapport

### Interaction Affiliation and Rapport review 16 October 2026

#### Source and participant selection

Source: AUT-NL-Exit Questionnaire_March 24, 2026_03.35.sav. Exclude one test record; retain all 46 unique identified records. Normalize IDs and apply the confirmed utm601→utm054 and utm602→utm114 mapping where present. All 46 match laboratory_completed participants in batch 2025 and have all 13 IAR responses. Eight of 54 laboratory-completed participants have no exit record. Questionnaire-only participants are not eligible. This exit export has no duplicate identified records; the separate SVS1 January 13 selection does not apply here. The raw and intermediate files are unchanged.

#### Confirmed coding correction

On 16 October 2026 the researcher checked the administered questionnaire and confirmed that partner2_1 through partner2_7 used five categories, not six. SPSS stored labelled categories 1–5 under codes 2–6. Subtract one from every nonmissing partner2 response: 2→1, 3→2, 4→3, 5→4, 6→5. All 322 non-test partner2 responses are corrected. partner1_1 through partner1_6 remain unchanged on 1–5. TSV, JSON and item codebook now agree. JSON contains only item labels and coding. This preparation correction is not repeated in the analysis.

#### Analysis-only reversal

Only partner2_7 is reverse-scored, using 6 minus the corrected 1–5 response. Thus 1→5, 2→4, 3→3, 4→2, 5→1. The item file preserves the original awkwardness direction and wording. The initial 11-item EFA retains that direction to reproduce the earlier negative loading; the 10- and 9-item EFAs and Interaction Quality mean use the reversed direction.

#### Staged exploration and interpretation

Describe all 13 items; exclude friendliness and similar values to form 11; set friendship aside to form 10; set behavioural self-consistency aside to form nine. Reproduce the prior exploratory path while displaying updated frequencies, correlations, KMO/MSA, Bartlett tests, parallel analysis, ML oblimin models, residuals and rotation comparisons. Named removals are not automatic deletion rules. Similar values spans three categories, not two; some items span the full theoretical range. Standardisation does not correct non-normality. Final model boundary uniqueness is flagged, rather than interpreted as proof of validity. Pattern coefficients over one alone are not negative residual variances. Fit tests are unadjusted for dyadic dependence.

#### Scores and outputs

Interaction Quality: mean of partner1_1, partner1_2, partner1_4, partner1_5, partner1_6 and reversed partner2_7. Similarity: mean of partner2_3, partner2_4 and partner2_5. All constituent items required. Friendship (partner2_1) and self-consistency (partner2_6) are standalone corrected responses. All outputs range 1–5 and missing remains n/a. Raw alpha uses constituent items after explicit reversal; no alpha for single items. The R Markdown contains all scoring operations and exports separate scores, Excel/TSV tables and figures. The means are study-specific and provisional. Original instrument bibliographic provenance has not been established from supplied materials.

### 4.2.2.5 Self representation

### Self Representation review 16 October 2026

#### Source and selected records

Source: AUT-NL-SVS1_March 24, 2026_03.21.sav, items CAT_Q_NL_1–CAT_Q_NL_9. Apply exactly the retained source rows in sci_response_selection.tsv, preserving the established SCI/IOS selection. For utm032 retain the January 13 submission as confirmed by the researcher, not the January 14 submission. No separate item-by-item duplicate selection. Forty identified records remain; 37 contain all nine responses and three contain none. All are laboratory-completed participants in batch 2025. Fourteen of the 54 eligible laboratory participants have no selected source row. Questionnaire-only participants are outside the denominator. Raw and intermediate sources remain unchanged.

#### Item naming and coding

CAT_Q_NL_1–CAT_Q_NL_9 map in order to sr_1–sr_9. Original 1–7 response values and source English/Dutch wording are preserved in the TSV, JSON and item codebook. JSON contains labels and codes only. Awkward source English phrasing is retained in metadata; the manuscript makes minor grammatical corrections without changing item meaning. These are state-adapted CAT-Q items, including Masking and Assimilation content, not a validated state Masking scale.

#### Analysis scoring and exploratory path

Reverse sr_3, sr_4, sr_6 and sr_7 using 8 minus response only inside the R Markdown. Fit nine-item and seven-item ML models with oblimin rotation; the seven-item set omits eye contact and flow. Both remain standalone scores. Report all loadings, correlations, MSA/KMO, Bartlett tests, residuals, fit and parallel analysis. Parallel analysis uses 1,000 iterations, seed 20251016, 95th-percentile references. It indicates two factors for nine items and one for seven, so the proposed two-factor distinction remains provisional. One-factor fits are provided as sensitivity checks. A weakly defined factor is not called formally underidentified. No claim of a priori registration is made.

#### Derivative definitions

sr_internalized_strain_mean = mean of sr_1, reversed sr_3, reversed sr_7 and sr_9. sr_impression_management_mean = mean of sr_2, sr_5 and sr_8. sr_eye_contact_need = 8 - sr_4. sr_lack_conversational_flow = 8 - sr_6. All scores range 1–7; require all constituent items per mean, no imputation. Raw alpha uses the explicitly scored items with no automatic key reversal. Single items have no alpha. Fifty-four eligible participant rows are retained in the score file; 37 scores are available for each measure. Item selection and model evaluation use the same sample; inferential diagnostics are not dyad-adjusted.

## 4.2.3 Social Value Preferences across time

This heading preserves the order of the project document. No dedicated preparation section for this measure was present in the supplied cleaning notes. No cleaning decisions or new dataset are inferred here.

## 4.2.4 State experience and attitudinal measures

### State experience and autism perceptions 19 October 2026

#### Sources and retained records

Baseline: AUT-NL-BPM_stress_March 24, 2026_03.37.sav, ID_, stress_1; 42 identified non-test records, all answered. Immediate post-interaction: AUT-NL-SVS1_March 24, 2026_03.21.sav, ExternalReference.0, stress_1; exactly the 40 retained source rows in sci_response_selection.tsv, with 38 answers. For utm032 retain the January 13 submission, as confirmed by the researcher, not January 14. Exit: AUT-NL-Exit Questionnaire_March 24, 2026_03.35.sav, id; 46 identified non-test records, no duplicate IDs. All selected records belong to laboratory-completed participants in batch 2025. Normalize IDs consistently, including utm601 → utm054 and utm602 → utm114. Source selections and timestamps are recorded in state_attitudes_source_selection.tsv. Raw and intermediate sources remain unchanged.

#### Stress response scales and correction

The researcher confirmed BPM_Stress baseline and exit retrospective stress were administered on 1–7 scales, whereas SVS1 immediate post-interaction stress was administered on a 1–6 scale. The SVS1 Qualtrics export also contains six answer options. This difference was an administration error, not a missing seventh response in the export. Preserve these distinct scales; do not rescale responses or calculate raw pre/post differences. Retain the existing documented baseline correction 8 → 7 from UTM_SubjectiveStress_processing.Rmd (utm263). No reverse scoring. Item JSON and codebook show the actual prepared response codes.

#### Autism perception items

Exit autism1_4 → autism_id_partner_chance (0–100%; 45 answers); autism2_1 → autism_knowledge (1–7; 46 answers); autism3_1 → autism_befriend (1–10; 46 answers); autism1_text → autism_id_partner_text (14 nonempty answers). The researcher checked Qualtrics and confirmed every friendship choice 1–10 existed with identity coding: 1=1, 2=2, etc. Misleading SPSS value labels are corrected in JSON and codebook, without shifting the stored response values. The observed identified-participant values are 4–9. Free text is retained unchanged; empty answers are n/a.

#### Manual categories and missing data

All 14 nonempty exit responses uniquely match the researcher-coded text in Output/Tables/open_ended_autism.xlsx after whitespace normalization for matching only. Retain all seven existing binary assignments without new classification. The input autism_manual_coding.tsv stores participant IDs and category codes. Table 19 counts eye contact 7, verbal communication 6, interests 5, autism discussed 4, body language 4, stimming 4, and rapport 3, each divided by 14. One answered response has no assigned categories and remains in the denominator. Absent text is missing on every category, not zero.

#### Descriptive and derivative outputs

The denominator is the 54 laboratory-completed participants in batch 2025; questionnaire-only participants are excluded. Stress valid counts are 42, 38 and 46; numeric autism perception counts are 45, 46 and 46. Each numeric item is exported as an identity-copy single-item score. Manual categories are exported separately; no composite, reverse scoring, alpha, EFA or stress change score is calculated. Tables 17–18 use available responses, sample SD and adjusted type-2 skewness/excess kurtosis. R Markdown contains the calculations and exports; TSV and JSON item metadata contain only responses and labels/codes, with cleaning details confined to this document.

## Raw fNIRS organisation 23 October 2026

### Scope and preservation

All 3,230 files in Data/Raw/fNIRS were copied into the local GitHub staging directory. Source files were not moved, edited, filtered or deleted. Every copy is checked against the source with SHA-256. The complete old-to-new path mapping, file sizes and checksums are in documentation/Source_Selection/fnirs_file_mapping.tsv. Paths in its source column are relative to Data/Raw/fNIRS; destination paths are relative to the GitHub root.

### Recording placement and naming

The 231 existing individual SNIRF files are placed in dyad-<ID1><ID2>/sub-<ID>/nirs/sub-<ID>_task-<task>_run-<number>_nirs.snirf. The dyad IDs are sorted. The run number preserves the original acquisition suffix; it is not a count of rounds within the task. Task labels are normalised from the acquisition description: conversation, fingertapping, svs1, adjective, test and demonstration. Test and demonstration recordings are retained, not treated as study-task observations. No task selection or signal processing is performed here.

The additional dyad directory above sub is a project extension, not standard BIDS. SNIRF names follow the BIDS NIRS pattern, but this copying step does not establish full BIDS compliance. Required NIRS sidecars and channel metadata have not been generated by this step. Specification: https://bids-specification.readthedocs.io/en/stable/modality-specific-files/near-infrared-spectroscopy.html

### Other original formats and supporting files

The remaining device files are retained under sourcedata/fnirs, grouped by dyad, individual subject (or shared for combined acquisitions), and acquisition prefix. These include original NIRS, wavelength, configuration, description, probe, trigger, digitisation and ZIP files. They use the same acquisition prefix while retaining their original suffix and extension. File contents, including any embedded original names, are unchanged. Use the mapping table if vendor software requires restoration of original filenames. Original ZIP contents are untouched.

There are 11 individual acquisitions with a NIRS file but no SNIRF counterpart. These remain in sourcedata; they were not disguised as SNIRF by changing their extension. The five original inventory workbooks and one ungrouped source file are retained under sourcedata/fnirs/inventory. Shared acquisition files are preserved once, not duplicated into both subject directories. The LSL trigger files are available in this source archive and are traceable through the mapping table for the forthcoming label-extraction script.

### Identity exceptions

UTM601 and UTM602 are mapped to UTM054 and UTM114 respectively, following the existing fnirs_routing_log.xlsx. The source folder utm072-utm362 is placed under dyad-utm072utm263: the individual acquisition filenames identify UTM263. Original names remain recorded in the mapping table.

The initial folder-name discrepancy utm492 versus utm494 was resolved as a researcher-confirmed human naming error on 12 November 2026. Current shared folder and file names use utm494; see the demographics correction above for the audit trail.

### Absolute trigger times and confirmed restart selections 11 November 2026

The shared trigger tables are stored as one Excel workbook per existing subject folder, at dyad-<ID1><ID2>/sub-<ID>/events/sub-<ID>_triggers.xlsx. Each row contains subject_id, trigger_code, trigger_name, trigger_start_time, trigger_end_time, trigger_duration_s and task. Dates and times are absolute values calculated from the selected SNIRF MeasurementDate and MeasurementTime plus the stored trigger onset. No device-clock offset, timezone conversion or signal processing is applied. Workbook times retain milliseconds. Trigger tables describe the data; subsequent processing is the responsibility of data users.

Original NIRS trigger codes are retained: 9 for conversation rest onsets, 10 for Conversation1, 11 for Conversation2, and 12 for fingertapping onsets. The names distinguish repeated rest and tapping blocks. Tapping-break rows have trigger_code n/a because their timing is calculated from the tapping onset rather than represented by a separate recorded trigger. Conversation endpoints use the documented protocol durations of 120, 300, 60, 300 and 120 seconds; these are protocol-based endpoints, not independent end triggers. The researcher confirmed that each tapping round lasts 24 seconds and each intervening break lasts 3 seconds. There are four tapping rounds and three breaks. The 10-second duration stored with the NIRS markers is not used as the task-block duration.

The researcher approved both restart selections. For utm149 and utm355, retain the last four of eight fingertapping triggers. For utm178 and utm384, retain the last complete conversation sequence 9-10-9-11-9 and discard the earlier extra code-9 onset from the exported table. All original triggers remain unchanged in the SNIRF files.

The researcher confirmed NIRS times as authoritative for utm082, utm156 and utm032. For utm082, the first rest onset is 11 November 2025 at 13:46:45.661, whereas the legacy VU-AMS label says 12:46:45. For utm156, it is 7 November 2025 at 12:16:18.434, whereas the legacy label says 11:16:18. Both legacy files differ from NIRS by about one hour throughout; no cause is assumed. For utm032, retain the first rest trigger at 13 January 2026 at 11:42:24.436 rather than the legacy 12:01:24. The first conversation trigger is 12:03:27.356 and the remaining blocks agree with legacy labels within one second. The long gap after the initial rest is preserved, not filled or shifted. These three discrepancies are resolved for export by the explicit decision to use NIRS times; legacy source files are unchanged.

Coverage: 54 individual workbooks; 43 contain both paradigms, nine contain one paradigm and two contain headers only. No unavailable times are invented. Conversation timing is absent for utm006, utm009 and utm144. Fingertapping timing is absent for utm007, utm499, utm156, utm366, utm190 and utm286. Neither paradigm is available in the shared SNIRF set for utm373 and utm494. The former utm492 folder name was corrected to utm494 following researcher confirmation on 12 November 2026. Availability of VU-AMS data is separate from availability of NIRS trigger times.

The earlier per-subject .lbl exports and separate draft label documentation were archived outside the GitHub sharing folder when replaced by the per-subject Excel trigger tables. The export is not intended as a VU-DAMS-specific import file; no VU-DAMS testing is required. Raw SNIRF and VU-AMS files were not changed.


## fNIRS raw sharing scope and structural inspection 11 November 2026

On 11 November 2026, the researcher confirmed that the fNIRS sharing scope is selected raw recordings only; signal preprocessing and scientific analyses are deferred to individual papers. Direct read-only HDF5 inspection of the 98 selected SNIRF files found 95 files with one raw-DC data block (dataType 1, mV, 56 measurement columns, wavelengths 760 and 850 nm). Conversation files sub-utm006, sub-utm009 and sub-utm144 contain metadata only and no signal-data block. The researcher accepted these three recordings as missing signal data; no recovery is planned for this release. The original NIRS counterparts remain unchanged in Intermediate/Conversation. No signal repair, preprocessing, trigger reinterpretation or directory migration was performed. The codebook records these limitations; a complete validated BIDS release is not claimed. This supersedes any inference that a successful checksum copy established the validity of all 98 recordings.

## VU-AMS label export 23 November 2026

VU-DAMS label files were generated from the current individual trigger Excel tables, using absolute times and the condition mapping in code/vuams/label_codes.cfg. Codes 10-14 represent the five conversation blocks and 15-18 the four 24-second fingertapping rounds. The researcher confirmed that code 999 had been introduced because the first label was otherwise skipped. This workaround is preserved as a technical 60-second interval before the first available condition; it is not an observed event or analysis condition. Fractional seconds are truncated to the whole-second format of the supplied labels. Three-second tapping pauses are not exported because no condition is configured for them. Prior timing corrections and restart selections are inherited from the event tables. Fifty-two files are stored directly in derivatives/vuams/labels without individual subfolders, as requested; 46 include all four tapping rounds. No intervals are inferred for missing tasks. utm373 and utm494 have no label file because their event tables are empty. Labels have not been import-tested in VU-DAMS or checked against recording boundaries. No physiological signal data were changed. Original intermediate labels are retained.

## Legacy conversation events restored 23 November 2026

All 54 participant event workbooks and generated labels were checked against the 44 original conversation label files in Data/Intermediate/VU-AMS/icg_label, with legacy IDs utm601 and utm602 mapped to utm054 and utm114. The original event-generation workflow incorrectly required NIRS signal data before retaining task times and used legacy labels only for comparison. Missing NIRS data must not imply missing VU-AMS task timing. Five missing conversation/rest intervals for utm006 were restored from utm006_conversation_icg.lbl using the original absolute start and end times: Rest1 60 s, Conversation1 209 s, Rest2 60 s, Conversation2 300 s and Rest3 120 s. Existing NIRS-derived events, including the confirmed corrections for utm032, utm082 and utm156, were preserved. The restored rows have trigger_code n/a because no NIRS marker is asserted; the VU-DAMS export maps their condition names to codes 10-14. The technical code 999 remains before the earliest exported interval. All seven existing tapping/break rows for utm006 are unchanged. Only the utm006 output label changed; the other 51 labels did not. No matching original conversation labels were found for utm009, utm144, utm373 or utm494, so their missing conversation intervals remain missing. There are now 50 complete conversation timing sets; this does not change the 49 participants with conversation fNIRS signal data. Source files were not modified. Earlier timing-count snapshots precede this repair.

## Dyad-level event cross-check 25 November 2026

All 27 laboratory dyads were verified against reciprocal partner_id links in participants.tsv. Conversation and tapping event names, absolute start times and end times were compared across both partners. No paired existing event differed by more than two seconds at either boundary; existing individual values were retained without clock adjustment. Under the researcher-confirmed rule that task intervals apply to both partners, five missing conversation/rest intervals were copied from utm006 to utm144 and five from utm164 to utm009. The utm006 source includes the legacy label restoration documented on 23 November, so utm144 also retains the 60-second first rest and 209-second first conversation. Restored rows have trigger_code n/a because they are partner-derived task timing, not newly observed recipient NIRS markers. The label export uses condition names to assign VU-DAMS codes 10-14. All prior tapping and break events and the corrections for utm032, utm082 and utm156 are unchanged. Labels for utm009 and utm144 were regenerated with code 999 before the first available interval; the other 50 labels are byte-identical. No one-sided missing tapping events were found. Both partners in dyad utm373-utm494 still lack all task events. Conversation timing now covers 52 participants in 26 complete dyads; tapping timing covers 46 participants in 23 complete dyads. This repair does not change physiological signal availability or establish synchronization with the VU-AMS device clock. Raw recordings are unchanged. Earlier conclusions about unrecoverable events for utm009 and utm144 are superseded by this partner-based recovery.

## Separate epoch label files 25 November 2026

At the researcher's request, a separate set of 52 VU-DAMS label files was generated by splitting the current full-condition labels at 30-second intervals from each condition's start. Codes concatenate the original condition code and the epoch index (11: 111 through 119, then 1110). All original start/end boundaries and total condition durations were preserved. Short final intervals were retained rather than padded or discarded; tapping rounds remain 24 seconds. The utm006/utm144 first conversation therefore ends with a 29-second segment. Technical lead-in code 999 was copied unchanged. No original labels, event Excel files or raw signals were changed. The separate configuration is code/vuams/label_codes_epoch30s.cfg. Code mappings, source hashes and short intervals are recorded in derivatives/vuams/labels/epoch30s_provenance.json. These files have not been import-tested in VU-DAMS.
