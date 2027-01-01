% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{today_t2d}
\alias{today_t2d}
\docType{data}
\title{Type 2 Diabetes Treatment in Youth}
\description{
10~17세 제2형 당뇨병 환자 699명을 세 치료에 배정하고 혈당조절 실패를 비교.
}
\usage{today_t2d}
\format{
A data frame with 699 rows and 2 columns:
\describe{
\item{\code{treatment}}{The treatment the patient received.}
\item{\code{outcome}}{Whether there patient still needs insulin (failure) or met a basic positive outcome bar (success).}
}
}
\details{
\itemize{
\item Data: One row per participant, expanded from a published table
\item Participants: 699
\item One row per: 환자
\item Treatment group: \code{treatment} (lifestyle = 234; met = 232; rosi = 233)
\item Outcome: \code{outcome}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{diabetes2} of package openintro 2.5.1. Licence: GPL-3.
}
\references{
Zeitler P, et al. 2012. A Clinical Trial to Maintain Glycemic Control in Youth with Type 2 Diabetes. N Engl J Med.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(outcome ~ treatment, today_t2d)
}
\keyword{datasets}
