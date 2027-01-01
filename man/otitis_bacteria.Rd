% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{otitis_bacteria}
\alias{otitis_bacteria}
\docType{data}
\title{H. influenzae in Children with Otitis Media}
\description{
중이염 병력이 있는 소아 50명을 약물 또는 위약, 복약 독려 여부로 무작위배정하고 세균 존재 여부를 반복 측정.
}
\usage{otitis_bacteria}
\format{
A data frame with 220 rows and 6 columns:
\describe{
\item{\code{y}}{presence or absence: a factor with levels n and y.}
\item{\code{ap}}{active/placebo: a factor with levels a and p.}
\item{\code{hilo}}{hi/low compliance: a factor with levels hi amd lo.}
\item{\code{week}}{numeric: week of test.}
\item{\code{ID}}{subject ID: a factor.}
\item{\code{trt}}{a factor with levels placebo, drug and drug+, a re-coding of ap and hilo.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 50
\item One row per: 반복 방문
\item Treatment group: \code{ap} (a = 29; p = 21)
\item Identifier: \code{ID}
\item Outcome: \code{y ~ week}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{bacteria} of package MASS 7.3-66. Licence: GPL-2 | GPL-3.
}
\references{
Menzies School of Health Research 1999-2000 Annual Report. p.20. https://www.menzies.edu.au/icms_docs/172302_2000_Annual_report.pdf. Venables, W. N. and Ripley, B. D. (2002) Modern Applied Statistics with S. Fourth edition. Springer. Source: Dr Amanda Leach via Mr James McBroom.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_gee(y ~ ap + week, otitis_bacteria, id = "ID", family = "binomial")
}
\keyword{datasets}
