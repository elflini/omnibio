% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{stent365}
\alias{stent365}
\docType{data}
\title{Intracranial Stenting, 365-Day Outcome}
\description{
stent30과 같은 시험의 365일 결과.
}
\usage{stent365}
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
Object \code{stent365} of package openintro 2.5.1. Licence: GPL-3.
}
\references{
Chimowitz MI, Lynn MJ, Derdeyn CP, et al. 2011. Stenting versus Aggressive Med- ical Therapy for Intracranial Arterial Stenosis. New England Journal of Medicine 365:993- 1003. doi:10.1056/NEJMoa1105335. NY Times article reporting on the study: https://www.nytimes.com/2011/09/08/health/research/08stent.html.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(outcome ~ group, stent365)
}
\keyword{datasets}
