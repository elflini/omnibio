% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{epil}
\alias{epil}
\docType{data}
\title{Epilepsy Seizure Trial}
\description{
59명 무작위배정, 2주 단위 발작 횟수 4회. 반복측정/계수 분석.
}
\usage{epil}
\format{
A data frame with 236 rows and 9 columns:
\describe{
\item{\code{y}}{2주간 간질 발작 횟수}
\item{\code{trt}}{치료 또는 위약군}
\item{\code{base}}{기저 8주간 간질 발작 횟수}
\item{\code{age}}{연령 (세)}
\item{\code{V4}}{4차 기간 지시자}
\item{\code{subject}}{환자 ID}
\item{\code{period}}{측정 기간 순서}
\item{\code{lbase}}{중심화 로그 기저 발작 수}
\item{\code{lage}}{중심화 로그 연령}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 59
\item One row per: 반복 방문
\item Treatment group: \code{trt} (placebo = 28; progabide = 31)
\item Identifier: \code{subject}
\item Outcome: \code{y ~ period}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{epil} of package MASS 7.3-66. Licence: GPL-2 | GPL-3.
}
\references{
Venables, W. N. and Ripley, B. D. (2002) Modern Applied Statistics with S. Fourth Edition. Springer. Source: Thall, P. F. and Vail, S. C. (1990) Some covariance models for longitudinal count data with over-dispersion. Biometrics 46, 657-671.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_gee(y ~ trt + period + lbase, epil, id = "subject", family = "poisson")
}
\keyword{datasets}
