% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{ovarian_meta}
\alias{ovarian_meta}
\docType{data}
\title{Advanced Ovarian Cancer: Four Trials of CAP versus CP}
\description{
진행성 난소암의 네 무작위시험을 합친 개인자료. 무진행생존의 대리결과 평가 예제. trialID는 시험이 아니라 치료 기관을 뜻함.
}
\usage{ovarian_meta}
\format{
A data frame with 1192 rows and 7 columns:
\describe{
\item{\code{patientID}}{The identification number of a patient}
\item{\code{trialID}}{The center in which a patient was treated}
\item{\code{trt}}{The treatment indicator, coded as 0 = cyclophosphamide plus cisplatin (CP) and 1 = cyclophosphamide plus adriamycin plus cisplatin(CAP)}
\item{\code{timeS}}{The candidate surrogate (progression-free survival)}
\item{\code{statusS}}{Censoring indicator for for Progression-free survival}
\item{\code{timeT}}{The true endpoint (survival time)}
\item{\code{statusT}}{Censoring indicator for survival time}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 1192
\item One row per: 환자
\item Treatment group: \code{trt} (0 = 606; 1 = 586)
\item Identifier: \code{patientID}
\item Outcome: \code{Surv(timeT, statusT); Surv(timeS, statusS)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{dataOvarian} of package frailtypack 3.8.2. Licence: GPL (>= 2.0).
}
\references{
Ovarian cancer Meta-Analysis Project (1991). Cyclophosphamide plus cisplatin plus adriamycin versus Cyclophosphamide, doxorubicin, and cisplatin chemotherapy of ovarian carcinoma: A meta-analysis. Classic Papers and Current Comments, 3, 237-234.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(timeT, statusT) ~ trt, ovarian_meta)
}
\keyword{datasets}
