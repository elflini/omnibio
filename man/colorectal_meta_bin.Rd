% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{colorectal_meta_bin}
\alias{colorectal_meta_bin}
\docType{data}
\title{Advanced Colorectal Cancer: 26 Trials with Binary Response}
\description{
진행성 대장암 무작위시험들을 합친 개인자료. 종양반응(이분형)을 생존의 대리결과로 평가.
}
\usage{colorectal_meta_bin}
\format{
A data frame with 3943 rows and 7 columns:
\describe{
\item{\code{TRIAL}}{The ID number of a trial.}
\item{\code{responder}}{Binary tumor response (the candidate surrogate), coded as 2=complete response (CR) or partial response (PR) and 1=stabled disease (SD) or progressive disease (PD).}
\item{\code{SURVIND}}{Censoring indicator for survival time.}
\item{\code{TREAT}}{The treatment indicator, coded as 0=active control and 1=experimental treatment.}
\item{\code{CENTER}}{The center in which a patient was treated. In this dataset, there was only one center per trial, hence TRIAL=CENTER.}
\item{\code{patientid}}{The ID number of a patient.}
\item{\code{surv}}{Survival time (the true endpoint).}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 3943
\item One row per: 환자
\item Treatment group: \code{TREAT} (0 = 1836; 1 = 2107)
\item Identifier: \code{patientid}
\item Outcome: \code{Surv(surv, SURVIND); responder}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{colorectal} of package Surrogate 3.4.6. Licence: GPL (>= 2).
}
\references{
Alonso, A., Bigirumurame, T., Burzykowski, T., Buyse, M., Molenberghs, G., Muchene, L., ... & Van der Elst, W. (2016). Applied surrogate endpoint evaluation methods with SAS and R. CRC Press.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(surv, SURVIND) ~ TREAT, colorectal_meta_bin)
}
\keyword{datasets}
