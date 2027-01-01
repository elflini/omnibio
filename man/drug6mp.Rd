% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{drug6mp}
\alias{drug6mp}
\docType{data}
\title{6-Mercaptopurine in Acute Leukaemia Remission}
\description{
급성 백혈병 관해 환자 21쌍에서 6-MP와 위약의 재발시간을 비교(Freireich 1963). 한 행이 한 쌍이므로 군별 분석에는 긴 형식 변환이 필요함. 위약군은 모두 재발함. 시간 단위를 원 도움말은 개월로 적었으나, 값이 같은 MASS::gehan의 도움말은 주로 적음.
}
\usage{drug6mp}
\format{
A data frame with 21 rows and 5 columns:
\describe{
\item{\code{pair}}{pair number}
\item{\code{remstat}}{Remission status at randomization (1=partial, 2=complete)}
\item{\code{t1}}{Time to relapse for placebo patients, months}
\item{\code{t2}}{Time to relapse for 6-MP patients, months}
\item{\code{relapse}}{Relapse indicator (0=censored, 1=relapse) for 6-MP patients}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 42
\item One row per: 짝
\item Identifier: \code{pair}
\item Outcome: \code{Surv(t2, relapse); t1}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{drug6mp} of package KMsurv 0.1-6. Licence: GPL (>= 3).
}
\references{
Klein and Moeschberger (1997) Survival Analysis Techniques for Censored and truncated data, Springer. Freireich et al. (1963) Blood 21: 699-716.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
d <- with(drug6mp, data.frame(group = rep(c("Placebo", "6-MP"), each = 21), time = c(t1, t2), event = c(rep(1, 21), relapse)))
fit_km(Surv(time, event) ~ group, d)
}
\keyword{datasets}
