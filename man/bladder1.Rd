% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{bladder1}
\alias{bladder1}
\docType{data}
\title{Bladder Cancer: Recurrent Tumours}
\description{
전체 세 치료군의 재발 기록.
}
\usage{bladder1}
\format{
A data frame with 294 rows and 11 columns:
\describe{
\item{\code{id}}{환자 ID}
\item{\code{treatment}}{치료군}
\item{\code{number}}{기저 종양 수}
\item{\code{size}}{최대 기저 종양 크기 (cm)}
\item{\code{recur}}{재발 수}
\item{\code{start}}{구간 시작}
\item{\code{stop}}{구간 종료}
\item{\code{status}}{구간 종료 상태 (0=Censored; 1=Recurrence; 2=Bladder disease death; 3=Other death)}
\item{\code{rtumor}}{재발 시 종양 수}
\item{\code{rsize}}{재발 종양 크기}
\item{\code{enum}}{사건 순번}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 118
\item One row per: 재발/관찰 구간
\item Treatment group: \code{treatment} (placebo = 48; pyridoxine = 32; thiotepa = 38)
\item Identifier: \code{id}
\item Outcome: \code{Surv(start, stop, status == 1)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{bladder1} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
Andrews DF, Hertzberg AM (1985), DATA: A Collection of Problems from Many Fields for the Student and Research Worker, New York: Springer-Verlag. LJ Wei, DY Lin, L Weissfeld (1989), Regression analysis of multivariate incomplete failure time data by modeling marginal distributions. Journal of the American Statistical Association, 84.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_cox(Surv(start, stop, status == 1) ~ treatment, subset(bladder1, stop > start), cluster = "id")
}
\keyword{datasets}
