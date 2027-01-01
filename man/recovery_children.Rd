% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{recovery_children}
\alias{recovery_children}
\docType{data}
\title{Anaesthetic Dose and Recovery in Children}
\description{
수술받는 소아 60명을 네 마취 용량에 배정하고 회복 점수를 측정. 용량은 Dos1~Dos3 지시변수이며 모두 0이면 30.
}
\usage{recovery_children}
\format{
A data frame with 240 rows and 11 columns:
\describe{
\item{\code{y}}{recovery score}
\item{\code{Dos1}}{Dosage=15 (yes = 1, no = 0)}
\item{\code{Dos2}}{Dosage=20 (yes = 1, no = 0)}
\item{\code{Dos3}}{Dosage=25 (yes = 1, no = 0)}
\item{\code{Age}}{Age of child (in months)}
\item{\code{Age2}}{Squared age}
\item{\code{Dur}}{Duration of surgery (in minutes)}
\item{\code{Rep1}}{First repetition (yes = 1, no = 0)}
\item{\code{Rep2}}{Second repetition (yes = 1, no = 0)}
\item{\code{Rep3}}{Third repetition (yes = 1, no = 0)}
\item{\code{Person}}{ID-Variable for each child (1--60)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 60
\item One row per: 반복 방문
\item Identifier: \code{Person}
\item Outcome: \code{y}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{recovery} of package catdata 1.2.5. Licence: GPL-2.
}
\references{
Davis, C.S. (1991) Semi-parametric and Non-parametric Methods for the Analysis of Repeated Measurements with Applications to Clinical Trials. Statistics in Medicine 10, 1959-1980
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
d <- transform(subset(recovery_children, Rep1 == 1), Dose = factor(15 * Dos1 + 20 * Dos2 + 25 * Dos3 + 30 * (Dos1 + Dos2 + Dos3 == 0)))
test_kruskal(y ~ Dose, d)
}
\keyword{datasets}
