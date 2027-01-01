% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{oropharynx}
\alias{oropharynx}
\docType{data}
\title{RTOG Carcinoma of the Oropharynx}
\description{
구인두암 환자 195명에서 방사선 단독과 항암제 병용을 비교한 여섯 기관의 자료.
}
\usage{oropharynx}
\format{
A data frame with 195 rows and 13 columns:
\describe{
\item{\code{Case}}{Case number.}
\item{\code{Inst}}{institution code, from 1 to 6, represents six participating institutions}
\item{\code{Sex}}{1 = male, 2 = female.}
\item{\code{Trt}}{treatment: 1 = standard, 2 = test.}
\item{\code{Grade}}{1 = well differentiated, 2 = moderately differentiated, 3 = poorly differentiated.}
\item{\code{Age}}{in years at time of diagnosis.}
\item{\code{Cond}}{condition: 1 = no disability, 2 = restricted work, 3 = requires assistance with self care, 4 = bed confined.}
\item{\code{Site}}{1 = faucial arch, 2 = tonsillar fossa, 3 = posterior pillar, 4 = pharyngeal tongue, 5 = posterior wall.}
\item{\code{T}}{T staging: 1 = primary tumor measuring 2 cm or less in largest diameter; 2 = primary tumor measuring 2 to 4 cm in largest diameter, minimal infiltration in depth; 3 = primary tumor measuring more than 4 cm; 4 = massive invasive tumor.}
\item{\code{N}}{N staging: 0 = no clinical evidence of node metastases; 1 = single positive node 3 cm or less in diameter, not fixed; 2 = single positive node more than 3 cm in diameter, not fixed; 3 = multiple positive nodes or fixed positive nodes.}
\item{\code{EntryDate}}{Date of entry: Day of year and year.}
\item{\code{Status}}{0 = censored, 1 = dead.}
\item{\code{Time}}{in days from day of diagnosis.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 195
\item One row per: 환자
\item Treatment group: \code{Trt} (1 = 100; 2 = 95)
\item Identifier: \code{Case}
\item Outcome: \code{Surv(Time, Status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{tonsil} of package geecure 1.0-6. Licence: GPL (>= 2).
}
\references{
Kalbfleisch, J. D. and Prentice, R. L. (2002) The Statistical Analysis of Failure Time Data. John Wiley & Sons, New York, 2nd edition.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(Time, Status) ~ Trt, oropharynx)
}
\keyword{datasets}
