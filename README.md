Unmasking-The-Mind
This project combines questionnaire, behavioural, physiological and fNIRS data to investigate individual characteristics and social interaction. It includes a pilot study and a planned follow-up study.

The repository contains study data, documentation, processing tools and analysis code. Its organisation draws on BIDS conventions, with project-specific extensions for dyads, absolute event timings and native VU-AMS files. Full BIDS compliance is not claimed.
Repository structure
The pilot dataset, identified as batch 2025, is stored in pilot/. A separate dataset directory will be added for the follow-up study.
Location within pilot/	Contents
participants.tsv and participants.json	Participant characteristics, participation type and dyad membership
phenotype/	Questionnaire item responses and matching JSON labels and response codes
dyad-<IDs>/beh/	Original finger-tapping behavioural data in TSV/JSON format
dyad-<IDs>/sub-<ID>/nirs/	Unprocessed conversation and finger-tapping fNIRS recordings in SNIRF format
dyad-<IDs>/sub-<ID>/vuams/	Original full-session VU-AMS .7fs recordings
dyad-<IDs>/sub-<ID>/events/	Individual Excel files containing absolute task start times, end times and durations
documentation/	Project description, codebooks, cleaning notes, manuals and task materials
code/	Questionnaire analyses, supporting scripts, label configurations and the finger-tapping review app
derivatives/Questionnaire scores/	Calculated questionnaire scores, separate from item responses
derivatives/fingertapping/	Reviewed behavioural data and review checkpoints
derivatives/vuams/labels/	Full-condition and 30-second VU-DAMS labelfiles
results/	Questionnaire tables, figures and analytical outputs
data_availability.xlsx	Participant-level data availability overview
data_coverage_report.md	Aggregate completeness and missing-data report


Further datasets, processing workflows and paper-specific analyses will be added as they become available. Folder-specific READMEs provide detailed instructions.
Participant identifiers and data coverage
Participant-level tables use subject_id to link records. Join files by this identifier, not by row order. Batch, participation type and partner information are held in participants.tsv.

The pilot register contains 349 participants: 54 laboratory participants forming 27 dyads and 295 questionnaire-only participants. Laboratory measures are not expected for questionnaire-only participants.

Consult the [availability guide](pilot/data_availability_README.md), [participant overview](pilot/data_availability.xlsx) and [Data Coverage Report](pilot/data_coverage_report.md) before selecting an analysis sample. Each inventory describes its stated snapshot. File availability and response completeness do not establish signal quality or final analysable sample sizes.
Questionnaire items and scores
Each questionnaire or concept has a separate item-level TSV and matching JSON file in phenotype/.

Item files preserve response coding after documented corrections to questionnaire setup or export errors. They do not contain scoring reversals or calculated scale scores. JSON files provide concise item labels and response codes; detailed explanations and references are held in the codebooks.

The Excel codebooks in documentation/Codebooks/ distinguish:
- Item definitions: wording, response coding and questionnaire references.
- Derived variables: score definitions, subscales, reverse scoring and calculation rules.
- Behavioural data: finger-tapping variables.
- Physiological data: recording metadata and trigger definitions in codebook_phys.xlsx.
Questionnaire scoring is performed in the annotated scripts under code/. Calculated scores are saved separately in derivatives/Questionnaire scores/.
Cleaning documentation and reproducibility
The shared questionnaire files incorporate documented corrections, participant-ID mappings, duplicate-response selections and exclusions.

These decisions are recorded in documentation/Notes/cleaning_notes.docx and its Markdown counterpart. Raw questionnaire exports are not included in the shared repository.

Questionnaire analyses are reproducible from the prepared item files onward. Reconstructing earlier preparation steps may require private source files that are not distributed here.
Physiological recordings and task timings
The shared physiological recordings comprise unprocessed SNIRF files for fNIRS and native .7fs files for VU-AMS. Their presence does not establish signal quality or suitability for analysis.

Individual event workbooks contain absolute start and end times, durations, task names and trigger information. Timing sources, corrections and intervals recovered from confirmed dyad partners are documented in the cleaning notes.

VU-DAMS labelfiles are stored together in derivatives/vuams/labels/, with two versions per participant where timings are available:
- Full-condition labels, ending in _icg.lbl.
- Intervals of at most 30 seconds, ending in _epoch30s_icg.lbl.
Shorter intervals retain their actual duration, including the 24-second finger-tapping rounds. Technical code 999 is retained as an import lead-in and is not an analysis condition.

Use the corresponding configuration files in code/vuams/. These .lbl files and Excel event workbooks are project-specific timing formats, not standard BIDS events.tsv files.
Project description and analyses
The integrated project description is stored in documentation/UnmaskingTheMind_ProjectDocumentation.docx. It presents the research rationale, methods, data descriptions and analyses.

Annotated R Markdown files in code/ explain questionnaire scoring and descriptive analyses. Depending on the measure, outputs include descriptive statistics, reliability estimates, exploratory factor analyses and distribution plots.

Questionnaire tables and figures are stored in results/; calculated participant-level scores are stored in derivatives/Questionnaire scores/. The [code README](pilot/code/README.md) describes inputs, dependencies and execution instructions.
Finger-tapping review app
The Shiny app for reviewing finger-tapping data is available in code/fingertapping-review/.

Its README and manual explain local installation, inputs, review controls and output files. Original measurements remain separate from reviewed data and checkpoints in derivatives/fingertapping/.

The repository provides the app’s source code for local use. A hosted version may be added separately.
Planned additions
The repository will be extended with:
- The follow-up study dataset and supporting documentation.
- Additional acquisition and processing metadata.
- Paper-specific physiological and fNIRS workflows.
- Further analysis scripts and associated outputs.
Access, reuse and attribution are governed by the repository’s licence and accompanying documentation.

        
11:06 AM
