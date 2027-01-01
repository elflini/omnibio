% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{ipass}
\alias{ipass}
\docType{data}
\title{IPASS: Gefitinib versus Carboplatin-Paclitaxel}
\description{
비소세포폐암 1차 치료에서 gefitinib과 항암화학요법의 무진행생존을 비교. 공표 곡선에서 재구성한 자료이며 원자료가 아님. 곡선이 교차함.
}
\usage{ipass}
\format{
A data frame with 1217 rows and 3 columns:
\describe{
\item{\code{time}}{progression free survival (in months)}
\item{\code{status}}{failure indicator (1 - failure; 0 - otherwise)}
\item{\code{arm}}{(1 - gefitinib; 0 - carboplatin/paclitaxel doublet chemotherapy)}
}
}
\details{
\itemize{
\item Data: Reconstructed from published survival curves
\item Participants: 1217
\item One row per: 환자
\item Treatment group: \code{arm} (0 = 608; 1 = 609)
\item Outcome: \code{Surv(time, status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{ipass} of package YPBP 0.0.1. Licence: GPL (>= 2).
}
\references{
Argyropoulos, C. and Unruh, M. L. (2015). Analysis of time to event outcomes in randomized controlled trials by generalized additive models. PLOS One 10, 1-33.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(time, status) ~ arm, ipass)
}
\keyword{datasets}
