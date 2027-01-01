% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{calcium_bmd}
\alias{calcium_bmd}
\docType{data}
\title{Calcium Supplementation and Bone Density in Girls}
\description{
11세 여아 112명을 칼슘 또는 위약에 배정하고 2년 동안 골밀도를 측정.
}
\usage{calcium_bmd}
\format{
A data frame with 560 rows and 7 columns:
\describe{
\item{\code{girl}}{patient identifier.}
\item{\code{grp}}{treatment group: calcium supplement (coded C) or placebo (coded P).}
\item{\code{dropout}}{Dropout indicator. Not described in the source documentation.}
\item{\code{dropvisit}}{Visit of dropout. Not described in the source documentation.}
\item{\code{visit}}{visit index.}
\item{\code{time.obs}}{visit time (in years).}
\item{\code{bmd}}{bone mineral density (mg/cm3).}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 112
\item One row per: 반복 방문
\item Treatment group: \code{grp} (C = 55; P = 57)
\item Identifier: \code{girl}
\item Outcome: \code{bmd ~ visit}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{calciumL} of package LMMstar 1.1.0. Licence: GPL-3.
}
\references{
Not given in the source documentation.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(bmd ~ grp * visit + (1 | girl), calcium_bmd)
}
\keyword{datasets}
