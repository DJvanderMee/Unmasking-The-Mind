# VU-AMS task labels

This folder contains [task labels](labels/README.md) for the shared raw VU-AMS recordings. All participant label files are stored directly in `labels/`.

- Full-condition files end in `_conversation_fingertapping_icg.lbl`.
- The separate interval version ends in `_conversation_fingertapping_epoch30s_icg.lbl` and divides conditions into intervals of at most 30 seconds, retaining shorter final intervals.

Use the corresponding configuration and instructions in [code/vuams](../../code/vuams/README.md). Code 999 is retained as a technical lead-in. The [label guide](labels/README.md) describes timing sources, partner-based recovery, availability and provenance.

Raw `.7fs` recordings remain under `dyad-*/sub-*/vuams/`. This release provides raw recordings and task labels; the label-generation scripts do not preprocess physiological signals. File availability is not an assessment of signal quality.
