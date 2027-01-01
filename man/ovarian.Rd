% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{ovarian}
\alias{ovarian}
\docType{data}
\title{Ovarian Cancer Trial}
\description{
난소암의 두 치료법 무작위 비교.
}
\usage{ovarian}
\format{
A data frame with 26 rows and 6 columns:
\describe{
\item{\code{futime}}{생존/중도절단 시간}
\item{\code{fustat}}{사건 상태}
\item{\code{age}}{연령 (세)}
\item{\code{resid.ds}}{잔존 질환 (1=No; 2=Yes)}
\item{\code{rx}}{치료군}
\item{\code{ecog.ps}}{ECOG 수행 상태}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 26
\item One row per: 환자
\item Treatment group: \code{rx} (1 = 13; 2 = 13)
\item Outcome: \code{Surv(futime, fustat)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{ovarian} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
Edmunson, J.H., Fleming, T.R., Decker, D.G., Malkasian, G.D., Jefferies, J.A., Webb, M.J., and Kvols, L.K., Different Chemotherapeutic Sensitivities and Host Factors Affecting Prognosis in Advanced Ovarian Carcinoma vs. Minimal Residual Disease. Cancer Treatment Reports, 63:241-47, 1979.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(futime, fustat) ~ rx, ovarian)
}
\keyword{datasets}
