% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{gbsg}
\alias{gbsg}
\docType{data}
\title{German Breast Cancer Study Group}
\description{
림프절 양성 유방암 시험의 예후변수 완전 관측 하위집단 686명.
}
\usage{gbsg}
\format{
A data frame with 686 rows and 11 columns:
\describe{
\item{\code{pid}}{환자 ID}
\item{\code{age}}{연령 (세)}
\item{\code{meno}}{폐경 상태}
\item{\code{size}}{종양 크기 (mm)}
\item{\code{grade}}{종양 등급}
\item{\code{nodes}}{양성 림프절 수}
\item{\code{pgr}}{프로게스테론 수용체}
\item{\code{er}}{에스트로겐 수용체}
\item{\code{hormon}}{호르몬 치료 (0=No; 1=Yes)}
\item{\code{rfstime}}{무재발 생존기간 (일)}
\item{\code{status}}{재발/사망 상태 (0=Alive without recurrence; 1=Recurrence or death)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 686
\item One row per: 환자
\item Treatment group: \code{hormon} (0 = 440; 1 = 246)
\item Identifier: \code{pid}
\item Outcome: \code{Surv(rfstime, status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{gbsg} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
Patrick Royston and Douglas Altman, External validation of a Cox prognostic model: principles and methods. BMC Medical Research Methodology 2013, 13:33
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(rfstime, status) ~ hormon, gbsg)
}
\keyword{datasets}
