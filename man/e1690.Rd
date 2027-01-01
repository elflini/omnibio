% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{e1690}
\alias{e1690}
\docType{data}
\title{ECOG E1690: High-Dose Interferon versus Observation}
\description{
세 군 시험 가운데 고용량 interferon군과 관찰군만 포함. e1684와 변수가 같음.
}
\usage{e1690}
\format{
A data frame with 426 rows and 8 columns:
\describe{
\item{\code{failtime}}{time to relapse in years}
\item{\code{failcens}}{censoring indicator for time to relapse, 0 = did not relapse, 1 = relapsed}
\item{\code{survtime}}{time to death in years}
\item{\code{survcens}}{censoring indicator for time to death, 0 = alive, 1 = dead}
\item{\code{treatment}}{treatment indicator, 0 = observation, 1 = high-dose IFN}
\item{\code{sex}}{gender indicator, 0 = male, 1 = female}
\item{\code{age}}{patient age in years}
\item{\code{node_bin}}{indicator for having more than one cancerous lymph node, 0 = with one or no cancerous lymph nodes, 1 = with more than one cancerous lymph node}
}
}
\details{
\itemize{
\item Data: Individual participant data, part of the trial
\item Participants: 426
\item One row per: 환자
\item Treatment group: \code{treatment} (0 = 211; 1 = 215)
\item Outcome: \code{Surv(failtime, failcens); Surv(survtime, survcens)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{E1690} of package hdbayes 0.2.0. Licence: MIT.
}
\references{
Kirkwood, J. M., Ibrahim, J. G., Sondak, V. K., Richards, J., Flaherty, L. E., Ernstoff, M. S., Smith, T. J., Rao, U., Steele, M., and Blum, R. H. (2000). High- and low-dose interferon alfa-2b in high-risk melanoma: First analysis of intergroup trial E1690/S9111/C9190. Journal of Clinical Oncology, 18(12), 2444–2458.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(failtime, failcens) ~ treatment, e1690)
}
\keyword{datasets}
