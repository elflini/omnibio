% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{mammography}
\alias{mammography}
\docType{data}
\title{Canadian National Breast Screening Study}
\description{
여성 89,835명을 유방촬영 여부로 배정한 시험의 25년 유방암 사망.
}
\usage{mammography}
\format{
A data frame with 89835 rows and 2 columns:
\describe{
\item{\code{treatment}}{a factor with levels control mammogram}
\item{\code{breast_cancer_death}}{a factor with levels no yes}
}
}
\details{
\itemize{
\item Data: One row per participant, expanded from a published table
\item Participants: 89835
\item One row per: 참여자
\item Treatment group: \code{treatment} (control = 44910; mammogram = 44925)
\item Outcome: \code{breast_cancer_death}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{mammogram} of package openintro 2.5.1. Licence: GPL-3.
}
\references{
Miller AB. 2014. Twenty five year follow-up for breast cancer incidence and mortality of the Canadian National Breast Screening Study: randomised screening trial. BMJ 2014;348:g366.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(breast_cancer_death ~ treatment, mammography)
}
\keyword{datasets}
