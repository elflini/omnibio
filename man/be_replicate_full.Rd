% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{be_replicate_full}
\alias{be_replicate_full}
\docType{data}
\title{Bioequivalence, Four-Period Full Replicate Design}
\description{
4기 반복 교차설계 생물학적 동등성 자료. 결측과 이상값이 있으며 기준약 변동성 척도화 예제로 쓰임.
}
\usage{be_replicate_full}
\format{
A data frame with 298 rows and 6 columns:
\describe{
\item{\code{subject}}{a factor with 77 levels: 1, 2, , 78}
\item{\code{period}}{a factor with 4 levels: 1, 2, 3, 4}
\item{\code{sequence}}{a factor with 2 levels: TRTR, RTRT}
\item{\code{treatment}}{a factor with 2 levels: T, R}
\item{\code{PK}}{a numeric vector of pharmacokinetic responses acceptable for reference-scaling (generally C_\{max\})}
\item{\code{logPK}}{a numeric vector of the natural logarithms of PK}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 77
\item One row per: 투여 기간
\item Treatment group: \code{treatment} (R = 77; T = 77)
\item Identifier: \code{subject}
\item Outcome: \code{logPK}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{rds01} of package replicateBE 1.1.3. Licence: GPL (>= 3).
}
\references{
European Medicines Agency. London, 21 September 2016. Annex II.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(logPK ~ treatment + (1 | subject), be_replicate_full)
}
\keyword{datasets}
