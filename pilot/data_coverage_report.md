# Unmasking the Mind pilot data coverage report

Snapshot: 2026-11-18. Pilot batch 2025. This report quantifies complete, partial and missing data in the shared repository. It uses the corrected participant register and the files present at the time of inspection; it does not estimate data held only in private source folders.

## At a glance

| Population | Participants | Dyads |
| --- | --- | --- |
| Registered participants | 349 | Not applicable |
| Laboratory-completed | 54 | 27 |
| Questionnaire-only | 295 | Not applicable |

All four trait questionnaires are fully answered for 341 of 349 participants; 347 have at least one observed trait response and 2 have none. Both fNIRS tasks and a full-session VU-AMS file are available for 40 laboratory participants, including 19 complete dyads. These are different completeness definitions and are not interchangeable.

The participant register contains 54 laboratory participants in 27 reciprocal dyads. Questionnaire-only participants are excluded from all laboratory missing-data denominators. The confirmed human-error corrections, including removal of the nonexistent utm004 entry and reclassification of utm336, are recorded in the cleaning notes. No data are imputed in this report.

## How completeness is defined

A questionnaire is complete when every specified item field is observed, partial when at least one but not all items are observed, and entirely missing when no item response is available. Entirely missing is separated into an existing all-missing row and no row in the file. This is response completeness, not a claim that a scale score is valid. A complete dyad has the required data for both registered partners; a partial dyad has data for one partner only. A dyad with neither partner represented has no coverage for that measure.

Blank values and n/a, NA, NaN, null and none are treated as missing, irrespective of case. Numeric zero is an observed value. Optional open-ended autism-perception text is reported separately and does not make the three numeric items incomplete. For physiology, availability means a nonempty SNIRF signal array or a nonempty native .7fs file; no signal-quality or cross-device synchronisation threshold has been applied.

## Trait questionnaire coverage

The denominator is all registered participants, including both laboratory and questionnaire-only participants. The four scales comprise 131 item fields in total (50 AQ, 25 CAT-Q, 26 WHOQOL-BREF and 30 SCS).

| Measure | Items | Complete / all participants | Partial | All-missing row | No row | Missing item fields |
| --- | --- | --- | --- | --- | --- | --- |
| AQ | 50 | 345 (98.9%) | 0 | 2 | 2 | 200 |
| CAT-Q | 25 | 341 (97.7%) | 4 | 2 | 2 | 104 |
| WHOQOL-BREF | 26 | 345 (98.9%) | 0 | 2 | 2 | 104 |
| SCS | 30 | 347 (99.4%) | 0 | 0 | 2 | 60 |

| Group | Measure | Eligible | Complete | Partial | Entirely missing |
| --- | --- | --- | --- | --- | --- |
| Laboratory | AQ | 54 | 52 | 0 | 2 |
| Laboratory | CAT-Q | 54 | 52 | 0 | 2 |
| Laboratory | WHOQOL-BREF | 54 | 52 | 0 | 2 |
| Laboratory | SCS | 54 | 52 | 0 | 2 |
| Questionnaire-only | AQ | 295 | 293 | 0 | 2 |
| Questionnaire-only | CAT-Q | 295 | 289 | 4 | 2 |
| Questionnaire-only | WHOQOL-BREF | 295 | 293 | 0 | 2 |
| Questionnaire-only | SCS | 295 | 295 | 0 | 0 |

| Combined trait coverage | All participants | Laboratory | Questionnaire-only |
| --- | --- | --- | --- |
| All four fully answered | 341 | 52 | 289 |
| Some trait responses, but not all four complete | 6 | 0 | 6 |
| No observed trait responses | 2 | 2 | 0 |

## Laboratory questionnaire coverage

These measures are evaluated only among the 54 laboratory participants. Complete means every listed item is answered; a row with no responses is not counted as an available questionnaire.

