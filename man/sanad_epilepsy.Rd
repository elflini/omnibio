% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{sanad_epilepsy}
\alias{sanad_epilepsy}
\docType{data}
\title{SANAD Epilepsy: Dose Titration and Withdrawal}
\description{
뇌전증에서 carbamazepine과 lamotrigine을 비교. 보정 용량의 반복측정과 치료중단 시간이 있음.
}
\usage{sanad_epilepsy}
\format{
A data frame with 2797 rows and 12 columns:
\describe{
\item{\code{id}}{integer: patient identifier.}
\item{\code{dose}}{numeric: calibrated dose.}
\item{\code{time}}{integer: timing of clinic visit at which dose recorded (days).}
\item{\code{with.time}}{integer: time of drug withdrawal/maximum follow up time (days).}
\item{\code{with.status}}{censoring indicator (1 = withdrawal of randomized drug and 0 = not withdrawn from randomized drug/lost to follow up).}
\item{\code{with.status2}}{censoring indicator (1 = withdrawal of randomized drug due to inadequate seizure control, (2 = withdrawal of randomized drug due to unacceptable adverse effects, and 0 = not withdrawn from randomized drug/lost to follow up).}
\item{\code{with.status.uae}}{1 = withdrawal due to unacceptable adverse effects, 0 = otherwise.}
\item{\code{with.status.isc}}{1 = withdrawal due to inadequate seizure control, 0 = otherwise.}
\item{\code{treat}}{factor: randomized treatment (CBZ or LTG).}
\item{\code{age}}{numeric: age of patient at randomization (years).}
\item{\code{gender}}{factor: gender of patient. F = female, M = male.}
\item{\code{learn.dis}}{factor: learning disability.}
}
}
\details{
\itemize{
\item Data: Individual participant data, part of the trial
\item Participants: 605
\item One row per: 반복 방문
\item Treatment group: \code{treat} (CBZ = 292; LTG = 313)
\item Identifier: \code{id}
\item Outcome: \code{dose ~ time; Surv(with.time, with.status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{epileptic} of package joineR 1.2.9. Licence: GPL-3.
}
\references{
Marson AG, Appleton R, Baker GA, et al. A randomised controlled trial examining longer-term outcomes of standard versus new antiepileptic drugs. The SANAD Trial. Health Tech Assess. 2007; 11(37). Marson AG, Al-Kharusi AM, Alwaidh M, et al. The SANAD study of effectiveness of carbamazepine, gabapentin, lamotrigine, oxcarbazepine, or topiramate for treatment of partial epilepsy: an unblinded randomised controlled trial. Lancet. 2007; 365: 2007-2013. Williamson PR, Kolamunnage-Dona R, Philipson P, Marson AG. Joint modelling of longitudinal and competing risks data. Stats Med. 2008; 27(30): 6426-6438. Source: SANAD Trial Group, University of Liverpool
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(dose ~ treat * time + (1 | id), sanad_epilepsy)
}
\keyword{datasets}
