% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{skin_condition}
\alias{skin_condition}
\docType{data}
\title{Skin Condition Trial, Three Visits}
\description{
피부질환에서 시험약과 위약의 호전 정도를 세 방문에서 기록. 결측이 있음.
}
\usage{skin_condition}
\format{
A data frame with 172 rows and 6 columns:
\describe{
\item{\code{center}}{a factor vector for two centers}
\item{\code{treat}}{a factor with levels A and P for active and placebo treatments, skinectively}
\item{\code{stage}}{a numeric vector for initial severity of the skin condition according to 3 categories (3 = fair, 4 = poor, 5 = exacerbation) at baseline measurement}
\item{\code{res1}}{a numeric vector for extent of improvement at visit 1 according to 5 categories (1 = rapidly improving, 2 = slowly improving, 3 = stable, 4 = slowly worsening, 5 = rapidly worsening)}
\item{\code{res2}}{a numeric vector for extent of improvement at visit 2 with same categories as res1}
\item{\code{res3}}{a numeric vector for extent of improvement at visit 3 with same categories as res1}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 172
\item One row per: 환자
\item Treatment group: \code{treat} (placebo = 84; test = 88)
\item Outcome: \code{cbind(res1, res2, res3)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{skin} of package sanon 1.6. Licence: GPL (>= 2).
}
\references{
Stanish W, Gillings D, Koch G (1978a). "An application of multivariate ratio methods for the analysis of a longitudinal clinical trial with missing data." Biometrics, 34(2), pp. 305-317. Stanish WM, Koch GG, Landis JR (1978b). "A computer program for multivariate ratio analysis (MISCAT)." Computer Programs in Biomedicine, 8(3-4), 197-207.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_wilcoxon(res3 ~ treat, skin_condition)
}
\keyword{datasets}
