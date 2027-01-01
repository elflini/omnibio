% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{e2696}
\alias{e2696}
\docType{data}
\title{ECOG E2696: GMK Vaccine with or without Interferon}
\description{
흑색종에서 GMK 백신 단독과 interferon 병용을 비교. 림프절 전이가 없는 환자만 포함. e1694의 과거자료로 쓰임.
}
\usage{e2696}
\format{
A data frame with 105 rows and 6 columns:
\describe{
\item{\code{failtime}}{relapse-free survival (RFS) times (in months)}
\item{\code{failind}}{relapse indicator, 0 = right censored, 1 = relapse}
\item{\code{treatment}}{treatment indicator, 0 = GMK, 1 = GMK and IFN}
\item{\code{sex}}{gender indicator, 0 = male, 1 = female}
\item{\code{age}}{patient age in years}
\item{\code{perform}}{ECOG performance status indicator, 0 = fully active patient, able to carry on all pre-disease performance without restriction, 1 = restricted in physically strenuous activity, but are ambulatory and able to carry out work of a light or sedentary nature}
}
}
\details{
\itemize{
\item Data: Individual participant data, part of the trial
\item Participants: 105
\item One row per: 환자
\item Treatment group: \code{treatment} (0 = 70; 1 = 35)
\item Outcome: \code{Surv(failtime, failind)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{E2696} of package hdbayes 0.2.0. Licence: MIT.
}
\references{
Kirkwood, J. M., Ibrahim, J., Lawson, D. H., Atkins, M. B., Agarwala, S. S., Collins, K., Mascari, R., Morrissey, D. M., and Chapman, P. B. (2001). High-dose interferon alfa-2b does not diminish antibody response to GM2 vaccination in patients with resected melanoma: Results of the multicenter eastern cooperative oncology group phase II trial E2696. Journal of Clinical Oncology, 19(5), 1430–1436.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(failtime, failind) ~ treatment, e2696)
}
\keyword{datasets}
