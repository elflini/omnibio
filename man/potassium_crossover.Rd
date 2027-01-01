% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{potassium_crossover}
\alias{potassium_crossover}
\docType{data}
\title{Potassium Supplementation and Aldosterone, Crossover}
\description{
칼륨 보충과 위약의 교차시험. 일부 변수의 정의와 단위가 원 도움말에 비어 있음.
}
\usage{potassium_crossover}
\format{
A data frame with 50 rows and 7 columns:
\describe{
\item{\code{id}}{patient identifier.}
\item{\code{sequence}}{treatment group to which the patient has been randomized.}
\item{\code{period}}{time period.}
\item{\code{treatment}}{treatment during the time period.}
\item{\code{auc}}{area under the curve of ?? during the time period.}
\item{\code{bsauc}}{??}
\item{\code{aldo}}{??}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 25
\item One row per: 투여 기간
\item Treatment group: \code{treatment} (A = 25; B = 25)
\item Identifier: \code{id}
\item Outcome: \code{aldo; auc}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{potassiumSingleL} of package LMMstar 1.1.0. Licence: GPL-3.
}
\references{
Dreier et al. Effect of increased potassium intake on the reninangiotensinaldosterone system and subcutaneous resistance arteries: a randomized crossover study, Nephrol Dial Transplant (2020) 110. doi: 10.1093/ndt/gfaa114
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(aldo ~ treatment + (1 | id), potassium_crossover)
}
\keyword{datasets}
