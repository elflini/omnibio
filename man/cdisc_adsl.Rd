% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{cdisc_adsl}
\alias{cdisc_adsl}
\docType{data}
\title{CDISC Pilot, Xanomeline in Alzheimer Disease: ADSL}
\description{
알츠하이머병 xanomeline 패치 시험의 CDISC 시범자료. 대상자 수준 분석자료(ADaM ADSL). 다른 cdisc_ 자료와 USUBJID로 연결.
}
\usage{cdisc_adsl}
\format{
A data frame with 254 rows and 48 columns:
\describe{
\item{\code{STUDYID}}{Study Identifier}
\item{\code{USUBJID}}{Unique Subject Identifier}
\item{\code{SUBJID}}{Subject Identifier for the Study}
\item{\code{SITEID}}{Study Site Identifier}
\item{\code{SITEGR1}}{Pooled Site Group 1}
\item{\code{ARM}}{Description of Planned Arm}
\item{\code{TRT01P}}{Planned Treatment for Period 01}
\item{\code{TRT01PN}}{Planned Treatment for Period 01 (N)}
\item{\code{TRT01A}}{Actual Treatment for Period 01}
\item{\code{TRT01AN}}{Actual Treatment for Period 01 (N)}
\item{\code{TRTSDT}}{Date of First Exposure to Treatment}
\item{\code{TRTEDT}}{Date of Last Exposure to Treatment}
\item{\code{TRTDUR}}{Duration of Treatment (days)}
\item{\code{AVGDD}}{Avg Daily Dose (as planned)}
\item{\code{CUMDOSE}}{Cumulative Dose (as planned)}
\item{\code{AGE}}{Age}
\item{\code{AGEGR1}}{Pooled Age Group 1}
\item{\code{AGEGR1N}}{Pooled Age Group 1 (N)}
\item{\code{AGEU}}{Age Units}
\item{\code{RACE}}{Race}
\item{\code{RACEN}}{Race (N)}
\item{\code{SEX}}{Sex}
\item{\code{ETHNIC}}{Ethnicity}
\item{\code{SAFFL}}{Safety Population Flag}
\item{\code{ITTFL}}{Intent-To-Treat Population Flag}
\item{\code{EFFFL}}{Efficacy Population Flag}
\item{\code{COMP8FL}}{Completers of Week 8 Population Flag}
\item{\code{COMP16FL}}{Completers of Week 16 Population Flag}
\item{\code{COMP24FL}}{Completers of Week 24 Population Flag}
\item{\code{DISCONFL}}{Did the Subject Discontinue the Study?}
\item{\code{DSRAEFL}}{Discontinued due to AE?}
\item{\code{DTHFL}}{Subject Died?}
\item{\code{BMIBL}}{Baseline BMI (kg/m^2)}
\item{\code{BMIBLGR1}}{Pooled Baseline BMI Group 1}
\item{\code{HEIGHTBL}}{Baseline Height (cm)}
\item{\code{WEIGHTBL}}{Baseline Weight (kg)}
\item{\code{EDUCLVL}}{Years of Education}
\item{\code{DISONSDT}}{Date of Onset of Disease}
\item{\code{DURDIS}}{Duration of Disease (Months)}
\item{\code{DURDSGR1}}{Pooled Disease Duration Group 1}
\item{\code{VISIT1DT}}{Date of Visit 1}
\item{\code{RFSTDTC}}{Subject Reference Start Date/Time}
\item{\code{RFENDTC}}{Subject Reference End Date/Time}
\item{\code{VISNUMEN}}{End of Trt Visit (Vis 12 or Early Term.)}
\item{\code{RFENDT}}{Date of Discontinuation/Completion}
\item{\code{DCDECOD}}{Standardized Disposition Term}
\item{\code{DCREASCD}}{Reason for Discontinuation}
\item{\code{MMSETOT}}{MMSE Total}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 254
\item One row per: 환자
\item Treatment group: \code{TRT01P} (Placebo = 86; Xanomeline High Dose = 84; Xanomeline Low Dose = 84)
\item Identifier: \code{USUBJID}
\item Outcome: \code{DCDECOD}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{adam_adsl} of package safetyData 1.0.0. Licence: MIT.
}
\references{
CDISC Pilot 01 study, released by PHUSE. https://github.com/phuse-org/phuse-scripts
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
tab_one(cdisc_adsl, c("AGE", "SEX", "MMSETOT"), by = "TRT01P")
}
\keyword{datasets}
