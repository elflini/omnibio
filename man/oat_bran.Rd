% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{oat_bran}
\alias{oat_bran}
\docType{data}
\title{Oat Bran and Cholesterol, Crossover}
\description{
자원자 20명의 이중눈가림 교차시험. 고섬유와 저섬유 식이 후 콜레스테롤을 비교.
}
\usage{oat_bran}
\format{
A data frame with 20 rows and 4 columns:
\describe{
\item{\code{Baseline}}{total serum cholesterol before treatment}
\item{\code{HiFiber}}{total serum cholesterol after the high fiber diet}
\item{\code{LoFiber}}{total serum cholesterol after the low fiber diet}
\item{\code{Order}}{factor to identify order of treatment, with two levels "HL" and "LH"}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 20
\item One row per: 참여자
\item Treatment group: \code{Order} (HL = 10; LH = 10)
\item Outcome: \code{HiFiber - LoFiber}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{case1602} of package Sleuth3 1.0-6. Licence: GPL (>= 2).
}
\references{
Swain, J.F., Rouse, I.L., Curley, C.B., and Sacks, F.M. (1990). Comparison of the Effects of Oat Bran and Low-fiber Wheat on Serum Lipoprotein Levels and Blood Pressure, New England Journal of Medicine 320: 1746-1747. Source: Ramsey, F.L. and Schafer, D.W. (2013). The Statistical Sleuth: A Course in Methods of Data Analysis (3rd ed), Cengage Learning.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(data = oat_bran, paired = c("HiFiber", "LoFiber"))
}
\keyword{datasets}
