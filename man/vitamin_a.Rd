% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{vitamin_a}
\alias{vitamin_a}
\docType{data}
\title{Vitamin A Supplementation and Mortality}
\description{
비타민 A 보충과 사망. 배정과 실제 복용이 모두 있어 순응자 평균인과효과(CACE) 예제로 쓰임. 군집 번호가 없어 군집 효과를 보정할 수 없음.
}
\usage{vitamin_a}
\format{
A data frame with 23682 rows and 3 columns:
\describe{
\item{\code{survived}}{indicator of survival (survived = 1) or death (survived = 0)}
\item{\code{vitaminA_assigned}}{indicator of assignment to Vitamin A (vitaminA_assigned = 1) or placebo (vitaminA_assigned = 0)}
\item{\code{vitaminA_received}}{indicator of whether Vitamin A supplements were received (vitaminA_received = 1) or not received (vitaminA_received = 0)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 23682
\item One row per: 참여자
\item Treatment group: \code{vitaminA_assigned} (0 = 11588; 1 = 12094)
\item Outcome: \code{survived}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{vitaminA} of package noncomplyR 1.0. Licence: GPL-2.
}
\references{
Not given in the source documentation.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(survived ~ vitaminA_assigned, vitamin_a)
}
\keyword{datasets}
