% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{chronic_pain}
\alias{chronic_pain}
\docType{data}
\title{Chronic Pain, Multicentre Trial}
\description{
만성통증의 4주 치료 후 반응을 다섯 단계로 기록한 다기관 시험.
}
\usage{chronic_pain}
\format{
A data frame with 193 rows and 4 columns:
\describe{
\item{\code{treat}}{a factor with levels active and placebo for treatment}
\item{\code{response}}{a factor with five levels poor, fair, moderate, good and excel for pain status after treatment for 4 weeks}
\item{\code{center}}{a factor with two levels I and II for two centers}
\item{\code{diagnosis}}{a factor with four levels A, B, C, and D for diagnoses}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 193
\item One row per: 환자
\item Treatment group: \code{treat} (active = 97; placebo = 96)
\item Outcome: \code{response}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{cpain} of package sanon 1.6. Licence: GPL (>= 2).
}
\references{
Stokes, M. E., Davis, C. S., and Koch, G. G. (2000), Categorical Data Analysis using the SAS System, Cary: SAS Publishing.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_wilcoxon(as.integer(factor(response)) ~ treat, chronic_pain)
}
\keyword{datasets}
