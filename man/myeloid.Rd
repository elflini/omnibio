% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{myeloid}
\alias{myeloid}
\docType{data}
\title{Acute Myeloid Leukemia, Simulated}
\description{
실제 AML 시험을 바탕으로 시간값을 임의 교란한 모의자료. 실제 환자별 결과 재현에 사용하지 않음.
}
\usage{myeloid}
\format{
A data frame with 646 rows and 9 columns:
\describe{
\item{\code{id}}{환자 ID}
\item{\code{trt}}{치료군}
\item{\code{sex}}{성별}
\item{\code{flt3}}{FLT3 변이}
\item{\code{futime}}{사망/추적종료 시간}
\item{\code{death}}{사망 상태 (0=Censored; 1=Death)}
\item{\code{txtime}}{이식까지 시간}
\item{\code{crtime}}{완전반응까지 시간}
\item{\code{rltime}}{재발까지 시간}
}
}
\details{
\itemize{
\item Data: Simulated from a real trial
\item Participants: 646
\item One row per: 환자
\item Treatment group: \code{trt} (A = 317; B = 329)
\item Identifier: \code{id}
\item Outcome: \code{Surv(futime, death)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{myeloid} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
Le-Rademacher JG, Peterson RA, Therneau TM, Sanford BL, Stone RM, Mandrekar SJ. Application of multi-state models in cancer clinical trials. Clin Trials. 2018 Oct; 15 (5):489-498
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(futime, death) ~ trt, myeloid)
}
\keyword{datasets}
