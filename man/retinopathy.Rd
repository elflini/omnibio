% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{retinopathy}
\alias{retinopathy}
\docType{data}
\title{Laser Treatment in Diabetic Retinopathy}
\description{
197명의 양안 비교 시험. 동일 환자의 한 눈은 레이저 치료, 다른 눈은 대조. 두 눈을 독립 환자로 취급하지 않음.
}
\usage{retinopathy}
\format{
A data frame with 394 rows and 9 columns:
\describe{
\item{\code{id}}{환자 ID}
\item{\code{laser}}{레이저 종류}
\item{\code{eye}}{눈 (좌/우)}
\item{\code{age}}{당뇨병 진단 연령}
\item{\code{type}}{당뇨병 유형}
\item{\code{trt}}{치료 눈 여부 (0=Control; 1=Laser)}
\item{\code{futime}}{시력 상실/추적 종료 시간}
\item{\code{status}}{시력 상실 상태 (0=Censored; 1=Visual loss)}
\item{\code{risk}}{눈의 위험도 점수}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 197
\item One row per: 눈
\item Treatment group: \code{trt} (0 = 197; 1 = 197)
\item Identifier: \code{id}
\item Outcome: \code{Surv(futime, status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{retinopathy} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
W. J. Huster, R. Brookmeyer and S. G. Self (1989). Modelling paired survival data with covariates, Biometrics 45:145-156. A. L. Blair, D. R. Hadden, J. A. Weaver, D. B. Archer, P. B. Johnston and C. J. Maguire (1976). The 5-year prognosis for vision in diabetes, American Journal of Ophthalmology, 81:383-396.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_cox(Surv(futime, status) ~ trt, retinopathy, cluster = "id")
}
\keyword{datasets}
