% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{renin_plasma}
\alias{renin_plasma}
\docType{data}
\title{Plasma Renin Activity in Healthy Volunteers}
\description{
건강한 비흡연자를 약물군에 무작위배정하고 혈장 레닌 활성을 반복 측정.
}
\usage{renin_plasma}
\format{
A data frame with 245 rows and 4 columns:
\describe{
\item{\code{resp}}{Plasma-renin activity measurement.}
\item{\code{time}}{Measurement time.}
\item{\code{group}}{Drug group.}
\item{\code{subject}}{Subject identifier.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 49
\item One row per: 반복 방문
\item Treatment group: \code{group} (Dobutamine = 13; Fenoterol = 13; Placebo = 13; Propanolol = 10)
\item Identifier: \code{subject}
\item Outcome: \code{resp ~ time}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{plasma} of package nparLD 2.3.4. Licence: GPL (>= 2).
}
\references{
Not given in the source documentation.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(resp ~ group * time + (1 | subject), renin_plasma)
}
\keyword{datasets}
