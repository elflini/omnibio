% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{rhDNase}
\alias{rhDNase}
\docType{data}
\title{Cystic Fibrosis rhDNase Trial}
\description{
낭성섬유증 rhDNase 대 위약 시험. 정맥 항생제 치료 기간을 포함한 반복 악화 자료.
}
\usage{rhDNase}
\format{
A data frame with 767 rows and 8 columns:
\describe{
\item{\code{id}}{환자 ID}
\item{\code{inst}}{등록기관}
\item{\code{trt}}{치료군 (0=Placebo; 1=rhDNase)}
\item{\code{entry.dt}}{등록일}
\item{\code{end.dt}}{추적 종료일}
\item{\code{fev}}{기저 강제호기량}
\item{\code{ivstart}}{정맥 항생제 시작 (등록 후 일)}
\item{\code{ivstop}}{정맥 항생제 종료 (등록 후 일)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 647
\item One row per: 재발/관찰 구간
\item Treatment group: \code{trt} (0 = 325; 1 = 322)
\item Identifier: \code{id}
\item Outcome: \code{ivstart; ivstop}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{rhDNase} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
T. M. Therneau and P. M. Grambsch, Modeling Survival Data: Extending the Cox Model, Springer, 2000. T. M. Therneau and S.A. Hamilton, rhDNase as an example of recurrent event analysis, Statistics in Medicine, 16:2029-2047, 1997.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
tab_one(subset(rhDNase, !duplicated(id)), "fev", by = "trt")
}
\keyword{datasets}
