% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{four_endpoints}
\alias{four_endpoints}
\docType{data}
\title{Four Endpoints in a Two-Arm Trial}
\description{
약물과 위약의 네 가지 결과변수. 다중 평가변수 예제. 질환은 밝혀져 있지 않음.
}
\usage{four_endpoints}
\format{
A data frame with 111 rows and 5 columns:
\describe{
\item{\code{treatment}}{a factor with levels Drug Placebo}
\item{\code{E1}}{endpoint 1}
\item{\code{E2}}{endpoint 2}
\item{\code{E3}}{endpoint 3}
\item{\code{E4}}{endpoint 4}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 111
\item One row per: 환자
\item Treatment group: \code{treatment} (Drug = 57; Placebo = 54)
\item Outcome: \code{cbind(E1, E2, E3, E4)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{mtept} of package multcomp 1.4-32. Licence: GPL-2.
}
\references{
Westfall PH, Tobias RD, Rom D, Wolfinger RD, Hochberg Y. Multiple Comparisons and Multiple Tests Using the SAS System. Cary, NC: SAS Institute Inc.; 1999.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(E1 ~ treatment, four_endpoints)
}
\keyword{datasets}
