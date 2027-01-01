% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{weight_incentive}
\alias{weight_incentive}
\docType{data}
\title{Financial Incentives for Weight Loss}
\description{
체중감량에 금전 보상을 주는 효과를 4개월과 7개월에 비교.
}
\usage{weight_incentive}
\format{
A data frame with 38 rows and 3 columns:
\describe{
\item{\code{WeightLoss}}{Weight loss (in pounds) after four months}
\item{\code{Group}}{Treatment group: Control or Incentive}
\item{\code{Month7Loss}}{Weight loss (in pounds) after seven months}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 38
\item One row per: 참여자
\item Treatment group: \code{Group} (Control = 19; Incentive = 19)
\item Outcome: \code{WeightLoss; Month7Loss}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{WeightLossIncentive} of package Stat2Data 2.0.1. Licence: GPL-3.
}
\references{
"Financial incentive-based approaches for weight loss," Journal of the American Medical Association by Volpp, John, Troxel, et. al., Vol. 200, no. 22, pp 2631-2637, (Dec. 2008)
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(WeightLoss ~ Group, weight_incentive)
}
\keyword{datasets}
