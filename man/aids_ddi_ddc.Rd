% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{aids_ddi_ddc}
\alias{aids_ddi_ddc}
\docType{data}
\title{Didanosine versus Zalcitabine in HIV}
\description{
zidovudine에 실패했거나 내약성이 없는 환자에서 didanosine과 zalcitabine을 비교. CD4 반복측정과 사망시간이 함께 있어 결합모형 예제로 널리 쓰임. 사망 분석 전에 환자당 한 행으로 줄여야 함.
}
\usage{aids_ddi_ddc}
\format{
A data frame with 1405 rows and 12 columns:
\describe{
\item{\code{patient}}{patients identifier; in total there are 467 patients.}
\item{\code{Time}}{the time to death or censoring.}
\item{\code{death}}{a numeric vector with 0 denoting censoring and 1 death.}
\item{\code{CD4}}{the CD4 cells count.}
\item{\code{obstime}}{the time points at which the CD4 cells count was recorded.}
\item{\code{drug}}{a factor with levels ddC denoting zalcitabine and ddI denoting didanosine.}
\item{\code{gender}}{a factor with levels female and male.}
\item{\code{prevOI}}{a factor with levels AIDS denoting previous opportunistic infection (AIDS diagnosis) at study entry, and noAIDS denoting no previous infection.}
\item{\code{AZT}}{a factor with levels intolerance and failure denoting AZT intolerance and AZT failure, respectively.}
\item{\code{start}}{Start of the interval (counting-process format). Not described in the source documentation.}
\item{\code{stop}}{End of the interval (counting-process format). Not described in the source documentation.}
\item{\code{event}}{Event indicator of the interval (counting-process format). Not described in the source documentation.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 467
\item One row per: 반복 방문
\item Treatment group: \code{drug} (ddC = 237; ddI = 230)
\item Identifier: \code{patient}
\item Outcome: \code{CD4 ~ obstime; Surv(Time, death)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{aids} of package JM 1.5-2. Licence: GPL (>= 2).
}
\references{
Goldman, A., Carlin, B., Crane, L., Launer, C., Korvick, J., Deyton, L. and Abrams, D. (1996) Response of CD4+ and clinical consequences to treatment using ddI or ddC in patients with advanced HIV infection. Journal of Acquired Immune Deficiency Syndromes and Human Retrovirology 11, 161-169. Guo, X. and Carlin, B. (2004) Separate and joint modeling of longitudinal and event time data using standard computer packages. The American Statistician 58, 16-24.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(CD4 ~ drug * obstime + (1 | patient), aids_ddi_ddc)
}
\keyword{datasets}
