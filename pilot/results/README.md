# Questionnaire analysis results

This folder contains generated tables, figures, and supporting analytical outputs for the pilot questionnaires. Participant-level score files are stored separately in [Questionnaire scores](../derivatives/Questionnaire%20scores/README.md).

## Organisation

`tables/` and `figures/` are grouped by analysis: AQ, CATQ, WHOQOL, SCS, SCI, IOS, SIEM, IAR, SR, and State_attitudes. Not every analysis produces the same output types.

## Main Excel tables

| Analysis | Workbook |
|---|---|
| WHOQOL-BREF | [whoqol_table2.xlsx](tables/WHOQOL/whoqol_table2.xlsx) |
| SCS | [scs_table3.xlsx](tables/SCS/scs_table3.xlsx) |
| AQ | [aq_table4.xlsx](tables/AQ/aq_table4.xlsx) |
| CAT-Q | [catq_table5.xlsx](tables/CATQ/catq_table5.xlsx) |
| SCI | [SCI tables](tables/SCI/) |
| IOS | [ios_table.xlsx](tables/IOS/ios_table.xlsx) |
| SIEM | [siem_table6.xlsx](tables/SIEM/siem_table6.xlsx) |
| IAR | [iar_tables.xlsx](tables/IAR/iar_tables.xlsx) |
| Self representation | [sr_tables.xlsx](tables/SR/sr_tables.xlsx) |
| State experience and attitudes | [state_attitudes_tables.xlsx](tables/State_attitudes/state_attitudes_tables.xlsx), including Tables 17â€“19 |

Table numbers refer to the project document. Workbook sheets may include supporting diagnostics in addition to manuscript tables.

## File formats

- **XLSX:** numeric tables for inspection and copying into Word.
- **TSV:** machine-readable tables, including descriptives, sample counts, scoring keys, and model diagnostics where applicable.
- **HTML:** saved summaries available for some analyses; these are distinct from the R Markdown source.
- **PNG/PDF:** figures, including distributions, Qâ€“Q plots, associations, and exploratory diagnostics where applicable.
- **TXT:** software-session information, run information, or printed model output.
- **RDS:** saved R model objects for analyses that export them.

Input-hash files identify the exact input contents used for a run. Session-information files record the R environment used. These supporting files help trace results but are not additional participant datasets.

## Reading and regenerating results

Sample size depends on the measure, eligibility, and missing-data rules. Use the reported sample counts rather than assuming one common N. Factor analyses and provisional composite scores should be read alongside their analysis documentation.

The [code README](../code/README.md) maps analyses to their scripts and explains execution requirements. Scripts regenerate their associated outputs and may overwrite existing files. Excel requires `writexl`; if Excel export is skipped or fails, an existing workbook can be older than the newly generated TSVs.

The scientific interpretation is provided in the [project document](../documentation/UnmaskingTheMind_ProjectDocumentation.docx). Preparation decisions are recorded in the [cleaning notes](../documentation/Notes/cleaning_notes.md).

## Additional results â€” planned

Results for fNIRS, physiological, finger-tapping, and other task analyses will be added as those workflows are completed.

## Coverage and analytical samples

The [Data Coverage Report](../data_coverage_report.md) describes current repository-wide completeness and missingness. These inventory counts are distinct from the sample sizes in existing analysis outputs, which depend on each script's eligibility, scoring rules and run date. Consult the report and [participant-level inventory](../data_availability.xlsx) before defining a new sample.
