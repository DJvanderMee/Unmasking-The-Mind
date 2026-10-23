# Finger tapping review app — local use

Version 1.1.0. Run locally in R/RStudio, not on a hosted Shiny website.

```r
install.packages(c("shiny", "jsonlite"))
```

Open `app.R` and click **Run App**. Keep `R/engine.R` alongside it.

## Open and review

1. Enter your reviewer name and choose a writable **Work folder**. Progress is
   stored inside `review_progress`; keep this folder to resume later.
2. Set **Data folder** to the repository containing `dyad-*` folders, or a single
   dyad's `beh` folder. Click **Find recordings** and select the recording.
   The original CSV format is also supported. TSV input requires its matching
   JSON with column definitions and `time.Units` equal to `s`.
3. Existing reviews for this recording appear automatically, showing their
   reviewer and save time. Choose **Resume selected dyad review**. Alternatively,
   **Start a separate review** creates a new review without deleting old work.
   Only progress matching both the input data and JSON checksums is offered.
4. Select a round and click **Open selected round**. Review all flagged pairs,
   inspect **Whole block**, then explicitly mark the round reviewed.
5. Repeat for all four rounds. You may stop and resume between any decisions.

Each decision writes a new, validated RDS snapshot containing the entire dyad:
all started rounds, original observations, corrections, thresholds, notes,
reviewer, undo history and completion state. A failed save does not advance the
screen. Only the most recent readable snapshot per review is offered for resume;
older snapshots remain available as recovery history. The active work folder is
shown on screen. To move existing work, close the app and copy `review_progress`
to the new work folder. Use one active app session per review; simultaneous edits
to the same review are not supported.

Changing a threshold and confirming restart resets only the active round.
Other rounds remain intact. Undoing completion makes the round incomplete again.
Original data files are never modified.

## Final export

**Export dyad: TSV + JSON** appears only when all four rounds have been explicitly
marked reviewed and no unresolved referrals remain. The server checks this again
when exporting. Each export creates a new `export-<timestamp>-<unique suffix>`
directory inside the selected Export folder, containing:

```
dyad-utmXXXutmYYY/beh/
  dyad-utmXXXutmYYY_task-fingertapping_desc-reviewed_beh.tsv
  dyad-utmXXXutmYYY_task-fingertapping_desc-reviewed_beh.json
```

The TSV contains all four rounds with columns `round`, `tap`, `press_z`,
`time_z_s`, `press_m`, `time_m_s`, `absolute_difference_ms`, `threshold_ms`,
and `status`. Tap positions restart at 1 each round. Times are relative to the
round start; absent partner times are `n/a`. Press numbers are adjusted positions,
not original individual press ordinals. The JSON documents every column, source
checksums and the reviewer/threshold per round. The dyad entity is a project
extension to BIDS, not a standard BIDS entity.

Decision logs, original indices and outside-round events remain in the RDS
progress snapshots; outside-round events also remain in the raw input. Keep
these snapshots for the audit trail. No Excel or extra RDS file is created in the
final export directory. Further corrections require a new export; earlier exports
are preserved and should not be counted as additional dyads.

## Older reviews

The legacy checkpoint selector reads single-round RDS files in this app's
`reviews` folder. Checkpoints from versions 1.0.0 and 1.0.1 remain supported.
Importing a round asks for confirmation before replacing the displayed round.
Other imported rounds must have the same original source checksum; CSV-based
reviews cannot silently be merged into a TSV-based review. Old reviews that were
exported without explicit completion still require visual approval of each round.

The full user guide is documentation/FingerTappingReview_manual.docx in the repository
(updated for version 1.1.0). Default data/export paths refer to the researcher's
computer; other users must choose their own local paths.
