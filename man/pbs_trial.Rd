% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{pbs_trial}
\alias{pbs_trial}
\docType{data}
\title{PBS Cluster Trial: Costs and Utilities}
\description{
지적장애인의 도전적 행동에 대한 군집 무작위시험 244명, 23개 기관. 비용과 효용의 반복측정.
}
\usage{pbs_trial}
\format{
A data frame with 732 rows and 13 columns:
\describe{
\item{\code{id}}{id number.}
\item{\code{time}}{time indicator.}
\item{\code{e}}{Health-Related Quality of Life (HRQoL) utilities.}
\item{\code{c}}{Costs in pounds.}
\item{\code{age}}{Age in years.}
\item{\code{gender}}{binary: male (1) and female (0).}
\item{\code{ethnicity}}{binary: white (1) and other (0).}
\item{\code{living}}{categorical: alone (1), with partner (2) and with parents (3).}
\item{\code{carer}}{binary: paid carer (1) and family carer (0).}
\item{\code{marital}}{binary: single (1) and married (0).}
\item{\code{disability}}{categorical: mild (1), moderate (2) and severe (3).}
\item{\code{site}}{site number.}
\item{\code{trt}}{Treatment arm indicator for the control (t = 1) and the active intervention (t = 2).}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 244
\item One row per: 반복 방문
\item Treatment group: \code{trt} (1 = 136; 2 = 108)
\item Identifier: \code{id}
\item Outcome: \code{e; c}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{PBS} of package missingHE 1.6.3. Licence: GPL (>= 2).
}
\references{
Hassiotis et al. (2014) BMC Psychiatry 14, 219. doi:10.1186/s12888-014-0219-6
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(e ~ trt * time + (1 | id), pbs_trial)
}
\keyword{datasets}
