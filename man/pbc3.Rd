% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{pbc3}
\alias{pbc3}
\docType{data}
\title{PBC3: Cyclosporin A in Primary Biliary Cirrhosis}
\description{
원발성 담즙성 담관염 349명에서 cyclosporin A와 위약을 비교한 유럽 다기관 시험. 사망과 간이식이 사건. PBC(Mayo)와 다른 시험.
}
\usage{pbc3}
\format{
A data frame with 349 rows and 15 columns:
\describe{
\item{\code{ptno}}{patient identification}
\item{\code{unit}}{hospital (1: Hvidovre, 2: London, 3: Copenhagen, 4: Barcelona, 5: Munich, 6: Lyon)}
\item{\code{tment}}{treatment (0: placebo, 1: CyA)}
\item{\code{sex}}{(1: males, 0: females)}
\item{\code{age}}{age in years}
\item{\code{stage}}{histological stage (1, 2, 3, 4)}
\item{\code{gibleed}}{previous gastrointestinal bleeding (1: yes, 0: no)}
\item{\code{crea}}{creatinine (micromoles/L)}
\item{\code{alb}}{albumin (g/L)}
\item{\code{bili}}{bilirubin (micromoles/L)}
\item{\code{alkph}}{alkaline phosphatase (IU/L)}
\item{\code{asptr}}{aspartate transaminase (IU/L)}
\item{\code{weight}}{body weight (kg)}
\item{\code{days}}{observation time (days)}
\item{\code{status}}{status at observation time (0: censored, 1: liver transplantation, 2 : dead)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 349
\item One row per: 환자
\item Treatment group: \code{tment} (0 = 173; 1 = 176)
\item Identifier: \code{ptno}
\item Outcome: \code{Surv(days, status != 0)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{Pbc3} of package pec 2025.06.24. Licence: GPL (>= 2).
}
\references{
Andersen and Skovgaard. Regression with linear predictors. Springer, 2010. Source: Andersen and Skovgaard. Regression with linear predictors.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_cif(Surv(days, factor(status)) ~ tment, pbc3)
}
\keyword{datasets}
