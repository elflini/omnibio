% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{sleep_hypnotics}
\alias{sleep_hypnotics}
\docType{data}
\title{Cushny and Peebles (1905) Sleep Data}
\description{
Student(1908)의 t 검정에 쓰인 수면 시간 자료. 무작위배정이 정립되기 전의 비교연구로 현대적 RCT가 아님.
}
\usage{sleep_hypnotics}
\format{
A data frame with 11 rows and 4 columns:
\describe{
\item{\code{Control}}{a numeric vector: mean hours of sleep}
\item{\code{L_hyoscyamine}}{a numeric vector: mean hours of sleep}
\item{\code{L_hyoscine}}{a numeric vector: mean hours of sleep}
\item{\code{DL_hyoscine}}{a numeric vector: number of observations}
}
}
\details{
\itemize{
\item Data: Historical data
\item Participants: 11
\item One row per: 환자
\item Outcome: \code{L_hyoscine - Control}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{CushnyPeebles} of package HistData 1.1.1. Licence: GPL.
}
\references{
Fisher, R. A. (1925), Statistical Methods for Research Workers, Edinburgh and London: Oliver & Boyd. Student (1908), "The Probable Error of a Mean," Biometrika, 6, 1-25. Senn, S.J. and Richardson, W. (1994), "The first t-test", Statistics in Medicine, 13, 785-803. Source: Cushny, A. R., and Peebles, A. R. (1905), "The Action of Optical Isomers. II: Hyoscines," Journal of Physiology, 32, 501-510. \% Senn, Stephen, Data from Cushny and Peebles, https://www.senns.uk/Data/Cushny.xls
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(data = sleep_hypnotics, paired = c("L_hyoscine", "Control"))
}
\keyword{datasets}
