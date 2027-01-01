% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{knee_injury}
\alias{knee_injury}
\docType{data}
\title{Pain after Sports-Related Knee Injury}
\description{
운동 손상 환자 127명의 움직임 통증을 치료 전과 3, 7, 10일에 측정.
}
\usage{knee_injury}
\format{
A data frame with 127 rows and 8 columns:
\describe{
\item{\code{N}}{Patient's number}
\item{\code{Th}}{Therapy ( placebo = 1, treatment = 2)}
\item{\code{Age}}{Age in years}
\item{\code{Sex}}{Gender (male = 0, female = 1)}
\item{\code{R1}}{Pain before treatment (no pain = 1, severe pain = 5)}
\item{\code{R2}}{Pain after three days of treatment}
\item{\code{R3}}{Pain after seven days of treatment}
\item{\code{R4}}{Pain after ten days of treatment}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 127
\item One row per: 환자
\item Treatment group: \code{Th} (1 = 63; 2 = 64)
\item Identifier: \code{N}
\item Outcome: \code{cbind(R1, R2, R3, R4)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{knee} of package catdata 1.2.5. Licence: GPL-2.
}
\references{
Not given in the source documentation.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_wilcoxon(R4 ~ Th, knee_injury)
}
\keyword{datasets}
