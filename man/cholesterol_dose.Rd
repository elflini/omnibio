% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{cholesterol_dose}
\alias{cholesterol_dose}
\docType{data}
\title{Cholesterol Reduction with Five Treatments}
\description{
같은 약의 세 가지 투여법과 기존 약 두 가지의 콜레스테롤 감소량 비교. 다중비교 예제.
}
\usage{cholesterol_dose}
\format{
A data frame with 50 rows and 2 columns:
\describe{
\item{\code{trt}}{treatment groups, a factor at levels 1time, 2times, 4times, drugD and drugE.}
\item{\code{response}}{cholesterol reduction.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 50
\item One row per: 환자
\item Treatment group: \code{trt} (1time = 10; 2times = 10; 4times = 10; drugD = 10; drugE = 10)
\item Outcome: \code{response}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{cholesterol} of package multcomp 1.4-32. Licence: GPL-2.
}
\references{
Westfall PH, Tobias RD, Rom D, Wolfinger RD, Hochberg Y. Multiple Comparisons and Multiple Tests Using the SAS System. Cary, NC: SAS Institute Inc.; 1999.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_anova(response ~ trt, cholesterol_dose)
}
\keyword{datasets}
