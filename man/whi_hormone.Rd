% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{whi_hormone}
\alias{whi_hormone}
\docType{data}
\title{WHI: Estrogen plus Progestin and Coronary Heart Disease}
\description{
여성 16,608명의 호르몬요법과 관상동맥질환. 공표 곡선에서 재구성한 자료.
}
\usage{whi_hormone}
\format{
A data frame with 16608 rows and 3 columns:
\describe{
\item{\code{time}}{Years (continuous)}
\item{\code{status}}{0=censored, 1=event}
\item{\code{treatment}}{placebo, estPro}
}
}
\details{
\itemize{
\item Data: Reconstructed from published survival curves
\item Participants: 16608
\item One row per: 참여자
\item Treatment group: \code{treatment} (estPro = 8506; placebo = 8102)
\item Outcome: \code{Surv(time, status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{eprchd} of package casebase 0.10.7. Licence: MIT.
}
\references{
Manson, J. E., Hsia, J., Johnson, K. C., Rossouw, J. E., Assaf, A. R., Lasser, N. L., ... & Strickland, O. L. (2003). Estrogen plus progestin and the risk of coronary heart disease. New England Journal of Medicine, 349(6), 523-534.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(time, status) ~ treatment, whi_hormone)
}
\keyword{datasets}
