% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{heart_rate_drug}
\alias{heart_rate_drug}
\docType{data}
\title{Heart Rate under Two Drugs and Placebo}
\description{
두 약과 위약에서 심박수를 반복 측정. 기저값 보정 혼합모형 예제. 원 도움말에는 무작위배정 설명이 없음.
}
\usage{heart_rate_drug}
\format{
A data frame with 120 rows and 5 columns:
\describe{
\item{\code{Patient}}{an ordered factor indicating the patient.}
\item{\code{Drug}}{the drug treatment - a factor with levels a, b and p where p represents the placebo.}
\item{\code{baseHR}}{the patient's base heart rate}
\item{\code{HR}}{the observed heart rate at different times in the experiment}
\item{\code{Time}}{the time of the observation}
}
}
\details{
\itemize{
\item Data: Clinical data; randomised treatment groups absent or not documented
\item Participants: 24
\item One row per: 반복 방문
\item Treatment group: \code{Drug} (a = 8; b = 8; p = 8)
\item Identifier: \code{Patient}
\item Outcome: \code{HR ~ Time}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{HR} of package SASmixed 1.0-5. Licence: GPL (>= 2).
}
\references{
Littel, R. C., Milliken, G. A., Stroup, W. W., and Wolfinger, R. D. (1996), SAS System for Mixed Models, SAS Institute (Data Set 3.5).
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(HR ~ Drug * Time + (1 | Patient), heart_rate_drug)
}
\keyword{datasets}