| Measure | Items | Complete | Partial | All-missing row | No row | Missing item fields |
| --- | --- | --- | --- | --- | --- | --- |
| SCI | 2 | 38 | 0 | 2 | 14 | 32 |
| IOS | 1 | 21 | 0 | 19 | 14 | 33 |
| SIEM | 7 | 46 | 0 | 0 | 8 | 56 |
| Affiliation and rapport | 13 | 46 | 0 | 0 | 8 | 104 |
| State self-representation | 9 | 37 | 0 | 3 | 14 | 153 |
| Stress (three occasions) | 3 | 37 | 9 | 0 | 8 | 36 |
| Autism perceptions (numeric items) | 3 | 45 | 1 | 0 | 8 | 25 |

Stress was measured on three separate occasions. Reporting each occasion avoids treating a participant with one stress response as having complete repeated measurements. Autism-perception numeric items are also shown separately.

| Item or occasion | Observed participants | Missing participants |
| --- | --- | --- |
| stress_baseline | 42 | 12 |
| stress_after_convo | 38 | 16 |
| stress_convo_retrospect | 46 | 8 |
| autism_id_partner_chance | 45 | 9 |
| autism_knowledge | 46 | 8 |
| autism_befriend | 46 | 8 |

The optional open-ended autism-perception item has 14 nonempty responses and 40 participants without text. These absent optional responses are not counted as incomplete numeric questionnaires.

## Physiological recordings

| Measurement / combination | Available participants | Missing required coverage | Complete dyads | One partner only | Neither partner |
| --- | --- | --- | --- | --- | --- |
| Conversation fNIRS | 49 (90.7%) | 5 | 24 | 1 | 2 |
| Finger-tapping fNIRS | 46 (85.2%) | 8 | 23 | 0 | 4 |
| Both fNIRS tasks | 43 (79.6%) | 11 | 21 | 1 | 5 |
| At least one fNIRS task | 52 (96.3%) | 2 | 26 | 0 | 1 |
| Full-session VU-AMS | 47 (87.0%) | 7 | 23 | 1 | 3 |
| Both fNIRS tasks and VU-AMS | 40 (74.1%) | 14 | 19 | 2 | 6 |

Combination rows overlap. For “both tasks”, missing required coverage includes having only one task. A full-session VU-AMS file is not evidence that each task window has usable physiological signal. The shared physiological data have not undergone signal preprocessing or quality assessment as part of this inventory.

| fNIRS task | Files present | Files with signal samples | Containers without signal samples | Participants without a file |
| --- | --- | --- | --- | --- |
| conversation | 52 | 49 | 3 | 2 |
| fingertapping | 46 | 46 | 0 | 8 |

| Unavailable physiological data | Participant IDs |
| --- | --- |
| Conversation: file absent | utm373, utm494 |
| Conversation: container has no signal data | utm006, utm009, utm144 |
| Finger tapping: file absent | utm007, utm156, utm190, utm286, utm366, utm373, utm494, utm499 |
| VU-AMS: file absent | utm007, utm082, utm149, utm355, utm373, utm494, utm499 |

## Behavioural and trigger coverage

| Data | Dyads with rows | Dyads without data | Dyads with all four rounds represented | Participants represented |
| --- | --- | --- | --- | --- |
| Original finger-tapping logs | 25 | 2 | 25 | 50 |
| Reviewed finger-tapping tables | 25 | 2 | 25 | 50 |

Behavioural files describe dyads and are counted once per pair. For original logs, four-round representation means that start markers for rounds 1–4 are present. For reviewed tables, it means that rows for each round are present; this does not imply that every tap has an observed partner response.

The reviewed tables contain 5,604 tap-position rows: 4,737 with both Z and M times observed and 867 with at least one of those times missing. These are row-level pairing counts, not an additional sample-size estimate or a new behavioural quality assessment.

Dyads without original finger-tapping logs: utm156–utm366; utm190–utm286.

| Timing component | Expected rows per person | Complete sets | Partial sets | No intervals | Complete dyads |
| --- | --- | --- | --- | --- | --- |
| Conversation intervals | 5 | 49 | 0 | 5 | 24 |
| Tapping rounds | 4 | 46 | 0 | 8 | 23 |
| Tapping breaks | 3 | 46 | 0 | 8 | 23 |

