% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{actg320}
\alias{actg320}
\docType{data}
\title{ACTG 320: Indinavir Added to Nucleosides in HIV}
\description{
HIV 감염인에서 indinavir(IDV) 포함 병용요법과 대조요법을 비교. AIDS 진단 또는 사망, 사망 단독의 두 생존시간이 있음.
}
\usage{actg320}
\format{
A data frame with 1151 rows and 16 columns:
\describe{
\item{\code{id}}{Identification Code}
\item{\code{time}}{Time to AIDS diagnosis or death (days).}
\item{\code{censor}}{Event indicator. 1 = AIDS defining diagnosis, 0 = Otherwise.}
\item{\code{time_d}}{Time to death (days)}
\item{\code{censor_d}}{Event indicator for death (only). 1 = Death, 0 = Otherwise.}
\item{\code{tx}}{Treatment indicator. 1 = Treatment includes IDV, 0 = Control group.}
\item{\code{txgrp}}{Treatment group indicator. 1 = ZDV + 3TC. 2 = ZDV + 3TC + IDV. 3 = d4T + 3TC. 4 = d4T + 3TC + IDV.}
\item{\code{strat2}}{CD4 stratum at screening. 0 = CD4 <= 50. 1 = CD4 > 50.}
\item{\code{sex}}{0 = Male. 1 = Female.}
\item{\code{raceth}}{Race/Ethnicity. 1 = White Non-Hispanic. 2 = Black Non-Hispanic. 3 = Hispanic. 4 = Asian, Pacific Islander. 5 = American Indian, Alaskan Native. 6 = Other/unknown.}
\item{\code{ivdrug}}{IV drug use history. 1 = Never. 2 = Currently. 3 = Previously.}
\item{\code{hemophil}}{Hemophiliac. 1 = Yes. 0 = No.}
\item{\code{karnof}}{Karnofsky Performance Scale. 100 = Normal; no complaint no evidence of disease. 90 = Normal activity possible; minor signs/symptoms of disease. 80 = Normal activity with effort; some signs/symptoms of disease. 70 = Cares for self; normal activity/active work not possible.}
\item{\code{cd4}}{Baseline CD4 count (Cells/Milliliter).}
\item{\code{priorzdv}}{Months of prior ZDV use (months).}
\item{\code{age}}{Age at Enrollment (years).}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 1151
\item One row per: 환자
\item Treatment group: \code{tx} (0 = 577; 1 = 574)
\item Identifier: \code{id}
\item Outcome: \code{Surv(time, censor)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{actg} of package GLDreg 1.1.2. Licence: GPL (>= 3).
}
\references{
Hosmer, D.W. and Lemeshow, S. and May, S. (2008) Applied Survival Analysis: Regression Modeling of Time to Event Data: Second Edition, John Wiley and Sons Inc., New York, NY Source: https://hivdb.stanford.edu/pages/clinicalStudyData/ACTG320.html
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(time, censor) ~ tx, actg320)
}
\keyword{datasets}
