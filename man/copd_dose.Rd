% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{copd_dose}
\alias{copd_dose}
\docType{data}
\title{Glycopyrronium Dose Response in COPD (NCT00501852)}
\description{
COPD의 불완전 교차설계 시험에서 얻은 용량별 FEV1 요약값. sdev 열은 이름과 달리 평균의 표준오차임.
}
\usage{copd_dose}
\format{
A data frame with 5 rows and 4 columns:
\describe{
\item{\code{dose}}{a numeric vector containing the dose values}
\item{\code{fev1}}{a numeric vector containing the least square mean per dose}
\item{\code{sdev}}{a numeric vector containing the standard errors of the least square means per dose}
\item{\code{n}}{Number of participants analyzed per treatment group}
}
}
\details{
\itemize{
\item Data: Aggregate data
\item One row per: 집단
\item Treatment group: \code{dose}
\item Outcome: \code{fev1}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{glycobrom} of package DoseFinding 1.4-2. Licence: GPL-3.
}
\references{
http://clinicaltrials.gov/ct2/show/results/NCT00501852
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
transform(copd_dose, lower = fev1 - 1.96 * sdev, upper = fev1 + 1.96 * sdev)
}
\keyword{datasets}
