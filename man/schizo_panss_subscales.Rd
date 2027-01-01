% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{schizo_panss_subscales}
\alias{schizo_panss_subscales}
\docType{data}
\title{Risperidone in Schizophrenia: PANSS Subscales}
\description{
schizo_risperidone 시험들의 PANSS 하위척도 점수. 여러 결과변수를 함께 분석하는 예제.
}
\usage{schizo_panss_subscales}
\format{
A data frame with 1947 rows and 9 columns:
\describe{
\item{\code{Pat.ID}}{The patient ID.}
\item{\code{Treat}}{The treatment indicator, coded as -1 = active control and 1 = Risperidone.}
\item{\code{Invest}}{The ID of the investigator (psychiatrist) who treated the patient.}
\item{\code{Neg}}{The Negative symptoms scale score.}
\item{\code{Exc}}{The Excitement scale score.}
\item{\code{Cog}}{The Cognition scale score.}
\item{\code{Pos}}{The Positive symptoms scale score.}
\item{\code{Dep}}{The Depression scale score.}
\item{\code{Total}}{The Total PANSS score.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 1947
\item One row per: 환자
\item Treatment group: \code{Treat} (-1 = 497; 1 = 1450)
\item Identifier: \code{Pat.ID}
\item Outcome: \code{Total}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{PANSS} of package Surrogate 3.4.6. Licence: GPL (>= 2).
}
\references{
Kay, S.R., Opler, L.A., & Lindenmayer, J.P. (1988). Reliability and validity of the Positive and Negative Syndrome Scale for schizophrenics. Psychiatric Research, 23, 99-110.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(Total ~ Treat, schizo_panss_subscales)
}
\keyword{datasets}
