% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{ist}
\alias{ist}
\docType{data}
\title{International Stroke Trial (Version 2)}
\description{
급성 뇌졸중 환자 19,435명을 아스피린(RXASP)과 헤파린(RXHEP)에 요인설계로 배정한 대규모 시험. 헤파린 중간 용량은 예비단계에서 H, 본시험에서 M으로 기록됨. 결측은 NA가 아니라 빈 문자로 기록된 열이 많고, 심방세동(RATRIAL)은 예비단계 984명에서 수집되지 않음.
}
\usage{ist}
\format{
A data frame with 19435 rows and 112 columns:
\describe{
\item{\code{HOSPNUM}}{Randomisation data: Hospital number}
\item{\code{RDELAY}}{Randomisation data: Delay between stroke and randomisation in hours}
\item{\code{RCONSC}}{Randomisation data: Conscious state at randomisation (F - fully alert, D - drowsy, U - unconscious)}
\item{\code{SEX}}{Randomisation data: M=male; F=female}
\item{\code{AGE}}{Randomisation data: Age in years}
\item{\code{RSLEEP}}{Randomisation data: Symptoms noted on waking (Y/N)}
\item{\code{RATRIAL}}{Randomisation data: Atrial fibrillation (Y/N); not coded for pilot phase - 984 patients}
\item{\code{RCT}}{Randomisation data: CT before randomisation (Y/N)}
\item{\code{RVISINF}}{Randomisation data: Infarct visible on CT (Y/N)}
\item{\code{RHEP24}}{Randomisation data: Heparin within 24 hours prior to randomisation (Y/N)}
\item{\code{RASP3}}{Randomisation data: Aspirin within 3 days prior to randomisation (Y/N)}
\item{\code{RSBP}}{Randomisation data: Systolic blood pressure at randomisation (mmHg)}
\item{\code{RDEF1}}{Randomisation data: Face deficit (Y/N/C=can't assess)}
\item{\code{RDEF2}}{Randomisation data: Arm/hand deficit (Y/N/C=can't assess)}
\item{\code{RDEF3}}{Randomisation data: Leg/foot deficit (Y/N/C=can't assess)}
\item{\code{RDEF4}}{Randomisation data: Dysphasia (Y/N/C=can't assess)}
\item{\code{RDEF5}}{Randomisation data: Hemianopia (Y/N/C=can't assess)}
\item{\code{RDEF6}}{Randomisation data: Visuospatial disorder (Y/N/C=can't assess)}
\item{\code{RDEF7}}{Randomisation data: Brainstem/cerebellar signs (Y/N/C=can't assess)}
\item{\code{RDEF8}}{Randomisation data: Other deficit (Y/N/C=can't assess)}
\item{\code{STYPE}}{Randomisation data: Stroke subtype (TACS/PACS/POCS/LACS/other)}
\item{\code{RDATE}}{Randomisation data: Date of randomisation}
\item{\code{HOURLOCAL}}{Randomisation data: Local time – hours}
\item{\code{MINLOCAL}}{Randomisation data: Local time – minutes}
\item{\code{DAYLOCAL}}{Randomisation data: Estimate of local day of week (assuming RDATE is Oxford)}
\item{\code{RXASP}}{Randomisation data: Trial aspirin allocated (Y/N)}
\item{\code{RXHEP}}{Randomisation data: Trial heparin allocated (M/L/N) \\[M is coded as H=high in pilot\\]}
\item{\code{DASP14}}{Data collected on 14 day/discharge form about treatments given in hospital: Aspirin given for 14 days or till death or discharge (Y/N)}
\item{\code{DASPLT}}{Data collected on 14 day/discharge form about treatments given in hospital: Discharged on long term aspirin (Y/N)}
\item{\code{DLH14}}{Data collected on 14 day/discharge form about treatments given in hospital: Low dose heparin given for 14 days or till death/discharge (Y/N)}
\item{\code{DMH14}}{Data collected on 14 day/discharge form about treatments given in hospital: Date of Major non-cerebral haemorrhage (yyyy/mm/dd)}
\item{\code{DHH14}}{Data collected on 14 day/discharge form about treatments given in hospital: Medium dose heparin given for 14 days etc in pilot (combine with above)}
\item{\code{ONDRUG}}{Data collected on 14 day/discharge form about treatments given in hospital: Estimate of time in days on trial treatment}
\item{\code{DSCH}}{Data collected on 14 day/discharge form about treatments given in hospital: Non trial subcutaneous heparin (Y/N)}
\item{\code{DIVH}}{Data collected on 14 day/discharge form about treatments given in hospital: Non trial intravenous heparin (Y/N)}
\item{\code{DAP}}{Data collected on 14 day/discharge form about treatments given in hospital: Non trial antiplatelet drug (Y/N)}
\item{\code{DOAC}}{Data collected on 14 day/discharge form about treatments given in hospital: Other anticoagulants (Y/N)}
\item{\code{DGORM}}{Data collected on 14 day/discharge form about treatments given in hospital: Glycerol or manitol (Y/N)}
\item{\code{DSTER}}{Data collected on 14 day/discharge form about treatments given in hospital: Steroids (Y/N)}
\item{\code{DCAA}}{Data collected on 14 day/discharge form about treatments given in hospital: Calcium antagonists (Y/N)}
\item{\code{DHAEMD}}{Data collected on 14 day/discharge form about treatments given in hospital: Haemodilution (Y/N)}
\item{\code{DCAREND}}{Data collected on 14 day/discharge form about treatments given in hospital: Carotid surgery (Y/N)}
\item{\code{DTHROMB}}{Data collected on 14 day/discharge form about treatments given in hospital: Thrombolysis (Y/N)}
\item{\code{DMAJNCH}}{Data collected on 14 day/discharge form about treatments given in hospital: Major non-cerebral haemorrhage (Y/N)}
\item{\code{DMAJNCHD}}{Data collected on 14 day/discharge form about treatments given in hospital: Date of Major non-cerebral haemorrhage (yyyy/mm/dd)}
\item{\code{DMAJNCHX}}{Data collected on 14 day/discharge form about treatments given in hospital: Comment of Major non-cerebral haemorrhage}
\item{\code{DSIDE}}{Data collected on 14 day/discharge form about treatments given in hospital: Other side effect (Y/N)}
\item{\code{DSIDED}}{Data collected on 14 day/discharge form about treatments given in hospital: Date of Other side effect}
\item{\code{DSIDEX}}{Data collected on 14 day/discharge form about treatments given in hospital: Comment of Other side effect}
\item{\code{DDIAGISC}}{Final diagnosis of initial event: Ischaemic stroke}
\item{\code{DDIAGHA}}{Final diagnosis of initial event: Haemorrhagic stroke}
\item{\code{DDIAGUN}}{Final diagnosis of initial event: Indeterminate stroke}
\item{\code{DNOSTRK}}{Final diagnosis of initial event: Not a stroke}
\item{\code{DNOSTRKX}}{Final diagnosis of initial event: Comment on Not a stroke}
\item{\code{DRSISC}}{Recurrent stroke within 14 days: Ischaemic recurrent stroke}
\item{\code{DRSISCD}}{Recurrent stroke within 14 days: Date of Ischaemic recurrent stroke (yyyy/mm/dd)}
\item{\code{DRSH}}{Recurrent stroke within 14 days: Haemorrhagic stroke}
\item{\code{DRSHD}}{Recurrent stroke within 14 days: Date of Haemorrhagic stroke (yyyy/mm/dd)}
\item{\code{DRSUNK}}{Recurrent stroke within 14 days: Unknown type}
\item{\code{DRSUNKD}}{Recurrent stroke within 14 days: Date of Unknown type (yyyy/mm/dd)}
\item{\code{DPE}}{Other events within 14 days: Pulmonary embolism}
\item{\code{DPED}}{Other events within 14 days: Date of Pulmonary embolism (yyyy/mm/dd)}
\item{\code{DALIVE}}{Recurrent stroke within 14 days: Discharged alive from hospital}
\item{\code{DALIVED}}{Recurrent stroke within 14 days: Date Discharged alive from hospital}
\item{\code{DPLACE}}{Other events within 14 days: Discharge destination (A-Home /B-Relatives home /C-Residential care /D-Nursing home /E-Other hospital departments /U-Unknown)}
\item{\code{DDEAD}}{Other events within 14 days: Dead on discharge form}
\item{\code{DDEADD}}{Date of dead on discharge form (yyyy/mm/dd); NOTE: this death is not necessarily within 14 days of randomisation}
\item{\code{DDEADC}}{Other events within 14 days: Cause of death (1-Initial stroke/2-Recurrent stroke (ischaemic or unknown /3-Recurrent stroke (haemorrhagic)/4-Pneumonia /5-Coronary heart disease/6-Pulmonary embolism /7-Other vascular or unknown/8-Non-vascular/0-unknown)}
\item{\code{DDEADX}}{Other events within 14 days: Comment on death}
\item{\code{FDEAD}}{Data collected at 6 months: Dead at six month follow-up (Y/N)}
\item{\code{FLASTD}}{Data collected at 6 months: Date of last contact}
\item{\code{FDEADD}}{Data collected at 6 months: Date of death; NOTE: this death is not necessarily within 6 months of randomisation}
\item{\code{FDEADC}}{Data collected at 6 months: Cause of death (1-Initial stroke /2-Recurrent stroke (ischaemic or unknown) /3-Recurrent stroke (haemorrhagic) /4-Pneumonia /5-Coronary heart disease /6-Pulmonary embolism /7-Other vascular or unknown /8-Non-vascular /0-unknown)}
\item{\code{FDEADX}}{Data collected at 6 months: Comment on death}
\item{\code{FRECOVER}}{Data collected at 6 months: Fully recovered at 6 month follow-up (Y/N)}
\item{\code{FDENNIS}}{Data collected at 6 months: Dependent at 6 month follow-up (Y/N)}
\item{\code{FPLACE}}{Data collected at 6 months: Place of residance at 6 month follow-up ( A-Home /B-Relatives home /C-Residential care /D-Nursing home /E-Other hospital departments /U-Unknown)}
\item{\code{FAP}}{Data collected at 6 months: On antiplatelet drugs}
\item{\code{FOAC}}{Data collected at 6 months: On anticoagulants}
\item{\code{FU1_RECD}}{Other data and derived variables: Date discharge form received}
\item{\code{FU2_DONE}}{Other data and derived variables: Date 6 month follow-up done}
\item{\code{COUNTRY}}{Other data and derived variables: Abbreviated country code}
\item{\code{CNTRYNUM}}{Other data and derived variables: Country code}
\item{\code{FU1_COMP}}{Other data and derived variables: Date discharge form completed}
\item{\code{NCCODE}}{Other data and derived variables: Coding of compliance (see Table 3) doi:#110.1186/1745-6215-13-24doi:10.1186/1745-6215-13-24}
\item{\code{CMPLASP}}{Other data and derived variables: Compliant for aspirin}
\item{\code{CMPLHEP}}{Other data and derived variables: Compliant for heparin}
\item{\code{DIED}}{Other data and derived variables: Indicator variable for death (1=died; 0=did not die)}
\item{\code{TD}}{Other data and derived variables: Time of death or censoring in days}
\item{\code{EXPDD}}{Other data and derived variables: Predicted probability of death/dependence at 6 month}
\item{\code{EXPD6}}{Other data and derived variables: Predicted probability of death at 6 month}
\item{\code{EXPD14}}{Other data and derived variables: Predicted probability of death at 14 days}
\item{\code{SET14D}}{Other data and derived variables: Know to be dead or alive at 14 days (1=Yes, 0=No); this does not necessarily mean that we know outcome at 6 monts – see OCCODE for this}
\item{\code{ID14}}{Other data and derived variables: Indicator of death at 14 days}
\item{\code{OCCODE}}{Other data and derived variables: Six month outcome ( 1-dead /2-dependent /3-not recovered /4-recovered /8 or 9 – missing status}
\item{\code{DEAD1}}{Indicator variables for specific causes of death: Initial stroke}
\item{\code{DEAD2}}{Indicator variables for specific causes of death: Reccurent ischaemic/unknown stroke}
\item{\code{DEAD3}}{Indicator variables for specific causes of death: Reccurent haemorrhagic stroke}
\item{\code{DEAD4}}{Indicator variables for specific causes of death: Pneumonia}
\item{\code{DEAD5}}{Indicator variables for specific causes of death: Coronary heart disease}
\item{\code{DEAD6}}{Indicator variables for specific causes of death: Pulmonary embolism}
\item{\code{DEAD7}}{Indicator variables for specific causes of death: Other vascular or unknown}
\item{\code{DEAD8}}{Indicator variables for specific causes of death: Non vascular}
\item{\code{H14}}{Indicator variables for specific causes of death: Cerebral bleed/heamorrhagic stroke within 14 days; this is slightly wider definition than DRSH an is used for analysis of cerebral bleeds}
\item{\code{ISC14}}{Indicator variables for specific causes of death: Indicator of ischaemic stroke within 14 days}
\item{\code{NK14}}{Indicator variables for specific causes of death: Indicator of indeterminate stroke within 14 days}
\item{\code{STRK14}}{Indicator variables for specific causes of death: Indicator of any stroke within 14 days}
\item{\code{HTI14}}{Indicator variables for specific causes of death: Indicator of haemorrhagic transformation within 14 days}
\item{\code{PE14}}{Indicator variables for specific causes of death: Indicator of pulmonary embolism within 14 days}
\item{\code{DVT14}}{Indicator variables for specific causes of death: Indicator of deep vein thrombosis on discharge form}
\item{\code{TRAN14}}{Indicator variables for specific causes of death: Indicator of major non-cerebral bleed within 14 days}
\item{\code{NCB14}}{Indicator variables for specific causes of death: Indicator of any non-cerebral bleed within 14 days}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 19435
\item One row per: 환자
\item Treatment group: \code{RXASP} (N = 9715; Y = 9720)
\item Outcome: \code{FDEAD; OCCODE}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{IST} of package RESIDE 0.4.0. Licence: ODC-By 1.0 (data).
}
\references{
Sandercock P, Niewada M, Czlonkowska A. International Stroke Trial database (version 2) [dataset]. University of Edinburgh, Department of Clinical Neurosciences; 2011. doi:10.7488/ds/104. Sandercock PAG, Niewada M, Czlonkowska A. The International Stroke Trial database. Trials. 2011;12:101. doi:10.1186/1745-6215-12-101
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(FDEAD ~ RXASP, ist)
}
\keyword{datasets}
