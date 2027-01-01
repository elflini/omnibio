% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{calcium_bp}
\alias{calcium_bp}
\docType{data}
\title{Calcium Supplements and Blood Pressure}
\description{
남성 21명을 칼슘 또는 위약에 배정하고 12주 혈압 감소를 비교.
}
\usage{calcium_bp}
\format{
A data frame with 21 rows and 2 columns:
\describe{
\item{\code{Treatment}}{Calcium or Placebo}
\item{\code{Decrease}}{Beginning-ending blood pressure}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 21
\item One row per: 참여자
\item Treatment group: \code{Treatment} (Calcium = 10; Placebo = 11)
\item Outcome: \code{Decrease}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{CalciumBP} of package Stat2Data 2.0.1. Licence: GPL-3.
}
\references{
Dataset downloaded from online data source Data and Story Library, http://lib.stat.cmu.edu/DASL/Stories/CalciumandBloodPressure.html
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(Decrease ~ Treatment, calcium_bp)
}
\keyword{datasets}
