% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{gallstone_ncgs}
\alias{gallstone_ncgs}
\docType{data}
\title{National Cooperative Gallstone Study: Serum Cholesterol}
\description{
담석 환자에서 고용량 chenodiol과 위약의 혈청 콜레스테롤을 반복 측정. 결측이 있음.
}
\usage{gallstone_ncgs}
\format{
A data frame with 515 rows and 5 columns:
\describe{
\item{\code{group}}{treatment group (highdose or placebo).}
\item{\code{id}}{patient identifier.}
\item{\code{visit}}{visit index.}
\item{\code{cholest}}{cholesterol measurement.}
\item{\code{time}}{time after the start of the study at which the measurement has been done (in month). Treatment is given at 0+.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 103
\item One row per: 반복 방문
\item Treatment group: \code{group} (highdose = 62; placebo = 41)
\item Identifier: \code{id}
\item Outcome: \code{cholest ~ time}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{ncgsL} of package LMMstar 1.1.0. Licence: GPL-3.
}
\references{
Grundy SM, Lan SP, Lachin J. The effects of chenodiol on biliary lipids and their association with gallstone dissolution in the National Cooperative Gallstone Study (NCGS). J Clin Invest. 1984 Apr;73(4):1156-66. doi: 10.1172/JCI111301.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(cholest ~ group * time + (1 | id), gallstone_ncgs)
}
\keyword{datasets}
