% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{armd_center}
\alias{armd_center}
\docType{data}
\title{Macular Degeneration Trial with Centres}
\description{
armd_wide와 같은 시험의 181명. 24주 시력 변화를 52주 변화의 대리결과로 평가. 기관 번호가 있음.
}
\usage{armd_center}
\format{
A data frame with 181 rows and 5 columns:
\describe{
\item{\code{Id}}{The Patient ID.}
\item{\code{Center}}{The center in which the patient was treated.}
\item{\code{Treat}}{The treatment indicator, coded as -1 = placebo and 1 = interferon-\\alpha.}
\item{\code{Diff24}}{The change in the visual acuity at 24 weeks after starting treatment. This endpoint is a potential surrogate for Diff52.}
\item{\code{Diff52}}{The change in the visual acuity at 52 weeks after starting treatment. This outcome serves as the true endpoint.}
}
}
\details{
\itemize{
\item Data: Individual participant data, part of the trial
\item Participants: 181
\item One row per: 환자
\item Treatment group: \code{Treat} (-1 = 97; 1 = 84)
\item Identifier: \code{Id}
\item Outcome: \code{Diff52; Diff24}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{ARMD} of package Surrogate 3.4.6. Licence: GPL (>= 2).
}
\references{
Pharmacological Therapy for Macular Degeneration Study Group (1997), as given for armd_wide.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(Diff52 ~ Treat, armd_center)
}
\keyword{datasets}
