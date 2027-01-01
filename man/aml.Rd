% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{aml}
\alias{aml}
\docType{data}
\title{Acute Myelogenous Leukemia}
\description{
급성 골수성 백혈병의 유지 항암치료 비교. 무작위배정 여부는 도움말에서 확인되지 않음.
}
\usage{aml}
\format{
A data frame with 23 rows and 3 columns:
\describe{
\item{\code{time}}{생존 또는 중도절단 시간}
\item{\code{status}}{사건 상태}
\item{\code{x}}{유지 항암치료}
}
}
\details{
\itemize{
\item Data: Clinical data; randomised treatment groups absent or not documented
\item Participants: 23
\item One row per: 환자
\item Treatment group: \code{x} (Maintained = 11; Nonmaintained = 12)
\item Outcome: \code{Surv(time, status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{aml} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
Rupert G. Miller (1997), Survival Analysis. John Wiley & Sons. ISBN: 0-471-25218-2.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(time, status) ~ x, aml)
}
\keyword{datasets}
