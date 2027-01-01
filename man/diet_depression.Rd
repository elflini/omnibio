% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{diet_depression}
\alias{diet_depression}
\docType{data}
\title{Three-Week Diet Intervention and Depression}
\description{
우울 증상이 있는 대학생 연령 75명의 3주 식이 중재 시험.
}
\usage{diet_depression}
\format{
A data frame with 75 rows and 10 columns:
\describe{
\item{\code{Group}}{Control or Diet}
\item{\code{CESD1}}{CESD depression score on Day 1}
\item{\code{CESD21}}{CESD depression score on Day 21}
\item{\code{CESDDiff}}{Change in CESD depression score}
\item{\code{DASS1}}{DASS depression score on Day 1}
\item{\code{DASS21}}{DASS depression score on Day 21}
\item{\code{DASSDiff}}{Change in DASS depression score}
\item{\code{BMI1}}{Body Mass Index on Day 1}
\item{\code{BMI21}}{Body Mass Index on Day 21}
\item{\code{BMIDiff}}{Change in Body Mass Index}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 75
\item One row per: 참여자
\item Treatment group: \code{Group} (Control = 38; Diet = 37)
\item Outcome: \code{CESD21; DASS21}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{DietDepression} of package Lock5Data 4.0.1. Licence: GPL-2.
}
\references{
Francis HM, et al., "A brief diet intervention can reduce symptoms of depression in young adults - A randomised controlled trial," PLoS ONE, 14(10), October 2019.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(CESD21 ~ Group, diet_depression)
}
\keyword{datasets}
