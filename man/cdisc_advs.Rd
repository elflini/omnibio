% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{cdisc_advs}
\alias{cdisc_advs}
\docType{data}
\title{CDISC Pilot, Xanomeline in Alzheimer Disease: Vital Signs}
\description{
CDISC 시범자료의 활력징후 분석자료.
}
\usage{cdisc_advs}
\format{
A data frame with 32139 rows and 34 columns:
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
\item{\code{SAFFL}}{Safety Population Flag}
\item{\code{TRTSDT}}{Date of First Exposure to Treatment}
\item{\code{TRTEDT}}{Date of Last Exposure to Treatment}
\item{\code{TRTP}}{Planned Treatment}
\item{\code{TRTPN}}{Planned Treatment (N)}
\item{\code{TRTA}}{Actual Treatment}
\item{\code{TRTAN}}{Actual Treatment (N)}
\item{\code{PARAMCD}}{Parameter Code}
\item{\code{PARAM}}{Parameter}
\item{\code{PARAMN}}{Parameter Number}
\item{\code{ADT}}{Analysis Date}
\item{\code{ADY}}{Analysis Relative Day}
\item{\code{ATPTN}}{Analysis Timepoint (N)}
\item{\code{ATPT}}{Analysis Timepoint}
\item{\code{AVISIT}}{Analysis Visit}
\item{\code{AVISITN}}{Analysis Visit (N)}
\item{\code{AVAL}}{Analysis Value}
\item{\code{BASE}}{Baseline Value}
\item{\code{CHG}}{Change from Baseline}
\item{\code{PCHG}}{Percent Change from Baseline}
\item{\code{VISITNUM}}{Visit Number}
\item{\code{VISIT}}{Visit Name}
\item{\code{VSSEQ}}{Sequence Number}
\item{\code{ANL01FL}}{Analysis Record Flag 01}
\item{\code{ABLFL}}{Baseline Record Flag}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 254
\item One row per: 반복 방문
\item Treatment group: \code{TRTP} (Placebo = 86; Xanomeline High Dose = 84; Xanomeline Low Dose = 84)
\item Identifier: \code{USUBJID}
\item Outcome: \code{AVAL}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{adam_advs} of package safetyData 1.0.0. Licence: MIT.
}
\references{
CDISC Pilot 01 study, released by PHUSE. https://github.com/phuse-org/phuse-scripts
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
tab_describe(subset(cdisc_advs, PARAMCD == "SYSBP" & AVISIT == "Baseline" & ATPT == "AFTER LYING DOWN FOR 5 MINUTES"), "AVAL", by = "TRTP")
}
\keyword{datasets}
