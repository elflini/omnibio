% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{prostate_byar}
\alias{prostate_byar}
\docType{data}
\title{Prostate Cancer Trial with Prognostic Covariates}
\description{
전립선암 환자 485명의 생존자료. 치료와 공변량의 교호작용 및 예측모형 예제로 쓰임. 원 도움말에는 무작위배정 설명이 없음.
}
\usage{prostate_byar}
\format{
A data frame with 485 rows and 9 columns:
\describe{
\item{\code{ID}}{Subject identifier}
\item{\code{Treatment}}{Treatment received. '0' for control and '1' for new}
\item{\code{time}}{Survival time in months}
\item{\code{status}}{Censoring status. '0' for censored, '1' for died}
\item{\code{age}}{Age (in years) at diagnosis}
\item{\code{pf}}{Performance status (Normal Activity or Limited Activity)}
\item{\code{sz}}{Size of the primary tumor (cm2)}
\item{\code{sg}}{Index of a combination of tumor stage and histologic grade}
\item{\code{ap}}{Serum phosphatic acid phosphatase levels}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 485
\item One row per: 환자
\item Treatment group: \code{Treatment} (0 = 243; 1 = 242)
\item Identifier: \code{ID}
\item Outcome: \code{Surv(time, status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{prostateCancer} of package pact 0.5.0. Licence: GPL-3.
}
\references{
Not given in the source documentation.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(time, status) ~ Treatment, prostate_byar)
}
\keyword{datasets}
