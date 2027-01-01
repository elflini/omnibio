% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{beat_the_blues}
\alias{beat_the_blues}
\docType{data}
\title{Beat the Blues: Computerised Therapy for Depression}
\description{
우울증에서 컴퓨터 기반 프로그램과 통상치료의 BDI 점수를 비교. 추적 탈락이 많아 결측자료 예제로 쓰임.
}
\usage{beat_the_blues}
\format{
A data frame with 100 rows and 8 columns:
\describe{
\item{\code{drug}}{did the patient take anti-depressant drugs (No or Yes).}
\item{\code{length}}{the length of the current episode of depression, a factor with levels <6m (less than six months) and >6m (more than six months).}
\item{\code{treatment}}{treatment group, a factor with levels TAU (treatment as usual) and BtheB (Beat the Blues)}
\item{\code{bdi.pre}}{Beck Depression Inventory II before treatment.}
\item{\code{bdi.2m}}{Beck Depression Inventory II after two months.}
\item{\code{bdi.3m}}{Beck Depression Inventory II after one month follow-up.}
\item{\code{bdi.5m}}{Beck Depression Inventory II after three months follow-up.}
\item{\code{bdi.8m}}{Beck Depression Inventory II after six months follow-up.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 100
\item One row per: 환자
\item Treatment group: \code{treatment} (TAU = 48; BtheB = 52)
\item Outcome: \code{cbind(bdi.2m, bdi.3m, bdi.5m, bdi.8m)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{BtheB} of package HSAUR3 1.0-16. Licence: GPL-2.
}
\references{
J. Proudfoot, D. Goldberg, A. Mann, B. S. Everitt, I. Marks and J. A. Gray, (2003). Computerized, interactive, multimedia cognitive-behavioural program for anxiety and depression in general practice. Psychological Medicine, 33(2), 217-227.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
d <- to_long(beat_the_blues, c("bdi.2m", "bdi.3m", "bdi.5m", "bdi.8m"), times = c(2, 3, 5, 8))
fit_lmm(value ~ bdi.pre + treatment + visit + (1 | id), d)
}
\keyword{datasets}
