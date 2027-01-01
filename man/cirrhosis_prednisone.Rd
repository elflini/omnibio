% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{cirrhosis_prednisone}
\alias{cirrhosis_prednisone}
\docType{data}
\title{Prednisone in Liver Cirrhosis: Prothrombin over Time}
\description{
간경변 환자 488명에서 prednisone과 위약을 비교. 프로트롬빈 반복측정과 사망시간이 함께 있음.
}
\usage{cirrhosis_prednisone}
\format{
A data frame with 2968 rows and 9 columns:
\describe{
\item{\code{id}}{patients identifier; in total there are 467 patients.}
\item{\code{pro}}{prothrobin measurements.}
\item{\code{time}}{for data frame prothro the time points at which the prothrobin measurements were taken; for data frame prothros the time to death or censoring.}
\item{\code{treat}}{randomized treatment; a factor with levels "placebo" and "prednisone".}
\item{\code{Time}}{for data frame prothro the time points at which the prothrobin measurements were taken; for data frame prothros the time to death or censoring.}
\item{\code{start}}{Start of the interval (counting-process format). Not described in the source documentation.}
\item{\code{stop}}{End of the interval (counting-process format). Not described in the source documentation.}
\item{\code{death}}{a numeric vector with 0 denoting censoring and 1 death.}
\item{\code{event}}{Event indicator of the interval (counting-process format). Not described in the source documentation.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 488
\item One row per: 반복 방문
\item Treatment group: \code{treat} (placebo = 251; prednisone = 237)
\item Identifier: \code{id}
\item Outcome: \code{pro ~ time; Surv(Time, death)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{prothro} of package JM 1.5-2. Licence: GPL (>= 2).
}
\references{
Andersen, P. K., Borgan, O., Gill, R. D. and Keiding, N. (1993). Statistical Models Based on Counting Processes. New York: Springer. Source: http://www.gllamm.org/books/readme.html#14.6,
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(pro ~ treat * time + (1 | id), cirrhosis_prednisone)
}
\keyword{datasets}
