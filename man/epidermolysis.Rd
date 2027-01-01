% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{epidermolysis}
\alias{epidermolysis}
\docType{data}
\title{Diacerein Cream for Epidermolysis Bullosa Simplex}
\description{
소아 희귀 피부질환의 교차시험 자료. 일반화 쌍대비교 예제로 쓰임.
}
\usage{epidermolysis}
\format{
A data frame with 30 rows and 7 columns:
\describe{
\item{\code{Id}}{study participant.}
\item{\code{Time}}{end of the 4 weeks treatment period (t4) or 12 weeks after treatment ended (t12)}
\item{\code{Group}}{Treatment arm: diacerein cream (V) or placebo (P).}
\item{\code{StdDiffCount}}{blister uncertainty}
\item{\code{Bin}}{indicator of 40}
\item{\code{DiffQoL}}{Change in quality of life since baseline.}
\item{\code{period}}{same as time but coded as numeric: 1 for t4 and 2 for t12}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 16
\item One row per: 반복 방문
\item Treatment group: \code{Group} (P = 15; V = 15)
\item Identifier: \code{Id}
\item Outcome: \code{StdDiffCount; Bin; DiffQoL}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{EB} of package BuyseTest 3.3.9. Licence: GPL-3.
}
\references{
Wally et al. "Diacerein orphan drug development for epidermolysis bullosa simplex: A phase 2/3 randomized, placebo-controlled, double-blind clinical trial". Journal of American Academy of Dermatology (2018) 78(5):892-901. https://doi.org/10.1016/j.jaad.2018.01.019.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(StdDiffCount ~ Group + (1 | Id), epidermolysis)
}
\keyword{datasets}
