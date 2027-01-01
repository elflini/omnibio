% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{smallcell}
\alias{smallcell}
\docType{data}
\title{Small Cell Lung Cancer: Sequence of Etoposide and Cisplatin}
\description{
소세포폐암에서 두 항암제의 투여 순서를 비교. 중도절단 중앙값 회귀 예제로 쓰임.
}
\usage{smallcell}
\format{
A data frame with 121 rows and 4 columns:
\describe{
\item{\code{arm}}{Treatment sequence, either C + E or E + C. The source does not state which code is which.}
\item{\code{entry}}{Age at entry.}
\item{\code{survival}}{Survival time.}
\item{\code{indicator}}{Censoring indicator (right censoring). 1 = event.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 121
\item One row per: 환자
\item Treatment group: \code{arm} (0 = 62; 1 = 59)
\item Outcome: \code{Surv(survival, indicator)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{smallcell} of package emplik 1.3-3. Licence: GPL (>= 2).
}
\references{
Ying, Z., Jung, SH, and Wei, LJ (1995). Median regression analysis with censored data. Journal of the American Statistical Association, 90, 178-184. Maksymiuk, A. W., Jett, J. R., Earle, J. D., Su, J. Q., Diegert, F. A., Mailliard, J. A., Kardinal, C. G., Krook, J. E., Veeder, M. H., Wiesenfeld, M., Tschetter, L. K., and Levitt, R. (1994). Sequencing and Schedule Effects of Cisplatin Plus Etoposide in Small Cell Lung Cancer Results of a North Central Cancer Treatment Group Randomized Clinical Trial. Journal of Clinical Oncology, 12, 70-76.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(survival, indicator) ~ arm, smallcell)
}
\keyword{datasets}
