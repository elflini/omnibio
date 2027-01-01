% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{sulfinpyrazone}
\alias{sulfinpyrazone}
\docType{data}
\title{Anturane Reinfarction Trial}
\description{
심근경색 후 sulfinpyrazone과 대조의 사망을 비교.
}
\usage{sulfinpyrazone}
\format{
A data frame with 1475 rows and 2 columns:
\describe{
\item{\code{group}}{a factor with levels control treatment}
\item{\code{outcome}}{a factor with levels died lived}
}
}
\details{
\itemize{
\item Data: One row per participant, expanded from a published table
\item Participants: 1475
\item One row per: 환자
\item Treatment group: \code{group} (control = 742; treatment = 733)
\item Outcome: \code{outcome}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{sulphinpyrazone} of package openintro 2.5.1. Licence: GPL-3.
}
\references{
Anturane Reinfarction Trial Research Group. 1980. Sulfinpyrazone in the prevention of sudden death after myocardial infarction. New England Journal of Medicine 302(5):250-256.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(outcome ~ group, sulfinpyrazone)
}
\keyword{datasets}
