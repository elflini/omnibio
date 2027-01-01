% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{shoulder_pain}
\alias{shoulder_pain}
\docType{data}
\title{Shoulder Tip Pain after Laparoscopy}
\description{
복강경 수술 후 어깨통증을 여섯 시점에서 측정. 비모수 반복측정 분석 예제. 원 도움말에는 무작위배정 설명과 군 코드의 뜻이 없음.
}
\usage{shoulder_pain}
\format{
A data frame with 534 rows and 5 columns:
\describe{
\item{\code{group1}}{Treatment group.}
\item{\code{group2}}{Gender group.}
\item{\code{subject}}{Patient identifier.}
\item{\code{time}}{Measurement occasion.}
\item{\code{resp}}{Shoulder pain score.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 89
\item One row per: 반복 방문
\item Treatment group: \code{group1} (N = 47; Y = 42)
\item Identifier: \code{subject}
\item Outcome: \code{resp ~ time}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{shoulder} of package nparLD 2.3.4. Licence: GPL (>= 2).
}
\references{
Not given in the source documentation.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
plot_profile(shoulder_pain, time = "time", outcome = "resp", group = "group1", id = "subject")
}
\keyword{datasets}
