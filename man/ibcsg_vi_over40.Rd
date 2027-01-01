% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{ibcsg_vi_over40}
\alias{ibcsg_vi_over40}
\docType{data}
\title{IBCSG Trial VI: Physical Well-Being, Age 40 or Older}
\description{
림프절 양성 유방암의 보조항암 기간(3회와 6회)과 재도입을 평가한 시험의 40세 이상 환자. 18개월 신체 안녕이 결과변수.
}
\usage{ibcsg_vi_over40}
\format{
A data frame with 488 rows and 8 columns:
\describe{
\item{\code{phys18}}{outcome variable, integer scores between 0 and 100 measuring the patients' physical well-being on month 18, with a higher score indicating a better physical well-being}
\item{\code{phys1}}{physical well-being scores assessed at the start of the study}
\item{\code{n_init_cycles}}{number of initial cycles of CMF, equal to 3 or 6}
\item{\code{reintroduction}}{indicator of reintroduction of chemotherapy, 0 = no reintroduction, 1 = having reintroduction}
\item{\code{age}}{patient age in years}
\item{\code{country}}{country, ANZ = New Zealand/Australia, CH = Switzerland, SWED = Sweden}
\item{\code{nodegp}}{indicator of number of positive nodes being greater than or equal to 4, 0 = less than 4, 1 = 4+}
\item{\code{ER}}{estrogen receptor (ER) status indicator, 0 = negative, 1 = positive}
}
}
\details{
\itemize{
\item Data: Individual participant data, part of the trial
\item Participants: 488
\item One row per: 환자
\item Treatment group: \code{n_init_cycles} (3 = 243; 6 = 245)
\item Outcome: \code{phys18}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{IBCSG_curr} of package hdbayes 0.2.0. Licence: MIT.
}
\references{
International Breast Cancer Study Group. (1996). Duration and reintroduction of adjuvant chemotherapy for node-positive premenopausal breast cancer patients. Journal of Clinical Oncology, 14(6), 1885–1894. Hürny, C., Bernhard, J., Gelber, R. D., Coates, A., Castiglione, M., Isley, M., Dreher, D., Peterson, H., Goldhirsch, A., and Senn, H.-J. (1992). Quality of life measures for patients receiving adjuvant therapy for breast cancer: An international trial. European Journal of Cancer, 28(1), 118–124. Chi, Y.-Y. and Ibrahim, J. G. (2005). Joint models for multivariate longitudinal and Multivariate Survival Data. Biometrics, 62(2), 432–445.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(phys18 ~ n_init_cycles, ibcsg_vi_over40)
}
\keyword{datasets}
