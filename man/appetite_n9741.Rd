% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{appetite_n9741}
\alias{appetite_n9741}
\docType{data}
\title{N9741 Colorectal Cancer: Appetite Scores}
\description{
대장암 3상 시험에서 세 항암요법의 식욕 점수를 비교. 비모수 다중비교 예제.
}
\usage{appetite_n9741}
\format{
A data frame with 174 rows and 2 columns:
\describe{
\item{\code{Group}}{A factor with levels FOLFOX IFL IROX.}
\item{\code{Score}}{A numeric vector containing the appetite scores.}
}
}
\details{
\itemize{
\item Data: Individual participant data, part of the trial
\item Participants: 174
\item One row per: 환자
\item Treatment group: \code{Group} (FOLFOX = 53; IFL = 66; IROX = 55)
\item Outcome: \code{Score}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{appetite} of package nparcomp 3.0. Licence: GPL.
}
\references{
Ryu, E. (2009): Simultaneous confidence intervals using ordinal effect measures for ordered categorical outcomes. Statistics In Medicine, 28(25), 3179-3188.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_kruskal(Score ~ Group, appetite_n9741)
}
\keyword{datasets}
