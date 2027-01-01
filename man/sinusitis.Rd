% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{sinusitis}
\alias{sinusitis}
\docType{data}
\title{Amoxicillin for Acute Rhinosinusitis}
\description{
급성 부비동염에서 항생제와 대조의 자가보고 호전 여부를 비교.
}
\usage{sinusitis}
\format{
A data frame with 166 rows and 2 columns:
\describe{
\item{\code{group}}{a factor with levels control and treatment}
\item{\code{self_reported_improvement}}{a factor with levels no and yes}
}
}
\details{
\itemize{
\item Data: One row per participant, expanded from a published table
\item Participants: 166
\item One row per: 환자
\item Treatment group: \code{group} (control = 81; treatment = 85)
\item Outcome: \code{self_reported_improvement}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{sinusitis} of package openintro 2.5.1. Licence: GPL-3.
}
\references{
J.M. Garbutt et al. Amoxicillin for Acute Rhinosinusitis: A Randomized Controlled Trial. In: JAMA: The Journal of the American Medical Association 307.7 (2012), pp. 685-692.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(self_reported_improvement ~ group, sinusitis)
}
\keyword{datasets}
