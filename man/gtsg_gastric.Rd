% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{gtsg_gastric}
\alias{gtsg_gastric}
\docType{data}
\title{GTSG Gastric Cancer: Chemotherapy with or without Radiation}
\description{
국소 진행성 절제불능 위암에서 항암화학요법 단독과 방사선 병용을 비교. 생존곡선이 교차하여 비비례위험 예제로 쓰임.
}
\usage{gtsg_gastric}
\format{
A data frame with 90 rows and 3 columns:
\describe{
\item{\code{time}}{survival times (in days)}
\item{\code{status}}{failure indicator (1 - failure; 0 - otherwise)}
\item{\code{trt}}{treatments (1 - chemotherapy + radiation; 0 - chemotherapy alone)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 90
\item One row per: 환자
\item Treatment group: \code{trt} (0 = 45; 1 = 45)
\item Outcome: \code{Surv(time, status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{gastric} of package YPBP 0.0.1. Licence: GPL (>= 2).
}
\references{
Gastrointestinal Tumor Study Group. (1982) A Comparison of Combination Chemotherapy and Combined Modality Therapy for Locally Advanced Gastric Carcinoma. Cancer 49:1771-7.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(time, status) ~ trt, gtsg_gastric)
}
\keyword{datasets}
