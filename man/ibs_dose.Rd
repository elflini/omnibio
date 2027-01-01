% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{ibs_dose}
\alias{ibs_dose}
\docType{data}
\title{Dose Finding in Irritable Bowel Syndrome}
\description{
과민대장증후군의 용량탐색 시험을 완료한 369명. 용량은 1~4로 가려져 있음.
}
\usage{ibs_dose}
\format{
A data frame with 369 rows and 3 columns:
\describe{
\item{\code{gender}}{a factor specifying the gender}
\item{\code{resp}}{a numeric vector}
\item{\code{dose}}{a numeric vector}
}
}
\details{
\itemize{
\item Data: Individual participant data, part of the trial
\item Participants: 369
\item One row per: 환자
\item Treatment group: \code{dose} (0 = 71; 1 = 78; 2 = 75; 3 = 72; 4 = 73)
\item Outcome: \code{resp}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{IBScovars} of package DoseFinding 1.4-2. Licence: GPL-3.
}
\references{
Biesheuvel E, Hothorn LA. Many-to-one comparisons in stratified designs. Biometrical Journal. 2002;44(1):101-116.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_anova(resp ~ dose, ibs_dose)
}
\keyword{datasets}
