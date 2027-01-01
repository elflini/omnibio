% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{cdisc_adae}
\alias{cdisc_adae}
\docType{data}
\title{CDISC Pilot, Xanomeline in Alzheimer Disease: ADAE}
\description{
CDISC 시범자료의 이상사례 분석자료. 이상사례가 없는 환자는 들어 있지 않으므로 분모는 cdisc_adsl에서 구해야 함.
}
\usage{cdisc_adae}
\format{
A data frame with 1191 rows and 55 columns:
\describe{
\item{\code{STUDYID}}{Study Identifier}
\item{\code{SITEID}}{Study Site Identifier}
\item{\code{USUBJID}}{Unique Subject Identifier}
\item{\code{TRTA}}{Actual Treatment}
\item{\code{TRTAN}}{Actual Treatment (N)}
\item{\code{AGE}}{Age}
\item{\code{AGEGR1}}{Pooled Age Group 1}
\item{\code{AGEGR1N}}{Pooled Age Group 1 (N)}
\item{\code{RACE}}{Race}
\item{\code{RACEN}}{Race (N)}
\item{\code{SEX}}{Sex}
\item{\code{SAFFL}}{Safety Population Flag}
\item{\code{TRTSDT}}{Date of First Exposure to Treatment}
\item{\code{TRTEDT}}{Date of Last Exposure to Treatment}
\item{\code{ASTDT}}{Analysis Start Date}
\item{\code{ASTDTF}}{Analysis Start Date Imputation Flag}
\item{\code{ASTDY}}{Analysis Start Relative Day}
\item{\code{AENDT}}{Analysis End Date}
\item{\code{AENDY}}{Analysis End Relative Day}
\item{\code{ADURN}}{AE Duration (N)}
\item{\code{ADURU}}{AE Duration Units}
\item{\code{AETERM}}{Reported Term for the Adverse Event}
\item{\code{AELLT}}{Lowest Level Term}
\item{\code{AELLTCD}}{Lowest Level Term Code}
\item{\code{AEDECOD}}{Dictionary-Derived Term}
\item{\code{AEPTCD}}{Preferred Term Code}
\item{\code{AEHLT}}{High Level Term}
\item{\code{AEHLTCD}}{High Level Term Code}
\item{\code{AEHLGT}}{High Level Group Term}
\item{\code{AEHLGTCD}}{High Level Group Term Code}
\item{\code{AEBODSYS}}{Body System or Organ Class}
\item{\code{AESOC}}{Primary System Organ Class}
\item{\code{AESOCCD}}{Primary System Organ Class Code}
\item{\code{AESEV}}{Severity/Intensity}
\item{\code{AESER}}{Serious Event}
\item{\code{AESCAN}}{Involves Cancer}
\item{\code{AESCONG}}{Congenital Anomaly or Birth Defect}
\item{\code{AESDISAB}}{Persist or Signif Disability/Incapacity}
\item{\code{AESDTH}}{Results in Death}
\item{\code{AESHOSP}}{Requires or Prolongs Hospitalization}
\item{\code{AESLIFE}}{Is Life Threatening}
\item{\code{AESOD}}{Occurred with Overdose}
\item{\code{AEREL}}{Causality}
\item{\code{AEACN}}{Action Taken with Study Treatment}
\item{\code{AEOUT}}{Outcome of Adverse Event}
\item{\code{AESEQ}}{Sequence Number}
\item{\code{TRTEMFL}}{Treatment Emergent Analysis Flag}
\item{\code{AOCCFL}}{1st Occurrence of Any AE Flag}
\item{\code{AOCCSFL}}{1st Occurrence of SOC Flag}
\item{\code{AOCCPFL}}{1st Occurrence of Preferred Term Flag}
\item{\code{AOCC02FL}}{1st Occurrence 02 Flag for Serious}
\item{\code{AOCC03FL}}{1st Occurrence 03 Flag for Serious SOC}
\item{\code{AOCC04FL}}{1st Occurrence 04 Flag for Serious PT}
\item{\code{CQ01NAM}}{Customized Query 01 Name}
\item{\code{AOCC01FL}}{1st Occurrence 01 Flag for CQ01}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 225
\item One row per: 이상사례
\item Treatment group: \code{TRTA} (Placebo = 69; Xanomeline High Dose = 79; Xanomeline Low Dose = 77)
\item Identifier: \code{USUBJID}
\item Outcome: \code{AEDECOD}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{adam_adae} of package safetyData 1.0.0. Licence: MIT.
}
\references{
CDISC Pilot 01 study, released by PHUSE. https://github.com/phuse-org/phuse-scripts
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
tab_freq(subset(cdisc_adae, !duplicated(paste(USUBJID, AEBODSYS))), "AEBODSYS")
}
\keyword{datasets}