There are 54 per-person trigger workbooks, of which 2 contain headers only. Starts are absolute acquisition-clock times. Endpoints use documented protocol durations; tapping lasts 24 seconds with 3-second breaks. Breaks are calculated intervals, not separate recorded triggers. Approved restart selections and timing corrections are documented in the cleaning notes.

## Overlapping complete measurements

| Required combination (laboratory participants only) | Participants meeting all requirements | Participants missing at least one requirement | Complete dyads |
| --- | --- | --- | --- |
| All four trait questionnaires fully answered | 52 | 2 | 25 |
| All five interaction-specific measures fully answered | 21 | 33 | 10 |
| All listed laboratory questionnaire items answered | 21 | 33 | 10 |
| All four traits and all listed laboratory questionnaire items answered | 19 | 35 | 8 |
| Both fNIRS tasks and VU-AMS | 40 | 14 | 19 |
| All four traits plus both fNIRS tasks and VU-AMS | 38 | 16 | 17 |
| All listed questionnaires, both fNIRS tasks, VU-AMS and reviewed tapping with four rounds | 17 | 37 | 7 |

The five interaction-specific measures are SCI, IOS, SIEM, affiliation/rapport and state self-representation. “All listed laboratory questionnaire items” additionally requires all three stress occasions and the three numeric autism-perception items; optional text is excluded. These strict intersections describe coverage only. They are not recommended default analysis samples: each outcome should use its own justified eligibility, missing-data and quality-control rules.

## Existing score-file coverage

This table describes the score values currently stored, without recalculating them or validating their scoring. All-missing placeholder rows and absent rows are combined under “No values”. Complete means all non-ID score fields in that file are observed, not that every underlying questionnaire item was answered. Existing scientific summary tables and figures were not rerun during this availability audit.

| Score file stem | Eligible participants | Score fields | All fields present | Some fields present | No values |
| --- | --- | --- | --- | --- | --- |
| aq_scores | 349 | 6 | 345 | 0 | 4 |
| autism_perceptions_scores | 54 | 3 | 45 | 1 | 8 |
| autism_response_categories | 54 | 7 | 14 | 0 | 40 |
| catq_scores | 349 | 4 | 341 | 4 | 4 |
| iar_scores | 54 | 4 | 46 | 0 | 8 |
| ios_scores | 54 | 1 | 21 | 0 | 33 |
| sci_scores | 54 | 1 | 38 | 0 | 16 |
| scs_scores | 349 | 2 | 347 | 0 | 2 |
| siem_scores | 54 | 1 | 46 | 0 | 8 |
| sr_scores | 54 | 4 | 37 | 0 | 17 |
| stress_scores | 54 | 3 | 37 | 9 | 8 |
| who_qol_scores | 349 | 6 | 345 | 0 | 4 |

## What these counts do and do not establish

The report establishes which registered participants and dyads have files, responses, existing scores and overlapping measurements in the shared repository. It distinguishes entirely absent observations from partial questionnaires and empty physiological containers. It does not establish why an individual response is missing, whether missingness is random, whether a device clock is accurate, or whether physiological signals are usable. No missing response or recording is reconstructed. The final analysable sample must be established separately for each outcome after the relevant preprocessing and quality checks.

## Files and reproducibility

Per-person coverage is listed in data_availability.xlsx, with interpretation in data_availability_README.md. Variable and timing definitions are in documentation/Codebooks/codebook_phys.xlsx and the questionnaire codebooks. Preparation decisions are in documentation/Notes/cleaning_notes.md. This report can be regenerated with Python, h5py and openpyxl using: python code/build_data_coverage_report.py --root . --date 2026-11-18. Run from the pilot root. It reads the source tables and recording metadata and writes the coverage report, an HTML reading copy and aggregate supporting JSON; it does not alter source data.
