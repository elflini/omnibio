% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{hips_spondylitis}
\alias{hips_spondylitis}
\docType{data}
\title{Hip Stretching in Ankylosing Spondylitis}
\description{
강직척추염 39명을 스트레칭과 표준치료에 2:1로 배정. 환자마다 양쪽 고관절 두 행이 있으므로 군집을 고려해야 함.
}
\usage{hips_spondylitis}
\format{
A data frame with 78 rows and 7 columns:
\describe{
\item{\code{fbef}}{flexion angle before}
\item{\code{faft}}{flexion angle after}
\item{\code{rbef}}{rotation angle before}
\item{\code{raft}}{rotation angle after}
\item{\code{grp}}{treatment group - a factor with levels control treat}
\item{\code{side}}{side of the body - a factor with levels right left}
\item{\code{person}}{id for the individual}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 39
\item One row per: 관절
\item Treatment group: \code{grp} (control = 12; treat = 27)
\item Identifier: \code{person}
\item Outcome: \code{faft - fbef; raft - rbef}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{hips} of package faraway 1.0.9. Licence: GPL.
}
\references{
Chatfield C. (1995) Problem Solving: A Statistician's Guide, 2ed Chapman Hall.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(faft ~ grp + fbef + (1 | person), hips_spondylitis)
}
\keyword{datasets}
