% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{delirium_reduce}
\alias{delirium_reduce}
\docType{data}
\title{REDUCE: Haloperidol for Delirium Prevention in the ICU}
\description{
중환자의 섬망 예방을 위한 haloperidol 시험에서 무작위 추출한 500명. 섬망의 반복 발생, 사망, 퇴실.
}
\usage{delirium_reduce}
\format{
A data frame with 939 rows and 7 columns:
\describe{
\item{\code{id}}{Identification number of a patient}
\item{\code{t.start}}{Start time of the interval (0 or time of last recurrence)}
\item{\code{t.stop}}{Stop time of the interval, either delirium recurrence time or censoring time.}
\item{\code{del}}{Delirium status}
\item{\code{death}}{Death status}
\item{\code{discharge}}{Discharge status}
\item{\code{treatment}}{Treatment indicator, 1 if patient was randomized to receive 2mg of Haloperidol, 0 for control}
}
}
\details{
\itemize{
\item Data: Individual participant data, part of the trial
\item Participants: 500
\item One row per: 재발/관찰 구간
\item Treatment group: \code{treatment} (0 = 254; 1 = 246)
\item Identifier: \code{id}
\item Outcome: \code{Surv(t.start, t.stop, del); Surv(t.stop, death)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{reduce} of package frailtypack 3.8.2. Licence: GPL (>= 2.0).
}
\references{
Van Den Boogaard, M., Slooter, A. J., Bruggemann, R. J., Schoonhoven, L., Beishuizen, A., Vermeijden, J. W., et al. (2018). Effect of haloperidol on survival among critically ill adults with a high risk of delirium: the REDUCE randomized clinical trial. Jama, 319(7), 680-690.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_cox(Surv(t.start, t.stop, del) ~ treatment, delirium_reduce, cluster = "id")
}
\keyword{datasets}
