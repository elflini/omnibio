% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{cdisc_adtte}
\alias{cdisc_adtte}
\docType{data}
\title{CDISC Pilot, Xanomeline in Alzheimer Disease: ADTTE}
\description{
CDISC 시범자료의 사건까지 시간 자료. CNSR은 1이 중도절단이므로 일반적인 사건 지시변수와 반대임.
}
\usage{cdisc_adtte}
\format{
A data frame with 254 rows and 26 columns:
\describe{
\item{\code{STUDYID}}{Study Identifier}
\item{\code{SITEID}}{Study Site Identifier}
\item{\code{USUBJID}}{Unique Subject Identifier}
\item{\code{AGE}}{Age}
\item{\code{AGEGR1}}{Pooled Age Group 1}
\item{\code{AGEGR1N}}{Pooled Age Group 1 (N)}
\item{\code{RACE}}{Race}
\item{\code{RACEN}}{Race (N)}
\item{\code{SEX}}{Sex}
\item{\code{TRTSDT}}{Date of First Exposure to Treatment}
\item{\code{TRTEDT}}{Date of Last Exposure to Treatment}
\item{\code{TRTDUR}}{Duration of treatment (days)}
\item{\code{TRTP}}{Planned Treatment}
\item{\code{TRTA}}{Actual Treatment}
\item{\code{TRTAN}}{Actual Treatment (N)}
\item{\code{PARAM}}{Parameter Description}
\item{\code{PARAMCD}}{Parameter Code}
\item{\code{AVAL}}{Analysis Value}
\item{\code{STARTDT}}{Time to Event Origin Date for Subject}
\item{\code{ADT}}{Analysis Date}
\item{\code{CNSR}}{Censor}
\item{\code{EVNTDESC}}{Event or Censoring Description}
\item{\code{SRCDOM}}{Source Domain}
\item{\code{SRCVAR}}{Source Variable}
\item{\code{SRCSEQ}}{Source Sequence Number}
\item{\code{SAFFL}}{Safety Population Flag}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 254
\item One row per: 환자
\item Treatment group: \code{TRTP} (Placebo = 86; Xanomeline High Dose = 84; Xanomeline Low Dose = 84)
\item Identifier: \code{USUBJID}
\item Outcome: \code{Surv(AVAL, CNSR == 0)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{adam_adtte} of package safetyData 1.0.0. Licence: MIT.
}
\references{
CDISC Pilot 01 study, released by PHUSE. https://github.com/phuse-org/phuse-scripts
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(AVAL, CNSR == 0) ~ TRTP, cdisc_adtte)
}
\keyword{datasets}
