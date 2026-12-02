# Data codebooks

| Workbook | Scope |
|---|---|
| [codebook_items.xlsx](codebook_items.xlsx) | Questionnaire item wording, original coding and references |
| [codebook_derivates.xlsx](codebook_derivates.xlsx) | Questionnaire score definitions and calculation rules; existing filename spelling retained |
| [codebook_behavioral.xlsx](codebook_behavioral.xlsx) | Finger-tapping behavioural source and reviewed-data fields |
| [codebook_phys.xlsx](codebook_phys.xlsx) | Combined physiology codebook: fNIRS fields/inventory, VU-AMS inventory and absolute trigger definitions |

In the physiology workbook, `Trigger table fields` defines the seven Excel columns and `Trigger codes` defines task-specific codes, including `n/a` for calculated tapping breaks. The existing `Triggers` sheet inventories all stored marker groups; restart selection applies only to the exported per-person tables. See [cleaning notes](../Notes/cleaning_notes.md) for selections and corrections.

## VU-DAMS condition code definitions

The [VU-DAMS condition table](../../derivatives/vuams/labels/README.md#format-and-condition-codes) and [configuration](../../code/vuams/label_codes.cfg) define codes 10–18 and the separate technical lead-in code 999. These are export condition codes, not replacements for the NIRS trigger definitions in `codebook_phys.xlsx`.

## Restored conversation timing

For the restored utm006 conversation rows, `trigger_code = n/a` means that timing came from the original VU-AMS label rather than an observed NIRS marker. Start/end times and duration retain the original label values. This extends the missing-code convention beyond calculated tapping breaks. VU-DAMS condition codes are assigned separately from `trigger_name`.


## Dyad cross-check

All 27 dyads were checked on 25 November 2026. Missing shared conversation intervals were restored for utm144 from utm006 and for utm009 from utm164. Existing individual timestamps were retained. Partner-derived rows use `trigger_code = n/a`; their source is recorded in `documentation/Notes/dyad_event_crosscheck.json` and the cleaning notes. This is shared task timing, not evidence of available NIRS signal or verified VU-AMS clock synchronization. Both members of dyad utm373-utm494 still lack events.
