% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{cocaine_relapse}
\alias{cocaine_relapse}
\docType{data}
\title{Desipramine and Lithium for Cocaine Dependence}
\description{
코카인 의존 72명을 desipramine, lithium, 위약에 배정하고 재발을 비교.
}
\usage{cocaine_relapse}
\format{
A data frame with 72 rows and 2 columns:
\describe{
\item{\code{Drug}}{Treatment drug: Desipramine, Lithium, or Placebo}
\item{\code{Relapse}}{Did the patient relapse? no or yes}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 72
\item One row per: 환자
\item Treatment group: \code{Drug} (Desipramine = 24; Lithium = 24; Placebo = 24)
\item Outcome: \code{Relapse}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{CocaineTreatment} of package Lock5Data 4.0.1. Licence: GPL-2.
}
\references{
Gawin, F., et.al., "Desipramine Facilitation of Initial Cocaine Abstinence", Archives of General Psychiatry, 1989; 46(2): 117 - 121.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(Relapse ~ Drug, cocaine_relapse)
}
\keyword{datasets}
