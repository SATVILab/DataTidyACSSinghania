# DataTidyACSSinghania

Three precomputed Singhania 20-gene signature scores cover 321 scheduled visits
for 144 participants in the Adolescent Cohort Study (ACS).

## Install and inspect

```r
install.packages("DataTidyACSSinghania",
  repos = c("https://satvilab.r-universe.dev", "https://cloud.r-project.org"))
scores <- DataTidyACSSinghania::data_tidy_singhania
names(scores)
help("data_tidy_singhania", package = "DataTidyACSSinghania")
```

## Match visits

Use both `SubjectID` (character) and `VisitType` to match records in
[`DataTidyACSClinical`](https://github.com/SATVILab/DataTidyACSClinical).
All 321 keys occur in `data_tidy_clinical` at clinical commit
`47b62c0`. Its smaller participant summary omits two participants.
Check for repeated clinical records before joining. To check coverage alone,
use distinct keys.

```r
clinical <- DataTidyACSClinical::data_tidy_clinical
keys <- c("SubjectID", "VisitType")
visits <- unique(clinical[keys])
stopifnot(nrow(merge(scores, visits, by = keys)) == nrow(scores))
```

Visit labels are scheduled days (D0, D180, D360, D540 and D720).
The preparation script splits the sample code, maps D000 to D0, keeps
scheduled visits and extracts the numeric DRS column from its nested table.
The scores retain their supplied values and original package names.

| Column | Meaning | Input field |
| --- | --- | --- |
| `gsva` | Gene set variation analysis | `singhania20gsva` |
| `gsea` | Single-sample gene set enrichment analysis (ssGSEA) | `singhania20ssgsea` |
| `drs` | Score labelled DRS by the supplier | `singhania20DRS` |

## Provenance and citation

The [v0.2.0 release](https://github.com/SATVILab/DataTidyACSSinghania-release/releases/tag/v0.2.0)
includes the original 2021 score file and a preparation script. Download
`singhania20scores.RData` and `prepare.R` together, install `tibble` and run
`Rscript prepare.R` in their directory. The script omits one DIC record
from the 322 input rows and writes `data_tidy_singhania.rda`.

We could not verify an earlier public copy of the input, the original
scoring code or the parameter settings. The following references document the scientific context.

- [Singhania et al. (2018)](https://doi.org/10.1038/s41467-018-04579-w)
  describe the 20-gene signature in Figure 6 of *A modular transcriptional
  signature identifies phenotypic heterogeneity of human tuberculosis infection*.
- [Zak et al. (2016)](https://doi.org/10.1016/S0140-6736%2815%2901316-1)
  describe the cohort in *A blood RNA signature for tuberculosis disease risk:
  a prospective cohort study*. [GSE79362](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE79362)
  provides related study data.

Use `citation("DataTidyACSSinghania")` for the package reference.

## Rebuild from a tracked release

Starting with v0.2.1, SATVILab/projr publishes the source package and the
original input together. The Git tag identifies the preparation script.
The release's `projr.zip` records the build history and file hashes.

From a fresh checkout of v0.2.1, with SATVILab/projr (tested with 0.23.3),
tibble and digest installed, run the following from the repository root.

```r
projr::projr_get_github(
  repo = "SATVILab/DataTidyACSSinghania-release",
  tag = "v0.2.1", label = "raw-scores", out = "."
)
projr::projr_build_dev(project = getwd())
```

This restores the input into `raw-scores/` and runs `data-raw/prepare.R`.
The build checks the input SHA-256 before reading it. The raw directory
stays out of the installed package and Git history.

Maintainers publish a patch from a clean, up-to-date main branch with
`projr::projr_build_patch(project = getwd(), msg = "Describe the change")`.
The configured build pushes the commit and tag and publishes the assets.

## Licence and acknowledgements

We thank the University of Cape Town, Mark Hatherill and Thomas J. Scriba for their contributions.

The package authors organise the supplied precomputed Singhania scores for use in R.
They claim no ownership of the underlying data.

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) covers the original packaging code and documentation only.
The data and source files retain their existing terms.
Contact the maintainer for information about data reuse and redistribution.

## Development

Open the repository in a devcontainer using `ghcr.io/miguelrodo/devcontainers-main:v1.18.0`. Use a separate library for this package and its analysis dependencies.
