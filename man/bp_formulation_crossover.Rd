% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{bp_formulation_crossover}
\alias{bp_formulation_crossover}
\docType{data}
\title{Three Drug Formulations, Crossover}
\description{
남성 자원자 12명에게 세 제형을 모두 투여한 교차시험.
}
\usage{bp_formulation_crossover}
\format{
A data frame with 36 rows and 5 columns:
\describe{
\item{\code{id}}{patient identifier.}
\item{\code{sequence}}{sequence of treatment .}
\item{\code{treatment}}{formulation of the treatment A (50 mg tablet) B (100 mg tablet) C (sustained-release formulation capsule)}
\item{\code{period}}{time period (in weeks).}
\item{\code{duration}}{duration of the drug (in hours).}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 12
\item One row per: 투여 기간
\item Treatment group: \code{treatment} (A = 12; B = 12; C = 12)
\item Identifier: \code{id}
\item Outcome: \code{duration}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{bloodpressureL} of package LMMstar 1.1.0. Licence: GPL-3.
}
\references{
Not given in the source documentation.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(duration ~ treatment + (1 | id), bp_formulation_crossover)
}
\keyword{datasets}
