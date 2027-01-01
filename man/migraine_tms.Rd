% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{migraine_tms}
\alias{migraine_tms}
\docType{data}
\title{Transcranial Magnetic Stimulation for Migraine}
\description{
편두통에서 경두개 자기자극과 가짜 자극을 비교한 집계표.
}
\usage{migraine_tms}
\format{
A data frame with 2 rows and 4 columns:
\describe{
\item{\code{Group}}{Treatment group: Placebo or TMS}
\item{\code{Yes}}{Count of number of patients that were pain-free}
\item{\code{No}}{Count of number of patients that had pain}
\item{\code{Trials}}{Number of patients in the group}
}
}
\details{
\itemize{
\item Data: Aggregate data
\item Participants: 200
\item One row per: 집단
\item Treatment group: \code{Group}
\item Outcome: \code{cbind(Yes, No)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{TMS} of package Stat2Data 2.0.1. Licence: GPL-3.
}
\references{
Based on results in R. B. Lipton, et. al. (2010) "Single-pulse Transcranial Magnetic Stimulation for Acute Treatment of Migraine with Aura: A Randomised, Double-blind, Parallel-group, Sham-controlled Trial," 9(4):373-380.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(as.matrix(migraine_tms[c("Yes", "No")]))
}
\keyword{datasets}
