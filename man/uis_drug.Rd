% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{uis_drug}
\alias{uis_drug}
\docType{data}
\title{UIS Drug Treatment Study: Time to Relapse}
\description{
약물중독 입소치료의 짧은 프로그램과 긴 프로그램을 비교. 원자료 628명 중 결측이 없는 575명.
}
\usage{uis_drug}
\format{
A data frame with 575 rows and 18 columns:
\describe{
\item{\code{ID}}{Identification Code; 1 - 628}
\item{\code{AGE}}{Age at Enrollment; Years}
\item{\code{BECK}}{Beck DepressionScore; 0.000 - 54.000}
\item{\code{HC}}{Heroin/Cocaine Use During; 1 = Heroin & Cocaine; 3 Months Prior to Admission; 2 = Heroin Only; 3 = Cocaine Only; 4 = Neither Heroin nor Cocaine}
\item{\code{IV}}{History of IV Drug Use; 1 = Never; 2 = Previous; 3 = Recent}
\item{\code{NDT}}{Number of Prior Drug Treatments; 0 - 40}
\item{\code{RACE}}{Subject's Race; 0 = White; 1 = Non-White}
\item{\code{TREAT}}{Treatment Randomization; 0 = Short; Assignment; 1 = Long}
\item{\code{SITE}}{Treatment Site; 0 = A; 1 = B}
\item{\code{LEN.T}}{Length of Stay in Treatment; Days; (Admission Date to Exit Date)}
\item{\code{TIME}}{Time to Drug Relapse; Days; (Measured from Admission Date)}
\item{\code{CENSOR}}{Event for Treating Lost to; 1 = Returned to Drugs; Follow-Up as Returned to Drugs; or Lost to Follow-Up; 0 = Otherwise}
\item{\code{Y}}{log of TIME;}
\item{\code{ND1}}{Component of NDT;}
\item{\code{ND2}}{Component of NDT;}
\item{\code{LNDT}}{;}
\item{\code{FRAC}}{Compliance fraction; LEN.T/90 for short trt; LEN.T/180 for long trt}
\item{\code{IV3}}{Recent IV use; 1 = Yes; 0 = No}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 575
\item One row per: 환자
\item Treatment group: \code{TREAT} (0 = 289; 1 = 286)
\item Identifier: \code{ID}
\item Outcome: \code{Surv(TIME, CENSOR)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{uis} of package quantreg 6.1. Licence: GPL (>= 2).
}
\references{
Hosmer,D.W. and Lemeshow, S. (1998) Applied Survival Analysis: Regression Modeling of Time to Event Data, John Wiley and Sons Inc., New York, NY Source: Table 1.3 of Hosmer,D.W. and Lemeshow, S. (1998)
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(TIME, CENSOR) ~ TREAT, uis_drug)
}
\keyword{datasets}
