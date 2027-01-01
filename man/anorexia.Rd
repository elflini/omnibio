% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{anorexia}
\alias{anorexia}
\docType{data}
\title{Anorexia Weight Change}
\description{
세 치료군의 치료 전후 체중 비교 자료. 공개 도움말에 무작위배정 여부 명시 없음.
}
\usage{anorexia}
\format{
A data frame with 72 rows and 3 columns:
\describe{
\item{\code{Treat}}{신경성 식욕부진 치료군}
\item{\code{Prewt}}{치료 전 체중 (lb)}
\item{\code{Postwt}}{치료 후 체중 (lb)}
}
}
\details{
\itemize{
\item Data: Clinical data; randomised treatment groups absent or not documented
\item Participants: 72
\item One row per: 환자
\item Treatment group: \code{Treat} (CBT = 29; Cont = 26; FT = 17)
\item Outcome: \code{Postwt - Prewt}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{anorexia} of package MASS 7.3-66. Licence: GPL-2 | GPL-3.
}
\references{
Venables, W. N. and Ripley, B. D. (2002) Modern Applied Statistics with S. Fourth edition. Springer. Source: Hand, D. J., Daly, F., McConway, K., Lunn, D. and Ostrowski, E. eds (1993) A Handbook of Small Data Sets. Chapman & Hall, Data set 285 (p. 229) (Note that the original source mistakenly says that weights are in kg.)
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_ancova(Postwt ~ Treat + Prewt, anorexia)
}
\keyword{datasets}
