% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{cgd}
\alias{cgd}
\docType{data}
\title{Interferon Gamma in Chronic Granulomatous Disease}
\description{
감마 인터페론 대 위약 시험, 중증 감염의 반복 사건 구간.
}
\usage{cgd}
\format{
A data frame with 203 rows and 16 columns:
\describe{
\item{\code{id}}{환자 ID}
\item{\code{center}}{연구기관}
\item{\code{random}}{무작위배정 일자}
\item{\code{treat}}{치료군}
\item{\code{sex}}{성별}
\item{\code{age}}{연령 (세)}
\item{\code{height}}{신장 (cm)}
\item{\code{weight}}{체중 (kg)}
\item{\code{inherit}}{유전 형태}
\item{\code{steroids}}{기저 스테로이드 사용}
\item{\code{propylac}}{기저 항생제 예방요법}
\item{\code{hos.cat}}{기관 분류}
\item{\code{tstart}}{구간 시작}
\item{\code{enum}}{관측 순번}
\item{\code{tstop}}{구간 종료}
\item{\code{status}}{감염 상태}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 128
\item One row per: 재발/관찰 구간
\item Treatment group: \code{treat} (placebo = 65; rIFN-g = 63)
\item Identifier: \code{id}
\item Outcome: \code{Surv(tstart, tstop, status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{cgd} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
Fleming and Harrington, Counting Processes and Survival Analysis, appendix D.2.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_cox(Surv(tstart, tstop, status) ~ treat, cgd, cluster = "id")
}
\keyword{datasets}
