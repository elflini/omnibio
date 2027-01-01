% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{be_replicate_partial}
\alias{be_replicate_partial}
\docType{data}
\title{Bioequivalence, Three-Period Partial Replicate Design}
\description{
3기 부분반복 교차설계 생물학적 동등성 자료 24명. 결측이 없음.
}
\usage{be_replicate_partial}
\format{
A data frame with 72 rows and 6 columns:
\describe{
\item{\code{subject}}{a factor with 24 levels: 1, 2, , 24}
\item{\code{period}}{a factor with 3 levels: 1, 2, 3}
\item{\code{sequence}}{a factor with 3 levels: TRR, RTR, RRT}
\item{\code{treatment}}{a factor with 2 levels: T, R}
\item{\code{PK}}{a numeric vector of pharmacokinetic responses acceptable for reference-scaling (generally C_\{max\})}
\item{\code{logPK}}{a numeric vector of the natural logarithms of PK}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 24
\item One row per: 투여 기간
\item Treatment group: \code{treatment} (R = 24; T = 24)
\item Identifier: \code{subject}
\item Outcome: \code{logPK}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{rds02} of package replicateBE 1.1.3. Licence: GPL (>= 3).
}
\references{
European Medicines Agency. London, 21 September 2016. Annex III.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(logPK ~ treatment + (1 | subject), be_replicate_partial)
}
\keyword{datasets}
