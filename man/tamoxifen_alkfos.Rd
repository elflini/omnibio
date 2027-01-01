% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{tamoxifen_alkfos}
\alias{tamoxifen_alkfos}
\docType{data}
\title{Tamoxifen and Alkaline Phosphatase}
\description{
유방암 환자에서 tamoxifen과 위약의 알칼리 인산분해효소를 24개월까지 측정.
}
\usage{tamoxifen_alkfos}
\format{
A data frame with 43 rows and 8 columns:
\describe{
\item{\code{grp}}{a numeric vector, group code (1=placebo, 2=Tamoxifen).}
\item{\code{c0}}{a numeric vector, concentration at baseline.}
\item{\code{c3}}{a numeric vector, concentration after 3 months.}
\item{\code{c6}}{a numeric vector, concentration after 6 months.}
\item{\code{c9}}{a numeric vector, concentration after 9 months.}
\item{\code{c12}}{a numeric vector, concentration after 12 months.}
\item{\code{c18}}{a numeric vector, concentration after 18 months.}
\item{\code{c24}}{a numeric vector, concentration after 24 months.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 43
\item One row per: 환자
\item Treatment group: \code{grp} (1 = 23; 2 = 20)
\item Outcome: \code{cbind(c0, c3, c6, c9, c12, c18, c24)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{alkfos} of package ISwR 2.0-12. Licence: GPL (>= 2).
}
\references{
B. Kristensen et al. (1994), Tamoxifen and bone metabolism in postmenopausal low-risk breast cancer patients: a randomized study. Journal of Clinical Oncology, 12(2):992-997. Source: Original data.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
d <- to_long(tamoxifen_alkfos, c("c0", "c3", "c6", "c9", "c12", "c18", "c24"), times = c(0, 3, 6, 9, 12, 18, 24))
fit_lmm(value ~ grp * visit + (1 | id), d)
}
\keyword{datasets}
