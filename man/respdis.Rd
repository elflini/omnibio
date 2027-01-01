% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{respdis}
\alias{respdis}
\docType{data}
\title{Respiratory Disorder, Ordinal Response}
\description{
호흡기 질환의 순서형 반응을 4회 방문별 열로 기록한 무작위배정 자료.
}
\usage{respdis}
\format{
A data frame with 111 rows and 5 columns:
\describe{
\item{\code{y1}}{방문 1 호흡 상태 (1=Poor; 2=Good; 3=Excellent)}
\item{\code{y2}}{방문 2 호흡 상태 (1=Poor; 2=Good; 3=Excellent)}
\item{\code{y3}}{방문 3 호흡 상태 (1=Poor; 2=Good; 3=Excellent)}
\item{\code{y4}}{방문 4 호흡 상태 (1=Poor; 2=Good; 3=Excellent)}
\item{\code{trt}}{치료군 (0=Placebo; 1=Active)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 111
\item One row per: 환자
\item Treatment group: \code{trt} (0 = 57; 1 = 54)
\item Outcome: \code{cbind(y1, y2, y3, y4)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{respdis} of package geepack 1.3.13. Licence: GPL (>= 3).
}
\references{
Miller, M.E., David, C.S., and Landis, R.J. (1993) The analysis of longitudinal polytomous data: Generalized estimating equation and connections with weighted least squares, Biometrics 49: 1033-1048.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_wilcoxon(y4 ~ trt, respdis)
}
\keyword{datasets}
