% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{migraine_acupuncture}
\alias{migraine_acupuncture}
\docType{data}
\title{Ear Acupuncture for Migraine}
\description{
편두통에서 적절한 경혈과 부적절한 경혈의 이침 효과를 비교.
}
\usage{migraine_acupuncture}
\format{
A data frame with 89 rows and 2 columns:
\describe{
\item{\code{group}}{a factor with levels control treatment}
\item{\code{pain_free}}{a factor with levels no yes}
}
}
\details{
\itemize{
\item Data: One row per participant, expanded from a published table
\item Participants: 89
\item One row per: 환자
\item Treatment group: \code{group} (control = 46; treatment = 43)
\item Outcome: \code{pain_free}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{migraine} of package openintro 2.5.1. Licence: GPL-3.
}
\references{
G. Allais et al. Ear acupuncture in the treatment of migraine attacks: a randomized trial on the efficacy of appropriate versus inappropriate acupoints. In: Neurological Sci. 32.1 (2011), pp. 173-175.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(pain_free ~ group, migraine_acupuncture)
}
\keyword{datasets}
