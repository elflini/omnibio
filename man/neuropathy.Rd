% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{neuropathy}
\alias{neuropathy}
\docType{data}
\title{Acute Painful Diabetic Neuropathy}
\description{
통증성 당뇨병 신경병증의 4주 통증 변화를 치료군과 대조군에서 비교. 원 도움말에는 무작위배정 설명이 없음.
}
\usage{neuropathy}
\format{
A data frame with 58 rows and 2 columns:
\describe{
\item{\code{pain}}{pain scores: ln(baseline / final).}
\item{\code{group}}{a factor with levels "control" and "treat".}
}
}
\details{
\itemize{
\item Data: Clinical data; randomised treatment groups absent or not documented
\item Participants: 58
\item One row per: 환자
\item Treatment group: \code{group} (control = 30; treat = 28)
\item Outcome: \code{pain}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{neuropathy} of package coin 1.4-6. Licence: GPL-2.
}
\references{
Conover WJ, Salsburg DS. Locally most powerful tests for detecting treatment effects when only a subset of patients can be expected to "respond" to treatment. Biometrics. 1988;44(1):189. doi:10.2307/2531906
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(pain ~ group, neuropathy)
}
\keyword{datasets}
