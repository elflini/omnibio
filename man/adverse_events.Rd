% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{adverse_events}
\alias{adverse_events}
\docType{data}
\title{Twenty-Eight Adverse Events in a Two-Arm Trial}
\description{
두 군에서 28가지 이상사례의 발생 여부. 안전성 자료의 다중검정 예제. 질환과 약물은 밝혀져 있지 않음.
}
\usage{adverse_events}
\format{
A data frame with 160 rows and 29 columns:
\describe{
\item{\code{E1}}{a factor with levels no event event}
\item{\code{E2}}{a factor with levels no event event}
\item{\code{E3}}{a factor with levels no event event}
\item{\code{E4}}{a factor with levels no event event}
\item{\code{E5}}{a factor with levels no event event}
\item{\code{E6}}{a factor with levels no event event}
\item{\code{E7}}{a factor with levels no event event}
\item{\code{E8}}{a factor with levels no event event}
\item{\code{E9}}{a factor with levels no event event}
\item{\code{E10}}{a factor with levels no event event}
\item{\code{E11}}{a factor with levels no event event}
\item{\code{E12}}{a factor with levels no event event}
\item{\code{E13}}{a factor with levels no event event}
\item{\code{E14}}{a factor with levels no event event}
\item{\code{E15}}{a factor with levels no event event}
\item{\code{E16}}{a factor with levels no event event}
\item{\code{E17}}{a factor with levels no event event}
\item{\code{E18}}{a factor with levels no event event}
\item{\code{E19}}{a factor with levels no event event}
\item{\code{E20}}{a factor with levels no event event}
\item{\code{E21}}{a factor with levels no event event}
\item{\code{E22}}{a factor with levels no event event}
\item{\code{E23}}{a factor with levels no event event}
\item{\code{E24}}{a factor with levels no event event}
\item{\code{E25}}{a factor with levels no event event}
\item{\code{E26}}{a factor with levels no event event}
\item{\code{E27}}{a factor with levels no event event}
\item{\code{E28}}{a factor with levels no event event}
\item{\code{group}}{group indicator.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 160
\item One row per: 환자
\item Treatment group: \code{group} (A = 80; B = 80)
\item Outcome: \code{E1}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{adevent} of package multcomp 1.4-32. Licence: GPL-2.
}
\references{
Westfall PH, Tobias RD, Rom D, Wolfinger RD, Hochberg Y. Multiple Comparisons and Multiple Tests Using the SAS System. Cary, NC: SAS Institute Inc.; 1999, p. 242.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_fisher(E1 ~ group, adverse_events)
}
\keyword{datasets}
