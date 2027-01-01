% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{sanad_qol}
\alias{sanad_qol}
\docType{data}
\title{SANAD Epilepsy: Quality of Life}
\description{
sanad_epilepsy와 같은 시험의 544명. 불안, 우울, 부작용 점수의 반복측정.
}
\usage{sanad_qol}
\format{
A data frame with 1852 rows and 9 columns:
\describe{
\item{\code{id}}{patients identifier; in total there are 544 patients.}
\item{\code{with.time}}{number of days between registration and the earlier of treatment failure or study analysis time.}
\item{\code{trt}}{a factor with levels CBZ and LTG denoting carbamazepine and lamotrigine, respectively.}
\item{\code{with.status}}{the reason for treatment failure. Coded as 0=censored; 1=unacceptable adverse effects; 2=inadequate seizure control.}
\item{\code{time}}{the time the quality of life measures were recorded (days). The first measurement for each subject is the baseline measurement, however there was variability between the time taken to return the questionnaires; hence the reason this is non-zero. Similarly, the second, third, and fourth follow-up times, which were scheduled for 3-months, 1-year, and 2-years, respectively, also had variability in completion times.}
\item{\code{anxiety}}{a continuous measure of anxiety, as defined according to the NEWQOL (Newly Diagnosed Epilepsy Quality of Life) assessment. Higher scores are indicative of worse QoL.}
\item{\code{depress}}{a continuous measure of depression, as defined according to the NEWQOL (Newly Diagnosed Epilepsy Quality of Life) assessment. Higher scores are indicative of worse QoL.}
\item{\code{aep}}{a continuous measure of the Liverpool Adverse Events Profile (AEP), as defined according to the NEWQOL (Newly Diagnosed Epilepsy Quality of Life) assessment. Higher scores are indicative of worse QoL.}
\item{\code{with.status2}}{a binary indicator of composite treatment failure (for any reason), coded status2=1, or right-censoring status2=0.}
}
}
\details{
\itemize{
\item Data: Individual participant data, part of the trial
\item Participants: 544
\item One row per: 반복 방문
\item Treatment group: \code{trt} (CBZ = 280; LTG = 264)
\item Identifier: \code{id}
\item Outcome: \code{anxiety ~ time; Surv(with.time, with.status2)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{epileptic.qol} of package joineRML 0.4.9. Licence: GPL-3.
}
\references{
Jacoby A, Sudell M, Tudur Smith C, et al. Quality-of-life outcomes of initiating treatment with standard and newer antiepileptic drugs in adults with new-onset epilepsy: Findings from the SANAD trial. Epilepsia. 2015; 56(3): 460-472. Marson AG, Appleton R, Baker GA, et al. A randomised controlled trial examining longer-term outcomes of standard versus new antiepileptic drugs. The SANAD Trial. Health Technology Assessment. 2007; 11(37). Marson AG, Al-Kharusi AM, Alwaidh M, et al. The SANAD study of effectiveness of carbamazepine, gabapentin, lamotrigine, oxcarbazepine, or topiramate for treatment of partial epilepsy: an unblinded randomised controlled trial. Lancet. 2007; 365: 2007-2013. Abetz L, Jacoby A, Baker GA, et al. Patient-based assessments of quality of life in newly diagnosed epilepsy patients: validation of the NEWQOL. Epilepsia. 2000; 41: 1119-1128. Source: SANAD Trial: University of Liverpool. See Jacoby et al. (2015).
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(anxiety ~ trt * time + (1 | id), sanad_qol)
}
\keyword{datasets}
