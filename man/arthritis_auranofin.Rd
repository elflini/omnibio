% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{arthritis_auranofin}
\alias{arthritis_auranofin}
\docType{data}
\title{Rheumatoid Arthritis Self-Assessment}
\description{
류마티스관절염 302명의 자가평가를 세 시점에서 다섯 단계로 측정. 약물과 위약을 비교.
}
\usage{arthritis_auranofin}
\format{
A data frame with 906 rows and 7 columns:
\describe{
\item{\code{id}}{Patient identifier variable.}
\item{\code{y}}{Self-assessment score of rheumatoid arthritis measured on a five-level ordinal response scale.}
\item{\code{sex}}{Coded as (1) for female and (2) for male.}
\item{\code{age}}{Recorded at the baseline.}
\item{\code{trt}}{Treatment group variable, coded as (1) for the placebo group and (2) for the drug group.}
\item{\code{baseline}}{Self-assessment score of rheumatoid arthritis at the baseline.}
\item{\code{time}}{Follow-up time recorded in months.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 302
\item One row per: 반복 방문
\item Treatment group: \code{trt} (1 = 149; 2 = 153)
\item Identifier: \code{id}
\item Outcome: \code{y ~ time}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{arthritis} of package multgee 1.9.0. Licence: GPL-2 | GPL-3.
}
\references{
Lipsitz, S.R. and Kim, K. and Zhao, L. (1994) Analysis of repeated categorical data using generalized estimating equations. Statistics in Medicine, 13, 1149-1163.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
plot_profile(arthritis_auranofin, time = "time", outcome = "y", group = "trt", id = "id")
}
\keyword{datasets}
