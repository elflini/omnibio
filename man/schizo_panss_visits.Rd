% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{schizo_panss_visits}
\alias{schizo_panss_visits}
\docType{data}
\title{Risperidone in Schizophrenia: PANSS by Week}
\description{
schizo_risperidone 시험들의 주별 PANSS 변화량과 20\% 이상 감소 여부.
}
\usage{schizo_panss_visits}
\format{
A data frame with 2151 rows and 13 columns:
\describe{
\item{\code{Id}}{The patient ID.}
\item{\code{InvestId}}{The ID of the investigator (psychiatrist) who treated the patient.}
\item{\code{Treat}}{The treatment indicator, coded as -1 = placebo and 1 = Risperidone.}
\item{\code{Week1}}{The change in the PANSS score 1 week after starting the treatment (= score at the end of the treatment - score at 1 week after starting the treatment).}
\item{\code{Week2}}{The change in the PANSS score 2 weeks after starting the treatment.}
\item{\code{Week4}}{The change in the PANSS score 4 weeks after starting the treatment.}
\item{\code{Week6}}{The change in the PANSS score 6 weeks after starting the treatment.}
\item{\code{Week8}}{The change in the PANSS score 8 weeks after starting the treatment.}
\item{\code{Week1_bin}}{The dichotomized change in the PANSS score 1 week after starting the treatment (1=a 20\% or higher reduction in PANSS score versus baseline, 0=otherwise).}
\item{\code{Week2_bin}}{The dichotomized change in the PANSS score 2 weeks after starting the treatment.}
\item{\code{Week4_bin}}{The dichotomized change in the PANSS score 4 weeks after starting the treatment.}
\item{\code{Week6_bin}}{The dichotomized change in the PANSS score 6 weeks after starting the treatment.}
\item{\code{Week8_bin}}{The dichotomized change in the PANSS score 8 weeks after starting the treatment.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 2151
\item One row per: 환자
\item Treatment group: \code{Treat} (-1 = 544; 1 = 1607)
\item Identifier: \code{Id}
\item Outcome: \code{cbind(Week1, Week2, Week4, Week6, Week8)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{Schizo_PANSS} of package Surrogate 3.4.6. Licence: GPL (>= 2).
}
\references{
Kay, S.R., Opler, L.A., & Lindenmayer, J.P. (1988). Reliability and validity of the Positive and Negative Syndrome Scale for schizophrenics. Psychiatric Research, 23, 99-110.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
d <- to_long(schizo_panss_visits, paste0("Week", c(1, 2, 4, 6, 8)), id = "Id", times = c(1, 2, 4, 6, 8))
fit_lmm(value ~ Treat * visit + (1 | Id), d)
}
\keyword{datasets}
