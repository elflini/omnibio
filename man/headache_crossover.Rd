% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{headache_crossover}
\alias{headache_crossover}
\docType{data}
\title{Nitric Oxide Synthase Inhibitor for Headache, Crossover}
\description{
두통 환자 16명의 교차시험. 통증 점수 합계를 비교하며 투여 순서(grp)가 있음.
}
\usage{headache_crossover}
\format{
A data frame with 16 rows and 3 columns:
\describe{
\item{\code{vas.active}}{a numeric vector, summary score when given active substance.}
\item{\code{vas.plac}}{a numeric vector, summary score when given placebo treatment.}
\item{\code{grp}}{a numeric vector code, 1: placebo first, 2: active first.}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 16
\item One row per: 환자
\item Treatment group: \code{grp} (1 = 10; 2 = 6)
\item Outcome: \code{vas.active - vas.plac}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{ashina} of package ISwR 2.0-12. Licence: GPL (>= 2).
}
\references{
M.Ashina et al. (1999), Effect of inhibition of nitric oxide synthase on chronic tension-type headache: a randomised crossover trial. Lancet 353, 287-289 Source: Original data.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(data = headache_crossover, paired = c("vas.active", "vas.plac"))
}
\keyword{datasets}
