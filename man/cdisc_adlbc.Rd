% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{cdisc_adlbc}
\alias{cdisc_adlbc}
\docType{data}
\title{CDISC Pilot, Xanomeline in Alzheimer Disease: Chemistry}
\description{
CDISC 시범자료의 혈액화학 검사 분석자료.
}
\usage{cdisc_adlbc}
\format{
A data frame with 74264 rows and 46 columns:
\describe{
\item{\code{STUDYID}}{Study Identifier}
\item{\code{SUBJID}}{Subject Identifier for the Study}
\item{\code{USUBJID}}{Unique Subject Identifier}
\item{\code{TRTP}}{Planned Treatment}
\item{\code{TRTPN}}{Planned Treatment (N)}
\item{\code{TRTA}}{Actual Treatment}
\item{\code{TRTAN}}{Actual Treatment (N)}
\item{\code{TRTSDT}}{Date of First Exposure to Treatment}
\item{\code{TRTEDT}}{Date of Last Exposure to Treatment}
\item{\code{AGE}}{Age}
\item{\code{AGEGR1}}{Pooled Age Group 1}
\item{\code{AGEGR1N}}{Pooled Age Group 1 (N)}
\item{\code{RACE}}{Race}
\item{\code{RACEN}}{Race (N)}
\item{\code{SEX}}{Sex}
\item{\code{COMP24FL}}{Completers of Week 24 Population Flag}
\item{\code{DSRAEFL}}{Discontinued due to AE?}
\item{\code{SAFFL}}{Safety Population Flag}
\item{\code{AVISIT}}{Analysis Visit}
\item{\code{AVISITN}}{Analysis Visit (N)}
\item{\code{ADY}}{Analysis Relative Day}
\item{\code{ADT}}{Analysis Date}
\item{\code{VISIT}}{Visit Name}
\item{\code{VISITNUM}}{Visit Number}
\item{\code{PARAM}}{Parameter}
\item{\code{PARAMCD}}{Parameter Code}
\item{\code{PARAMN}}{Parameter (N)}
\item{\code{PARCAT1}}{Parameter Category 1}
\item{\code{AVAL}}{Analysis Value}
\item{\code{BASE}}{Baseline Value}
\item{\code{CHG}}{Change from Baseline}
\item{\code{A1LO}}{Analysis Range 1 Lower Limit}
\item{\code{A1HI}}{Analysis Range 1 Upper Limit}
\item{\code{R2A1LO}}{Ratio to Analysis Range 1 Lower Limit}
\item{\code{R2A1HI}}{Ratio to Analysis Range 1 Upper Limit}
\item{\code{BR2A1LO}}{Base Ratio to Analysis Range 1 Lower Lim}
\item{\code{BR2A1HI}}{Base Ratio to Analysis Range 1 Upper Lim}
\item{\code{ANL01FL}}{Analysis Record Flag 1}
\item{\code{ALBTRVAL}}{Amount Threshold Range}
\item{\code{ANRIND}}{Analysis Reference Range Indicator}
\item{\code{BNRIND}}{Baseline Reference Range Indicator}
\item{\code{ABLFL}}{Baseline Record Flag}
\item{\code{AENTMTFL}}{Last value in treatment visit}
\item{\code{LBSEQ}}{Sequence Number}
\item{\code{LBNRIND}}{Reference Range Indicator}
\item{\code{LBSTRESN}}{Numeric Result/Finding in Standard Units}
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
Object \code{adam_adlbc} of package safetyData 1.0.0. Licence: MIT.
}
\references{
CDISC Pilot 01 study, released by PHUSE. https://github.com/phuse-org/phuse-scripts
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
tab_describe(subset(cdisc_adlbc, PARAMCD == "ALT" & trimws(AVISIT) == "Week 24"), "AVAL", by = "TRTP")
}
\keyword{datasets}
