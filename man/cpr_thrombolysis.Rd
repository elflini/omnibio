% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{cpr_thrombolysis}
\alias{cpr_thrombolysis}
\docType{data}
\title{Thrombolysis after Unsuccessful CPR}
\description{
초기 심폐소생술에 실패한 환자에서 혈전용해제와 대조의 24시간 생존을 비교. 원 도움말은 무작위로 나눴다고 적었으나 인용 논문 제목은 "prospective clinical trial"이므로 배정 방식은 원 논문을 확인해야 함.
}
\usage{cpr_thrombolysis}
\format{
A data frame with 90 rows and 2 columns:
\describe{
\item{\code{group}}{a factor with levels control and treatment}
\item{\code{outcome}}{a factor with levels died and survived}
}
}
\details{
\itemize{
\item Data: One row per participant, expanded from a published table
\item Participants: 90
\item One row per: 환자
\item Treatment group: \code{group} (control = 50; treatment = 40)
\item Outcome: \code{outcome}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{cpr} of package openintro 2.5.1. Licence: GPL-3.
}
\references{
Efficacy and safety of thrombolytic therapy after initially unsuccessful cardiopulmonary resuscitation: a prospective clinical trial, by Bottiger et al., The Lancet, 2001.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(outcome ~ group, cpr_thrombolysis)
}
\keyword{datasets}
