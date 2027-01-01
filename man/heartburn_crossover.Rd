% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{heartburn_crossover}
\alias{heartburn_crossover}
\docType{data}
\title{Heartburn Relief, Two-Period Crossover}
\description{
속쓰림 완화 효과를 본 2기 교차시험 60명.
}
\usage{heartburn_crossover}
\format{
A data frame with 60 rows and 11 columns:
\describe{
\item{\code{OBS}}{Row number.}
\item{\code{center}}{a factor vector for two centers}
\item{\code{sequence}}{a factor with levels AP and PA for sequence groups}
\item{\code{ID}}{Participant number.}
\item{\code{age}}{a numeric vector for age}
\item{\code{sex}}{a factor for sex with levels female and male}
\item{\code{freq}}{a numeric vector for weekly frequency of condition from previous medical history}
\item{\code{MD1}}{a numeric vector for time to relief from first dose during period 1}
\item{\code{MD2}}{a numeric vector for time to relief from first dose during period 2}
\item{\code{res1}}{a factor vector for relief status for period 1 (R = relief from first dose within 15 min, NF = no relief from first dose within 15 min)}
\item{\code{res2}}{Relief status for period 2 with the same categories as res1.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 60
\item One row per: 환자
\item Treatment group: \code{sequence} (AP = 30; PA = 30)
\item Outcome: \code{MD1; MD2; res1; res2}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{heartburn} of package sanon 1.6. Licence: GPL (>= 2).
}
\references{
Koch G, Gitomer S, Skalland L, Stokes M (1983). "Some non-parametric and categorical data analyses for a change-over design study and discussion of apparent carry-over effects." Statistics in Medicine, 2(3), 397-412.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_fisher(res1 ~ sequence, heartburn_crossover)
}
\keyword{datasets}
