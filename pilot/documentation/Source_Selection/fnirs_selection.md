# Selected fNIRS sharing set

Selection updated on 11 November 2026 at the researcher's request. Only the approved Intermediate Conversation and Fingertapping recordings are shared, in the existing dyad/subject/nirs folders.

- Conversation: 52 SNIRF files. The three NIRS files for utm006, utm009 and utm144 have SNIRF counterparts; only SNIRF is included to keep one file per task and subject.
- Fingertapping: 405 filenames reduce to 48 byte-distinct subject-name groups. Within each name group all copies are byte-identical. The existing-name collision loop in SNIRF_file_organisation.ipynb creates _run suffixes without checking duplicate content; these suffixes do not identify task repetitions.
- Confirmed aliases utm601 → utm054 and utm602 → utm114 are also byte-identical to their corrected-name counterparts. The shared set therefore contains 46 unique subject-level fingertapping files. The unsuffixed, corrected-ID file is selected.
- Total: 98 files. No signal values, triggers, embedded metadata or acquisition dates are edited. Destination names omit run numbers because only one selected recording is shared per subject and task.
- The Intermediate sources remain intact. Previous dyad-level NIRS folders, the full sourcedata/fnirs collection and the previous fNIRS mapping are archived outside the GitHub folder. Other modalities and questionnaire data are unchanged.

The earlier raw-organisation section dated 23 October in the cleaning notes describes the previous sharing set and is superseded for file selection by this document. The current mapping lists sources relative to the project root and destinations relative to the GitHub folder.
