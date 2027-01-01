% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{chemo_nausea_thc}
\alias{chemo_nausea_thc}
\docType{data}
\title{THC versus Prochlorperazine for Chemotherapy Nausea}
\description{
항암치료 오심에 대한 THC와 prochlorperazine의 효과 집계표.
}
\usage{chemo_nausea_thc}
\format{
A data frame with 2 rows and 4 columns:
\describe{
\item{\code{Drug}}{Prochlorperazine or THC}
\item{\code{Effective}}{Count of effective cases}
\item{\code{NotEffective}}{Count of noneffective cases}
\item{\code{Patients}}{Number of patients in the treatment}
}
}
\details{
\itemize{
\item Data: Aggregate data
\item Participants: 157
\item One row per: 집단
\item Treatment group: \code{Drug}
\item Outcome: \code{cbind(Effective, NotEffective)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{ChemoTHC} of package Stat2Data 2.0.1. Licence: GPL-3.
}
\references{
Sallan SE, Cronin C, Zelen M, Zinberg NE (1980), "Antiemetics in patients receiving chemotherapy for cancer: a randomized comparison of delta-9-tetrahydrocannabinol and prochlorperazine," New England Journal of Medicine, 302(3) p.135-138.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(as.matrix(chemo_nausea_thc[c("Effective", "NotEffective")]))
}
\keyword{datasets}
