% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{labor_pain}
\alias{labor_pain}
\docType{data}
\title{Pain Medication during Labour}
\description{
분만 중인 여성 83명의 통증을 30분마다 측정. 분포가 치우치고 탈락이 많아 분위수 혼합모형 예제로 쓰임.
}
\usage{labor_pain}
\format{
A data frame with 358 rows and 4 columns:
\describe{
\item{\code{subject}}{an ordered factor indicating the subject on which the measurement was made. The levels are labelled 1 to 83.}
\item{\code{pain}}{a numeric vector of self--reported pain scores on a 100mm line.}
\item{\code{treatment}}{a dummy variable with values 1 for subjects who received a pain medication and 0 for subjects who received a placebo.}
\item{\code{time}}{a numeric vector of times (minutes since randomization) at which pain was measured.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 83
\item One row per: 반복 방문
\item Treatment group: \code{treatment} (0 = 40; 1 = 43)
\item Identifier: \code{subject}
\item Outcome: \code{pain ~ time}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{labor} of package lqmm 1.5.8. Licence: GPL (>= 2).
}
\references{
Geraci M and Bottai M (2007). Quantile regression for longitudinal data using the asymmetric Laplace distribution. Biostatistics 8(1), 140-154. Jung S (1996). Quasi-likelihood for median regression models. Journal of the American Statistical Association 91, 251-7. Source: Davis CS (1991). Semi-parametric and non-parametric methods for the analysis of repeated measurements with applications to clinical trials. Statistics in Medicine 10, 1959-80.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(pain ~ treatment * time + (1 | subject), labor_pain)
}
\keyword{datasets}
