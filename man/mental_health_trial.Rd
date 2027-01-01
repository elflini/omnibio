% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{mental_health_trial}
\alias{mental_health_trial}
\docType{data}
\title{Mental Health Trial with Informative Dropout}
\description{
만성 정신질환자의 상태를 8주까지 측정. 탈락이 결과와 관련될 수 있어 결측과 결합모형 예제로 쓰임. 원 도움말은 위약과 활성약의 두 군으로 설명하나 자료에는 세 수준이 있음.
}
\usage{mental_health_trial}
\format{
A data frame with 150 rows and 11 columns:
\describe{
\item{\code{id}}{integer: patient identifier.}
\item{\code{Y.t0}}{integer: mental state assessment in week 0. Coded NA if missing.}
\item{\code{Y.t1}}{integer: mental state assessment in week 1. Coded NA if missing.}
\item{\code{Y.t2}}{integer: mental state assessment in week 2. Coded NA if missing.}
\item{\code{Y.t4}}{integer: mental state assessment in week 4. Coded NA if missing.}
\item{\code{Y.t6}}{integer: mental state assessment in week 6. Coded NA if missing.}
\item{\code{Y.t8}}{integer: mental state assessment in week 8. Coded NA if missing.}
\item{\code{treat}}{integer: treatment allocation. Coded as 0 = placebo; 1 = active drug.}
\item{\code{n.obs}}{integer: number of non-missing mental state assessments.}
\item{\code{surv.time}}{numeric: imputed dropout time in weeks. Coded as surv.time = 8.002 for completers.}
\item{\code{cens.ind}}{integer: censoring indicator. Coded as 0 = completer or non-informative dropout; 1 = potentially informative dropout.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 150
\item One row per: 환자
\item Treatment group: \code{treat} (1 = 50; 2 = 50; 3 = 50)
\item Identifier: \code{id}
\item Outcome: \code{cbind(Y.t0, Y.t1, Y.t2, Y.t4, Y.t6, Y.t8); Surv(surv.time, cens.ind)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{mental} of package joineR 1.2.9. Licence: GPL-3.
}
\references{
Henderson R, Diggle PJ, Dobson A. Joint modelling of longitudinal measurements and event time data. Biostatistics. 2000; 1(4): 465-480. Diggle PJ, Farewell D, Henderson R. Longitudinal data with dropout: objectives, assumptions and a proposal (with Discussion). Applied Statistics. 2007; 56: 499-550. Source: Peter J. Diggle (p.diggle@lancaster.ac.uk)
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(surv.time, cens.ind) ~ treat, mental_health_trial)
}
\keyword{datasets}
