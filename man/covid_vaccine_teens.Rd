% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{covid_vaccine_teens}
\alias{covid_vaccine_teens}
\docType{data}
\title{BNT162b2 Vaccine in Adolescents Aged 12 to 15}
\description{
청소년 2,260명에서 BNT162b2 백신과 위약을 비교. 백신군 발생이 0건이라 0이 있는 칸의 처리 예제로 쓸 수 있음.
}
\usage{covid_vaccine_teens}
\format{
A data frame with 2260 rows and 2 columns:
\describe{
\item{\code{group}}{Study group: vaccine (Pfizer-BioNTech COVID-19 vaccine administered) or placebo.}
\item{\code{outcome}}{Study outcome: COVID-19 or no COVID-19.}
}
}
\details{
\itemize{
\item Data: One row per participant, expanded from a published table
\item Participants: 2260
\item One row per: 참여자
\item Treatment group: \code{group} (vaccine = 1131; placebo = 1129)
\item Outcome: \code{outcome}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{biontech_adolescents} of package openintro 2.5.1. Licence: GPL-3.
}
\references{
"Pfizer-Biontech Announce Positive Topline Results Of Pivotal Covid-19 Vaccine Study In Adolescents". March 21, 2021. (Retrieved April 25, 2021.)
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(outcome ~ group, covid_vaccine_teens)
}
\keyword{datasets}
