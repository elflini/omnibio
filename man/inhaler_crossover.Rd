% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{inhaler_crossover}
\alias{inhaler_crossover}
\docType{data}
\title{Clarity of Inhaler Instructions, Crossover}
\description{
두 흡입기의 설명서 명확성을 비교한 2기 교차시험. 이월효과 변수가 있음.
}
\usage{inhaler_crossover}
\format{
A data frame with 572 rows and 5 columns:
\describe{
\item{\code{subject}}{The subject number}
\item{\code{rating}}{The rating of the inhaler instructions on a scale ranging from 1 to 4}
\item{\code{treat}}{A contrast to indicate which of the two inhaler devices was used}
\item{\code{period}}{A contrast to indicate the time of administration}
\item{\code{carry}}{A contrast to indicate possible carry over effects}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 286
\item One row per: 투여 기간
\item Treatment group: \code{treat} (-0.5 = 286; 0.5 = 286)
\item Identifier: \code{subject}
\item Outcome: \code{rating}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{inhaler} of package brms 2.24.1. Licence: GPL-2.
}
\references{
Ezzet, F., & Whitehead, J. (1991). A random effects model for ordinal responses from a crossover trial. Statistics in Medicine, 10(6), 901-907.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_wilcoxon(as.integer(rating) ~ treat, subset(inhaler_crossover, period == min(period)))
}
\keyword{datasets}
