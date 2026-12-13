\name{data_tidy_singhania}
\alias{data_tidy_singhania}
\docType{data}
\title{Singhania signature scores at scheduled ACS visits}
\description{Three supplied scores for each of 321 visits by 144 participants in
the Adolescent Cohort Study (ACS). Each participant and visit pair is unique.}
\usage{data(data_tidy_singhania)}
\format{A tibble with 321 rows and five columns.
\describe{
  \item{SubjectID}{Coded ACS participant identifier. Keep as character.}
  \item{VisitType}{Scheduled visit label, one of D0, D180, D360, D540 or D720.
  D0 denotes baseline. These labels describe the schedule, not elapsed time.}
  \item{gsva}{Numeric gene set variation analysis score.}
  \item{gsea}{Numeric single-sample gene set enrichment analysis (ssGSEA)
  score. The short column name is retained for compatibility.}
  \item{drs}{Numeric score labelled DRS in the supplied file.}
}}
\details{Match both keys against data_tidy_clinical in DataTidyACSClinical.
Check clinical key multiplicity before joining. The smaller participant summary
does not cover all of these participants.}
\source{Precomputed ACS score table supplied in 2021. The original scoring
code and parameters were unavailable. The references describe the signature
and cohort respectively.}
\references{Singhania et al. (2018), \doi{10.1038/s41467-018-04579-w}.
Zak et al. (2016), \doi{10.1016/S0140-6736(15)01316-1}.}
\examples{
data(data_tidy_singhania)
names(data_tidy_singhania)
anyDuplicated(data_tidy_singhania[c("SubjectID", "VisitType")])
}
\keyword{datasets}
\section{Data attribution}{The package authors organise the supplied precomputed Singhania scores for use in R.
They claim no ownership of the underlying data.
CC BY 4.0 covers the original packaging code and documentation only.
The data and source files retain their existing terms.}
