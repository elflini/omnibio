% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{migraine_dose}
\alias{migraine_dose}
\docType{data}
\title{Dose Response in Acute Migraine (NCT00712725)}
\description{
급성 편두통 치료의 용량별 2시간 무통증 반응 집계자료.
}
\usage{migraine_dose}
\format{
A data frame with 8 rows and 3 columns:
\describe{
\item{\code{dose}}{a numeric vector containing the dose values}
\item{\code{painfree}}{number of treatment responders}
\item{\code{ntrt}}{number of subject per treatment group}
}
}
\details{
\itemize{
\item Data: Aggregate data
\item Participants: 517
\item One row per: 집단
\item Treatment group: \code{dose}
\item Outcome: \code{cbind(painfree, ntrt - painfree)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{migraine} of package DoseFinding 1.4-2. Licence: GPL-3.
}
\references{
http://clinicaltrials.gov/ct2/show/results/NCT00712725
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
x <- with(migraine_dose, cbind(Yes = painfree, No = ntrt - painfree))
rownames(x) <- paste(migraine_dose$dose, "mg")
test_chisq(x)
}
\keyword{datasets}
