% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{respiratory}
\alias{respiratory}
\docType{data}
\title{Respiratory Treatment Trial, Long Format}
\description{
호흡기 질환 환자 111명의 무작위배정 시험, 4회 치료 후 방문. 기관 내 id로 식별.
}
\usage{respiratory}
\format{
A data frame with 444 rows and 8 columns:
\describe{
\item{\code{center}}{연구기관}
\item{\code{id}}{기관 내 환자 ID}
\item{\code{treat}}{치료 또는 위약 배정군}
\item{\code{sex}}{성별}
\item{\code{age}}{기저 연령 (세)}
\item{\code{baseline}}{기저 호흡 상태 (0=Poor; 1=Good)}
\item{\code{visit}}{방문 순서 (1–4)}
\item{\code{outcome}}{방문 시 호흡 상태 (0=Poor; 1=Good)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 111
\item One row per: 반복 방문
\item Treatment group: \code{treat} (A = 54; P = 57)
\item Identifier: \code{center id}
\item Outcome: \code{outcome ~ visit}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{respiratory} of package geepack 1.3.13. Licence: GPL (>= 3).
}
\references{
Not given in the source documentation.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
d <- transform(respiratory, pid = paste(center, id))
fit_gee(outcome ~ treat + visit, d, id = "pid", family = "binomial")
}
\keyword{datasets}
