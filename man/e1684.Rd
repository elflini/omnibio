% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{e1684}
\alias{e1684}
\docType{data}
\title{ECOG E1684: High-Dose Interferon in Melanoma}
\description{
고위험 흑색종 절제 환자에서 고용량 interferon과 관찰을 비교. e1690의 과거자료로 쓰임. 추적 후반 생존곡선이 평탄해 완치모형 예제로도 쓰임.
}
\usage{e1684}
\format{
A data frame with 262 rows and 8 columns:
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
\item Participants: 262
\item One row per: 환자
\item Treatment group: \code{treatment} (0 = 128; 1 = 134)
\item Outcome: \code{Surv(failtime, failcens); Surv(survtime, survcens)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{E1684} of package hdbayes 0.2.0. Licence: MIT.
}
\references{
Kirkwood, J. M., Strawderman, M. H., Ernstoff, M. S., Smith, T. J., Borden, E. C., and Blum, R. H. (1996). Interferon alfa-2b adjuvant therapy of high-risk resected cutaneous melanoma: The Eastern Cooperative Oncology Group trial EST 1684. Journal of Clinical Oncology, 14(1), 7–17.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(failtime, failcens) ~ treatment, e1684)
}
\keyword{datasets}
