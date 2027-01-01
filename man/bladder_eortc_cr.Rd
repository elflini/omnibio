% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{bladder_eortc_cr}
\alias{bladder_eortc_cr}
\docType{data}
\title{EORTC Bladder Cancer: Competing Risks}
\description{
방광암 EORTC 시험의 일부 환자 396명. 첫 재발과 재발 전 사망이 경쟁 사건.
}
\usage{bladder_eortc_cr}
\format{
A data frame with 396 rows and 13 columns:
\describe{
\item{\code{OBS}}{Observation number}
\item{\code{center}}{Institution number of 24 centers}
\item{\code{surtime}}{Time to event}
\item{\code{status}}{Event indicator(1=recurrence, 2=death before recurrence, 0=no event)}
\item{\code{CHEMO}}{Treatment indicator representing chemotherapy(0=No, 1=Yes)}
\item{\code{AGE}}{Age(0, <= 65 years; 1, > 65 years)}
\item{\code{SEX}}{Sex(0=male, 1=female)}
\item{\code{PRIORREC}}{Prior recurrent rate(0, primary; 1, <= 1/yr; 2, > 1/yr)}
\item{\code{NOTUM}}{Number of tumors(0, single; 1, 2-7 tumors; 2, >= 8 tumors)}
\item{\code{TUM3CM}}{Tumor size(0, < 3cm; 1, >= cm)}
\item{\code{TLOCC}}{T cotegory(0=Ta, 1=T1)}
\item{\code{CIS}}{Carcinoma in situ (0=No, 1=Yes)}
\item{\code{GLOCAL}}{G grage(0=G1, 1=G2, 2=G3)}
}
}
\details{
\itemize{
\item Data: Individual participant data, part of the trial
\item Participants: 396
\item One row per: 환자
\item Treatment group: \code{CHEMO} (0 = 66; 1 = 330)
\item Identifier: \code{OBS}
\item Outcome: \code{Surv(surtime, factor(status))}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{bladder} of package frailtyHL 2.3. Licence: Unlimited.
}
\references{
Sylvester, R., van der Meijden, A.P.M., Oosterlinck, W., Witjes, J., Bouffioux, C., Denis, L., Newling, D.W.W. and Kurth, K. (2006). Predicting recurrence and progression in individual patients with stage Ta T1 bladder cancer using EORTC risk tables: a combined analysis of 2596 patients from seven EORTC trials. European Urology, 49, 466-477. Ha, I.D., Sylvester, R., Legrand, C. and MacKenzie, G. (2011). Frailty modelling for survival data from multi-centre clinical trials. Statistics in Medicine, 30, 28-37.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_cif(Surv(surtime, factor(status)) ~ CHEMO, bladder_eortc_cr)
}
\keyword{datasets}
