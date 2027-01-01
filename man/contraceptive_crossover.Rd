% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{contraceptive_crossover}
\alias{contraceptive_crossover}
\docType{data}
\title{Drug Interaction with Oral Contraceptives}
\description{
여성 22명의 2기 교차시험. 병용 약물이 경구피임약 생체이용률에 미치는 영향을 평가.
}
\usage{contraceptive_crossover}
\format{
A data frame with 44 rows and 6 columns:
\describe{
\item{\code{ID}}{ID number for each of the women}
\item{\code{StudyPeriod}}{1=first or 2=second}
\item{\code{Treatment}}{Drug or Placebo}
\item{\code{EE}}{Bioavailability of the ethinyl estradiol component of the oral contraceptive (in pg*hr/ml)}
\item{\code{ComparisonValues}}{Comparison values used for a Tukey nonadditivity plot}
\item{\code{Residuals}}{Residuals used for a Tukey nonadditivity plot}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 22
\item One row per: 투여 기간
\item Treatment group: \code{Treatment} (Drug = 22; Placebo = 22)
\item Identifier: \code{ID}
\item Outcome: \code{EE}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{Contraceptives} of package Stat2Data 2.0.1. Licence: GPL-3.
}
\references{
Thomas E. Bradstreet & Deborah L. Panebianco (2017) "An Oral Contraceptive Drug Interaction Study", Journal of Statistics Education, 12:1, DOI: 10.1080/10691898.2004.11910719
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(EE ~ Treatment + (1 | ID), contraceptive_crossover)
}
\keyword{datasets}
