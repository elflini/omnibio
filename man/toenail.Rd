% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{toenail}
\alias{toenail}
\docType{data}
\title{Terbinafine versus Itraconazole for Toenail Infection}
\description{
손발톱진균증에서 두 경구 항진균제를 비교. 이분형 반복측정의 대표 예제. 원 도움말의 배정 인원은 378명이나 자료에는 294명만 있음.
}
\usage{toenail}
\format{
A data frame with 1908 rows and 5 columns:
\describe{
\item{\code{patientID}}{a unique identifier for each patient in the trial.}
\item{\code{outcome}}{a factor indicating the severity of the patient's onycholysis (separation of the nail plate from the nail bed), with levels none or mild and moderate or severe.}
\item{\code{treatment}}{a factor indicating the treatment used with levels itraconazole and terbinafine.}
\item{\code{time}}{exact timing of visit in months.}
\item{\code{visit}}{An integer represent the sequential visit number for each subject.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 294
\item One row per: 반복 방문
\item Treatment group: \code{treatment} (itraconazole = 146; terbinafine = 148)
\item Identifier: \code{patientID}
\item Outcome: \code{outcome ~ time}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{toenail} of package lme4 2.1-0. Licence: GPL (>= 2).
}
\references{
De Backer M, De Vroey C, Lesaffre E, Scheys I, De Keyser P. Twelve weeks of continuous oral therapy for toenail onychomycosis caused by dermatophytes: a double-blind comparative trial of terbinafine 250 mg/day versus itraconazole 200 mg/day. Journal of the American Academy of Dermatology. 1998;38(5, Supplement 2):S57-S63. doi:10.1016/S0190-9622(98)70486-4
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_gee(outcome ~ treatment * time, toenail, id = "patientID", family = "binomial")
}
\keyword{datasets}
