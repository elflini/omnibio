% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{schizo_risperidone}
\alias{schizo_risperidone}
\docType{data}
\title{Risperidone in Schizophrenia: Five Trials}
\description{
조현병 다섯 시험을 합친 개인자료. PANSS, BPRS, CGI의 변화량.
}
\usage{schizo_risperidone}
\format{
A data frame with 2128 rows and 9 columns:
\describe{
\item{\code{Id}}{The patient ID.}
\item{\code{InvestId}}{The ID of the investigator (psychiatrist) who treated the patient.}
\item{\code{Treat}}{The treatment indicator, coded as -1 = control and 1 = Risperidone.}
\item{\code{CGI}}{The change in the CGI score (= score at the start of the treatment - score at the end of the treatment).}
\item{\code{PANSS}}{The change in the PANSS score.}
\item{\code{BPRS}}{The change in the BPRS score.}
\item{\code{PANSS_Bin}}{The dichotomized PANSS change score, coded as 1 = a reduction of 20\% or more in the PANSS score (score at the end of the treatment relative to score at the beginning of the treatment), 0 = otherwise.}
\item{\code{BPRS_Bin}}{The dichotomized BPRS change score, coded as 1 = a reduction of 20\% or more in the BPRS score (score at the end of the treatment relative to score at the beginning of the treatment), 0 = otherwise.}
\item{\code{CGI_Bin}}{The sichtomized change in the CGI score, coded as 1 = a change of more than 3 points on the original scale (score at the end of the treatment relative to score at the beginning of the treatment), 0 = otherwise.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 2128
\item One row per: 환자
\item Treatment group: \code{Treat} (-1 = 537; 1 = 1591)
\item Identifier: \code{Id}
\item Outcome: \code{PANSS; BPRS; CGI}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{Schizo} of package Surrogate 3.4.6. Licence: GPL (>= 2).
}
\references{
Not given in the source documentation.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(PANSS ~ Treat, schizo_risperidone)
}
\keyword{datasets}
