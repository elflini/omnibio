% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{antidepressant}
\alias{antidepressant}
\docType{data}
\title{Antidepressant Trial for Missing-Data Methods}
\description{
실제 항우울제 시험을 가려서 공개한 자료. 8주 자료가 삭제되었고 약물군은 세 활성군에서 무작위로 뽑아 만든 것이므로 원 시험의 효과로 해석하지 않음.
}
\usage{antidepressant}
\format{
A data frame with 608 rows and 11 columns:
\describe{
\item{\code{PATIENT}}{patients IDs.}
\item{\code{HAMATOTL}}{total score Hamilton Anxiety Rating Scale.}
\item{\code{PGIIMP}}{patient's Global Impression of Improvement Rating Scale.}
\item{\code{RELDAYS}}{number of days between visit and baseline.}
\item{\code{VISIT}}{post-baseline visit. Has levels 4,5,6,7.}
\item{\code{THERAPY}}{the treatment group variable. It is equal to PLACEBO for observations from the placebo arm, or DRUG for observations from the active arm.}
\item{\code{GENDER}}{patient's gender.}
\item{\code{POOLINV}}{pooled investigator.}
\item{\code{BASVAL}}{baseline outcome value.}
\item{\code{HAMDTL17}}{Hamilton 17-item rating scale value.}
\item{\code{CHANGE}}{change from baseline in the Hamilton 17-item rating scale.}
}
}
\details{
\itemize{
\item Data: Real trial data altered before release
\item Participants: 172
\item One row per: 반복 방문
\item Treatment group: \code{THERAPY} (DRUG = 84; PLACEBO = 88)
\item Identifier: \code{PATIENT}
\item Outcome: \code{HAMDTL17 ~ RELDAYS}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{antidepressant_data} of package rbmi 1.7.1. Licence: Apache License (>= 2).
}
\references{
Goldstein, Lu, Detke, Wiltse, Mallinckrodt, Demitrack. Duloxetine in the treatment of depression: a double-blind placebo-controlled comparison with paroxetine. J Clin Psychopharmacol 2004;24: 389-399.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(HAMDTL17 ~ THERAPY * RELDAYS + (1 | PATIENT), antidepressant)
}
\keyword{datasets}
