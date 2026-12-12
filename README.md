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

The earliest source we could verify is a precomputed score file added to
the ACS package in September 2021. We could not verify a public copy of
that exact file, its original scoring code or the parameter settings.
The following references document the scientific context.

- [Singhania et al. (2018)](https://doi.org/10.1038/s41467-018-04579-w)
  describe the 20-gene signature in Figure 6 of *A modular transcriptional
  signature identifies phenotypic heterogeneity of human tuberculosis infection*.
- [Zak et al. (2016)](https://doi.org/10.1016/S0140-6736%2815%2901316-1)
  describe the cohort in *A blood RNA signature for tuberculosis disease risk:
  a prospective cohort study*. [GSE79362](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE79362)
  provides related study data.

Use `citation("DataTidyACSSinghania")` for the package reference.
Contact the maintainer about reuse permissions.
