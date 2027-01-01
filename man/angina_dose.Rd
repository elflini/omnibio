% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{angina_dose}
\alias{angina_dose}
\docType{data}
\title{Dose Response in Angina Pectoris}
\description{
협심증 약의 용량별 무통 보행시간 변화.
}
\usage{angina_dose}
\format{
A data frame with 50 rows and 2 columns:
\describe{
\item{\code{dose}}{a factor with levels 0, 1, 2, 3, 4}
\item{\code{response}}{a numeric vector giving the change from pretreatment as measured in minutes of pain-free walking.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 50
\item One row per: 환자
\item Treatment group: \code{dose} (0 = 10; 1 = 10; 2 = 10; 3 = 10; 4 = 10)
\item Outcome: \code{response}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{angina} of package mratios 1.4.4. Licence: GPL-2.
}
\references{
Westfall PH, Tobias RD, Rom D, Wolfinger RD, Hochberg Y. Multiple Comparisons and Multiple Tests Using the SAS System. Cary, NC: SAS Institute Inc.; 1999, p. 164.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_anova(response ~ dose, angina_dose)
}
\keyword{datasets}
