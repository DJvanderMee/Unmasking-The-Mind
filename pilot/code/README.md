# Questionnaire scoring and analyses

This folder contains annotated R Markdown analyses for the pilot questionnaire data. The analyses start from the prepared item TSVs in `phenotype/` and use `participants.tsv` for participant characteristics and sample selection.

## Analysis entry points

Paths in the input column are relative to the pilot root. All analyses also read `participants.tsv`.

| Analysis | R Markdown | Item input in `phenotype/` | Results subfolder |
|---|---|---|---|
| AQ | [AQ_scoring_and_descriptives.Rmd](AQ_scoring_and_descriptives.Rmd) | `aq_items.tsv` | `AQ` |
| CAT-Q | [CATQ_scoring_and_descriptives.Rmd](CATQ_scoring_and_descriptives.Rmd) | `catq_items.tsv` | `CATQ` |
| WHOQOL-BREF | [WHOQOL_BREF_scoring_and_descriptives.Rmd](WHOQOL_BREF_scoring_and_descriptives.Rmd) | `who_qol_items.tsv` | `WHOQOL` |
| SCS | [SCS_scoring_and_descriptives.Rmd](SCS_scoring_and_descriptives.Rmd) | `scs_items.tsv` | `SCS` |
| SCI | [SCI_scoring_and_descriptives.Rmd](SCI_scoring_and_descriptives.Rmd) | `sci_items.tsv` | `SCI` |
| IOS | [IOS_scoring_and_descriptives.Rmd](IOS_scoring_and_descriptives.Rmd) | `ios_items.tsv`; `sci_items.tsv` for their association | `IOS` |
| SIEM | [SIEM_scoring_and_descriptives.Rmd](SIEM_scoring_and_descriptives.Rmd) | `siem_items.tsv` | `SIEM` |
| IAR | [IAR_scoring_and_descriptives.Rmd](IAR_scoring_and_descriptives.Rmd) | `iar_items.tsv` | `IAR` |
| Self representation | [SR_scoring_and_descriptives.Rmd](SR_scoring_and_descriptives.Rmd) | `sr_items.tsv` | `SR` |
| State experience and attitudes | [State_attitudes_scoring_and_descriptives.Rmd](State_attitudes_scoring_and_descriptives.Rmd) | `stress_items.tsv`; `autism_perceptions_items.tsv` | `State_attitudes` |

The state/attitudes analysis additionally reads [autism_manual_coding.tsv](../documentation/Source_Selection/autism_manual_coding.tsv), containing existing researcher-assigned categories.

## Running an analysis

Use R and, optionally, RStudio. For a knitted HTML report, install `rmarkdown` and `knitr` and ensure Pandoc is available. Install `writexl` to regenerate Excel workbooks. The SIEM, IAR, and SR exploratory analyses also require `psych`.

```r
install.packages(c("rmarkdown", "knitr", "writexl", "psych"))
```

Open an R Markdown file in RStudio and use Knit, or run the following from the pilot root:

```r
rmarkdown::render(
  "code/AQ_scoring_and_descriptives.Rmd",
  params = list(project_root = normalizePath("."), batch = "2025")
)
```

The companion `run_*.R` files execute the calculation chunks without knitting the full document. Their command-line form is:

```text
Rscript code/run_AQ_descriptives.R .
```

The final `.` means the current directory is the pilot root. These runners still require any analysis-specific packages used by the chunks. Close an output workbook in Excel before regenerating it.

## Outputs and interpretation

The intended destinations are:

- [Questionnaire scores](../derivatives/Questionnaire%20scores/README.md): participant-level scores and JSON files.
- [Results](../results/README.md): tables, figures, and supporting analytical outputs.

Rerunning an analysis can overwrite its generated outputs. If `writexl` is unavailable, an existing Excel workbook may remain unchanged even when TSV outputs are refreshed; check the script messages.

The scripts show the applicable recodes, reversals, missing-data rules, and score calculations. Exploratory SIEM, IAR, and SR composites should be interpreted with their documented limitations.

Further analysis notes are available for [AQ](../documentation/Analyses_README/AQ_analysis_README.md), [CAT-Q](../documentation/Analyses_README/CATQ_analysis_README.md), [WHOQOL-BREF](../documentation/Analyses_README/WHOQOL_analysis_README.md), [SCS](../documentation/Analyses_README/SCS_analysis_README.md), [IOS](../documentation/Analyses_README/IOS_analysis_README.md), [SIEM](../documentation/Analyses_README/SIEM_analysis_README.md), [IAR](../documentation/Analyses_README/IAR_analysis_README.md), [SR](../documentation/Analyses_README/SR_analysis_README.md), and [state experience and attitudes](../documentation/Analyses_README/State_attitudes_analysis_README.md). SCI instructions are included in its R Markdown.

## Private-source preparation utility

[prepare_SCI_items.py](prepare_SCI_items.py) requires the private SVS1 SPSS export, Python, `pandas`, and `pyreadstat`. It is not needed to analyse the shared item files and cannot run from this repository alone.

## Additional workflows â€” planned

Paper-specific fNIRS and physiological analyses will be documented later. The finger-tapping review app is already available below. `fingertapping/convert_reviewed_fingertapping.R` converts reviewed round checkpoints to TSV/JSON; inspect its source paths before reuse.

## Finger tapping review

The [Shiny review app](fingertapping-review/README.md) aligns joint tapping sequences.
See the [Word user manual](../documentation/Manuals/FingerTappingReview_manual.docx) for installation, review decisions, checkpoints and exports.

## Data coverage report

[build_data_coverage_report.py](build_data_coverage_report.py) regenerates the root coverage report and aggregate supporting JSON from the actual shared files. It requires Python, h5py and openpyxl. From the pilot root, run `python code/build_data_coverage_report.py --root .`. It performs no signal preprocessing or questionnaire scoring. The per-participant availability workbook is a separate static snapshot and is not regenerated by this report script.

## VU-AMS label preparation

The [VU-AMS workflow](vuams/README.md) contains the condition configuration and reproducible export script. Its outputs are the [flat participant label collection](../derivatives/vuams/labels/README.md).
