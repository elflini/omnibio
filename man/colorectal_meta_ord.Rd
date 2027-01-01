% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{colorectal_meta_ord}
\alias{colorectal_meta_ord}
\docType{data}
\title{Advanced Colorectal Cancer: 19 Trials with Ordinal Response}
\description{
진행성 대장암 무작위시험들을 합친 개인자료. 종양반응을 네 단계로 기록.
}
\usage{colorectal_meta_ord}
\format{
A data frame with 3192 rows and 7 columns:
\describe{
\item{\code{trialend}}{The ID number of a trial.}
\item{\code{treatn}}{The treatment indicator, coded as 0=active control and 1=experimental treatment.}
\item{\code{trueind}}{Censoring indicator for survival time.}
\item{\code{surrogend}}{Categorical ordered tumor response (the candidate surrogate), coded as 1=complete response (CR), 2=partial response (PR), 3=stabled disease (SD) and 4=progressive disease (PD).}
\item{\code{patid}}{The ID number of a patient.}
\item{\code{center}}{The center in which a patient was treated. In this dataset, there was only one center per trial, hence TRIAL=CENTER.}
\item{\code{truend}}{Survival time (the true endpoint).}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 3192
\item One row per: 환자
\item Treatment group: \code{treatn} (0 = 1539; 1 = 1653)
\item Identifier: \code{patid}
\item Outcome: \code{Surv(truend, trueind); surrogend}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{colorectal4} of package Surrogate 3.4.6. Licence: GPL (>= 2).
}
\references{
Alonso, A., Bigirumurame, T., Burzykowski, T., Buyse, M., Molenberghs, G., Muchene, L., ... & Van der Elst, W. (2016). Applied surrogate endpoint evaluation methods with SAS and R. CRC Press.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(truend, trueind) ~ treatn, colorectal_meta_ord)
}
\keyword{datasets}
