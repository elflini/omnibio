% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{veteran}
\alias{veteran}
\docType{data}
\title{Veterans Lung Cancer Trial}
\description{
폐암 표준치료와 시험치료의 무작위 비교.
}
\usage{veteran}
\format{
A data frame with 137 rows and 8 columns:
\describe{
\item{\code{trt}}{치료군 (1=Standard; 2=Test)}
\item{\code{celltype}}{폐암 조직형}
\item{\code{time}}{생존기간}
\item{\code{status}}{사건 상태}
\item{\code{karno}}{Karnofsky 점수}
\item{\code{diagtime}}{진단 후 배정까지 (개월)}
\item{\code{age}}{연령 (세)}
\item{\code{prior}}{이전 치료 (0=No; 10=Yes)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 137
\item One row per: 환자
\item Treatment group: \code{trt} (1 = 69; 2 = 68)
\item Outcome: \code{Surv(time, status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{veteran} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
D Kalbfleisch and RL Prentice (1980), The Statistical Analysis of Failure Time Data. Wiley, New York.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(time, status) ~ trt, veteran)
}
\keyword{datasets}
