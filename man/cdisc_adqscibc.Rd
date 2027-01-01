% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{cdisc_adqscibc}
\alias{cdisc_adqscibc}
\docType{data}
\title{CDISC Pilot, Xanomeline in Alzheimer Disease: CIBIC+}
\description{
CDISC 시범자료의 임상 전반 인상 평가.
}
\usage{cdisc_adqscibc}
\format{
A data frame with 730 rows and 36 columns:
\describe{
\item{\code{STUDYID}}{Study Identifier}
\item{\code{SITEID}}{Study Site Identifier}
\item{\code{SITEGR1}}{Pooled Site Group 1}
\item{\code{USUBJID}}{Unique Subject Identifier}
\item{\code{TRTSDT}}{Date of First Exposure to Treatment}
\item{\code{TRTEDT}}{Date of Last Exposure to Treatment}
\item{\code{TRTP}}{Planned Treatment}
\item{\code{TRTPN}}{Planned Treatment (N)}
\item{\code{AGE}}{Age}
\item{\code{AGEGR1}}{Pooled Age Group 1}
\item{\code{AGEGR1N}}{Pooled Age Group 1 (N)}
\item{\code{RACE}}{Race}
\item{\code{RACEN}}{Race (N)}
\item{\code{SEX}}{Sex}
\item{\code{ITTFL}}{Intent-to-Treat Population Flag}
\item{\code{EFFFL}}{Efficacy Population Flag}
\item{\code{COMP24FL}}{Completers of Week 24 Population Flag}
\item{\code{AVISIT}}{Analysis Visit}
\item{\code{AVISITN}}{Analysis Visit (N)}
\item{\code{VISIT}}{Visit Name}
\item{\code{VISITNUM}}{Visit Number}
\item{\code{ADY}}{Analysis Relative Day}
\item{\code{ADT}}{Analysis Date}
\item{\code{PARAMCD}}{Parameter Code}
\item{\code{PARAM}}{Parameter}
\item{\code{PARAMN}}{Parameter (N)}
\item{\code{AVAL}}{Analysis Value}
\item{\code{ANL01FL}}{Analysis Record Flag 01}
\item{\code{DTYPE}}{Derivation Type}
\item{\code{AWRANGE}}{Analysis Window Valid Relative Range}
\item{\code{AWTARGET}}{Analysis Window Target}
\item{\code{AWTDIFF}}{Analysis Window Diff from Target}
\item{\code{AWLO}}{Analysis Window Beginning Timepoint}
\item{\code{AWHI}}{Analysis Window Ending Timepoint}
\item{\code{AWU}}{Analysis Window Unit}
\item{\code{QSSEQ}}{Sequence Number}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 236
\item One row per: 반복 방문
\item Treatment group: \code{TRTP} (Placebo = 80; Xanomeline High Dose = 75; Xanomeline Low Dose = 81)
\item Identifier: \code{USUBJID}
\item Outcome: \code{AVAL}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{adam_adqscibc} of package safetyData 1.0.0. Licence: MIT.
}
\references{
CDISC Pilot 01 study, released by PHUSE. https://github.com/phuse-org/phuse-scripts
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_kruskal(AVAL ~ TRTP, subset(cdisc_adqscibc, AVISIT == "Week 24" & ANL01FL == "Y"))
}
\keyword{datasets}
