% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{gastric_xelox}
\alias{gastric_xelox}
\docType{data}
\title{Phase II Neoadjuvant XELOX in Gastric Cancer}
\description{
대동맥 주위 림프절 전이 위암의 2상 단일군 시험. 공표 KM 곡선에서 추출한 자료.
}
\usage{gastric_xelox}
\format{
A data frame with 48 rows and 2 columns:
\describe{
\item{\code{timeWeeks}}{survival time in weeks}
\item{\code{delta}}{1 for death, 0 for censored}
}
}
\details{
\itemize{
\item Data: Reconstructed from published survival curves
\item Participants: 48
\item One row per: 환자
\item Outcome: \code{Surv(timeWeeks, delta)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{gastricXelox} of package asaur 0.50. Licence: CC0.
}
\references{
Wang Y, Yu Y-Y, Li W, Feng Y, Hou J, Ji Y, Sun Y-H, Shen K-T, Shen Z-B, Qin X-Y, and Liu T-S. (2014) A phase II trial of xeloda and oxaliplatin (XELOX) neo-adjuvant chemotherapy followed by surgery for advanced gastric cancer patients with para-aortic lymph node metastasis. Cancer Chemotherapy and Pharmacology 73(6), 1155-1161.))
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(timeWeeks, delta) ~ 1, gastric_xelox)
}
\keyword{datasets}
