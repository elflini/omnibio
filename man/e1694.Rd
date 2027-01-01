% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{e1694}
\alias{e1694}
\docType{data}
\title{ECOG E1694: GMK Vaccine versus Interferon in Melanoma}
\description{
흑색종에서 GMK 백신과 고용량 interferon을 비교. 림프절 전이가 없는 환자만 포함.
}
\usage{e1694}
\format{
A data frame with 200 rows and 6 columns:
\describe{
\item{\code{failtime}}{relapse-free survival (RFS) times (in months)}
\item{\code{failind}}{relapse indicator, 0 = right censored, 1 = relapse}
\item{\code{treatment}}{treatment indicator, 0 = GMK, 1 = IFN}
\item{\code{sex}}{gender indicator, 0 = male, 1 = female}
\item{\code{age}}{patient age in years}
\item{\code{perform}}{ECOG performance status indicator, 0 = fully active patient, able to carry on all pre-disease performance without restriction, 1 = restricted in physically strenuous activity, but are ambulatory and able to carry out work of a light or sedentary nature}
}
}
\details{
\itemize{
\item Data: Individual participant data, part of the trial
\item Participants: 200
\item One row per: 환자
\item Treatment group: \code{treatment} (0 = 101; 1 = 99)
\item Outcome: \code{Surv(failtime, failind)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{E1694} of package hdbayes 0.2.0. Licence: MIT.
}
\references{
Kirkwood, J. M., Ibrahim, J. G., Sosman, J. A., Sondak, V. K., Agarwala, S. S., Ernstoff, M. S., and Rao, U. (2001). High-dose interferon alfa-2b significantly prolongs relapse-free and overall survival compared with the GM2-KLH/QS-21 vaccine in patients with resected stage IIB-III melanoma: Results of intergroup trial E1694/S9512/C509801. Journal of Clinical Oncology, 19(9), 2370–2380.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(failtime, failind) ~ treatment, e1694)
}
\keyword{datasets}
