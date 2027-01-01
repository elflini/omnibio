% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{malaria_vaccine}
\alias{malaria_vaccine}
\docType{data}
\title{Malaria Vaccine Challenge Trial}
\description{
자원자 20명을 시험백신 또는 위약에 무작위배정한 뒤 말라리아에 노출. 표본이 작아 정확검정 예제에 적합.
}
\usage{malaria_vaccine}
\format{
A data frame with 20 rows and 2 columns:
\describe{
\item{\code{treatment}}{Whether a person was given the experimental vaccine or a placebo.}
\item{\code{outcome}}{Whether the person got an infection or no infection.}
}
}
\details{
\itemize{
\item Data: One row per participant, expanded from a published table
\item Participants: 20
\item One row per: 참여자
\item Treatment group: \code{treatment} (placebo = 6; vaccine = 14)
\item Outcome: \code{outcome}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{malaria} of package openintro 2.5.1. Licence: GPL-3.
}
\references{
Lyke et al. 2017. PfSPZ vaccine induces strain-transcending T cells and durable protection against heterologous controlled human malaria infection. PNAS 114(10):2711-2716. doi:10.1073/pnas.1615324114.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(outcome ~ treatment, malaria_vaccine)
}
\keyword{datasets}
