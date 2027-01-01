% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{polio_salk}
\alias{polio_salk}
\docType{data}
\title{1954 Salk Polio Vaccine Field Trials}
\description{
소아마비 백신 현장시험의 집계자료. 관찰대조 설계와 무작위배정 설계 두 시험이 함께 있으므로 Experiment별로 나누어 분석해야 함.
}
\usage{polio_salk}
\format{
A data frame with 8 rows and 6 columns:
\describe{
\item{\code{Experiment}}{a factor with levels ObservedControl RandomizedControl}
\item{\code{Group}}{a factor with levels Controls Grade2NotInoculated IncompleteVaccinations NotInoculated Placebo Vaccinated}
\item{\code{Population}}{the size of the population in each group in each experiment}
\item{\code{Paralytic}}{the number of cases of paralytic polio observed in that group}
\item{\code{NonParalytic}}{the number of cases of paralytic polio observed in that group}
\item{\code{FalseReports}}{the number of cases initially reported as polio, but later determined not to be polio in that group}
}
}
\details{
\itemize{
\item Data: Aggregate data
\item One row per: 집단
\item Treatment group: \code{Group}
\item Outcome: \code{cbind(Paralytic, Population - Paralytic)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{PolioTrials} of package HistData 1.1.1. Licence: GPL.
}
\references{
K. A. Brownlee (1955). "Statistics of the 1954 Polio Vaccine Trials", Journal of the American Statistical Association, 50, 1005-1013. Source: Originally from Kyle Siegrist, "Virtual Laboratories in Probability and Statistics", link no longer works. Thomas Francis, Robert Korn, et al. (1955). "An Evaluation of the 1954 Poliomyelitis Vaccine Trials", American Journal of Public Health, 45, (50 page supplement with a 63 page appendix).
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
d <- subset(polio_salk, Experiment == "RandomizedControl" & Group \%in\% c("Vaccinated", "Placebo"))
test_chisq(cbind(Polio = d$Paralytic, None = d$Population - d$Paralytic))
}
\keyword{datasets}
