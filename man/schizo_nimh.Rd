% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{schizo_nimh}
\alias{schizo_nimh}
\docType{data}
\title{NIMH Schizophrenia Collaborative Study}
\description{
항정신병약 세 가지 또는 위약에 배정된 조현병 환자의 중증도를 6주까지 측정. 자료에는 약물과 위약의 두 군으로 기록됨.
}
\usage{schizo_nimh}
\format{
A data frame with 1603 rows and 9 columns:
\describe{
\item{\code{id}}{a numeric vector indicating the unique patient identifier.}
\item{\code{imps79}}{a numeric vector from item 79 on the Inpatient Multidimensional Psychiatric Scale indicating severity of illness. The scores were applied to be interpreted as follows: 1 = normal, not ill at all, 2 = borderline mentally ill, 3 = mildly ill, 4 = moderately ill, 5 = markedly ill, 6 = severely ill, 7 = among the most extremely ill.}
\item{\code{imps79b}}{a binary version of imps79.}
\item{\code{imps79o}}{an ordinally scaled version of imps79.}
\item{\code{int}}{a numeric vector of ones; used in stand-alone package to indicate intercept.}
\item{\code{TxDrug}}{a numeric vector indicating treatment with drug 1 or placebo 0.}
\item{\code{Week}}{a numeric vector indicating time, in weeks.}
\item{\code{SqrtWeek}}{the square root of the Week variable.}
\item{\code{TxSWeek}}{a variable representing the TxDrug * Week interaction.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 437
\item One row per: 반복 방문
\item Treatment group: \code{TxDrug} (0 = 108; 1 = 329)
\item Identifier: \code{id}
\item Outcome: \code{imps79 ~ Week}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{schizophrenia} of package lme4 2.1-0. Licence: GPL (>= 2).
}
\references{
Hedeker D, Gibbons RD. MIXOR: a computer program for mixed-effects ordinal regression analysis. Computer Methods and Programs in Biomedicine. 1996;49(2):157-176.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
plot_profile(schizo_nimh, time = "Week", outcome = "imps79", group = "TxDrug", id = "id")
}
\keyword{datasets}
