% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{stent30}
\alias{stent30}
\docType{data}
\title{Intracranial Stenting, 30-Day Outcome}
\description{
두개내 동맥협착 환자에서 스텐트와 내과적 치료를 비교한 30일 결과. stent365와 같은 환자들임.
}
\usage{stent30}
\format{
A data frame with 451 rows and 2 columns:
\describe{
\item{\code{group}}{a factor with levels control and treatment}
\item{\code{outcome}}{a factor with levels no event and stroke}
}
}
\details{
\itemize{
\item Data: One row per participant, expanded from a published table
\item Participants: 451
\item One row per: 환자
\item Treatment group: \code{group} (control = 227; treatment = 224)
\item Outcome: \code{outcome}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{stent30} of package openintro 2.5.1. Licence: GPL-3.
}
\references{
Chimowitz MI, Lynn MJ, Derdeyn CP, et al. 2011. Stenting versus Aggressive Med- ical Therapy for Intracranial Arterial Stenosis. New England Journal of Medicine 365:993- 1003. doi:10.1056/NEJMoa1105335. NY Times article reporting on the study: https://www.nytimes.com/2011/09/08/health/research/08stent.html.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(outcome ~ group, stent30)
}
\keyword{datasets}
