% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{nwtco}
\alias{nwtco}
\docType{data}
\title{National Wilms Tumor Study}
\description{
윌름스 종양 연구의 조직학적 측정오차 및 예후 분석 자료. 공개 자료에 치료군 정보 없음.
}
\usage{nwtco}
\format{
A data frame with 4028 rows and 9 columns:
\describe{
\item{\code{seqno}}{환자 ID}
\item{\code{instit}}{기관 조직형}
\item{\code{histol}}{중앙 조직형}
\item{\code{stage}}{질환 단계}
\item{\code{study}}{연구 구분}
\item{\code{rel}}{재발 여부}
\item{\code{edrel}}{재발까지 시간}
\item{\code{age}}{연령 (개월)}
\item{\code{in.subcohort}}{하위 코호트 포함}
}
}
\details{
\itemize{
\item Data: Clinical data; randomised treatment groups absent or not documented
\item Participants: 4028
\item One row per: 환자
\item Identifier: \code{seqno}
\item Outcome: \code{Surv(edrel, rel)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{nwtco} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
NE Breslow and N Chatterjee (1999), Design and analysis of two-phase studies with binary outcome applied to Wilms tumour prognosis. Applied Statistics 48, 457-68.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(edrel, rel) ~ histol, nwtco)
}
\keyword{datasets}
