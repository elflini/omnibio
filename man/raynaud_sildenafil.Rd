% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{raynaud_sildenafil}
\alias{raynaud_sildenafil}
\docType{data}
\title{PROFIL: On-Demand Sildenafil for Raynaud Phenomenon}
\description{
38명에게 위약과 sildenafil 두 용량을 반복 배정한 N-of-1 시험들의 일별 기록.
}
\usage{raynaud_sildenafil}
\format{
A data frame with 2306 rows and 9 columns:
\describe{
\item{\code{id}}{study participant.}
\item{\code{age}}{age in years, between 18 and 74 years.}
\item{\code{male}}{indicator of whether the participant was a male.}
\item{\code{period}}{number of the block for a given patient. From 1 to 5.}
\item{\code{time}}{number of days since inclusion.}
\item{\code{treatment}}{treatment allocated during the period (placebo, lowDose, highDose)}
\item{\code{rcs}}{RCS score, ranging from 0 to 10.}
\item{\code{number}}{daily number of attack, ranging from 0 to 9.}
\item{\code{duration}}{cumulative daily duration of attacks in minutes, between 0 and 755 minutes.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 38
\item One row per: 날짜
\item Treatment group: \code{treatment} (placebo = 38; lowDose = 38; highDose = 38)
\item Identifier: \code{id}
\item Outcome: \code{rcs; number; duration}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{profil} of package BuyseTest 3.3.9. Licence: GPL-3.
}
\references{
Matthieu Roustit, Joris Giai, Olivier Gaget, et al. On-Demand Sildenafil as a Treatment for Raynaud Phenomenon: A Series of n-of-1 Trials. Ann Intern Med.2018;169:694-703. [Epub 30 October 2018]. doi:10.7326/M18-0517
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(rcs ~ treatment + (1 | id), raynaud_sildenafil)
}
\keyword{datasets}
