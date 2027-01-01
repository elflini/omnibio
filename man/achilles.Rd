% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{achilles}
\alias{achilles}
\docType{data}
\title{Immediate Mobilisation after Achilles Tendon Rupture}
\description{
아킬레스건 파열에서 즉시 가동과 석고 고정의 일상활동 능력을 비교.
}
\usage{achilles}
\format{
A data frame with 144 rows and 4 columns:
\describe{
\item{\code{Patient}}{a patient identifier variable.}
\item{\code{Treat}}{post-surgery treatments are either immediate mobilisation in a carbon-fibre orthosis with three 1.5cm heel raises (1) or traditional plaster cast immobilisation (2).}
\item{\code{Time}}{recorded at baseline (1), six months (2) and one year (3) post-surgery.}
\item{\code{Activity}}{ability to undertake usual activities post-surgery; this was scored by each patient as either no problem (1), some problem (2) or an inability (3) to perform usual activity (e.g. work, leisure, housework etc).}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 48
\item One row per: 반복 방문
\item Treatment group: \code{Treat} (1 = 22; 2 = 26)
\item Identifier: \code{Patient}
\item Outcome: \code{Activity ~ Time}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{achilles} of package repolr 3.4. Licence: GPL-3.
}
\references{
Costa, M.L., MacMillan, K., Halliday, D., Chester, R., Shepstone, L., Robinson, A.H.N., Donell, S.T. (2006). Randomised controlled trials of immediate weight-bearing mobilisation for rupture of the tendon Achillis. Journal of Bone and Joint Surgery (British) 88-B, 69-77.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_wilcoxon(as.integer(Activity) ~ Treat, subset(achilles, Time == max(Time)))
}
\keyword{datasets}
