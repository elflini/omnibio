% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{prostate_meta}
\alias{prostate_meta}
\docType{data}
\title{Advanced Prostate Cancer: PSA as a Surrogate}
\description{
진행성 전립선암 시험들을 합친 개인자료. PSA를 생존의 대리결과로 평가.
}
\usage{prostate_meta}
\format{
A data frame with 412 rows and 6 columns:
\describe{
\item{\code{TRIAL}}{The ID number of a trial.}
\item{\code{TREAT}}{The treatment indicator, coded as 0=active control and 1=experimental treatment.}
\item{\code{PSA}}{Prostate specific antigen (surrogate endpoint)}
\item{\code{SURVTIME}}{Survival time (the true endpoint).}
\item{\code{SURVIND}}{Censoring indicator for survival time.}
\item{\code{PATID}}{The ID number of a patient.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 412
\item One row per: 환자
\item Treatment group: \code{TREAT} (0 = 203; 1 = 209)
\item Identifier: \code{PATID}
\item Outcome: \code{Surv(SURVTIME, SURVIND); PSA}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{prostate} of package Surrogate 3.4.6. Licence: GPL (>= 2).
}
\references{
Alonso A, Bigirumurame T, Burzykowski T, Buyse M, Molenberghs G, Muchene L, Perualila NJ, Shkedy Z, Van der Elst W, et al. (2016). Applied surrogate endpoint evaluation methods with SAS and R. CRC Press New York
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(SURVTIME, SURVIND) ~ TREAT, prostate_meta)
}
\keyword{datasets}
