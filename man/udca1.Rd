% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{udca1}
\alias{udca1}
\docType{data}
\title{UDCA in PBC: First Event}
\description{
첫 평가 사건까지의 추적시간과 기저 변수.
}
\usage{udca1}
\format{
A data frame with 170 rows and 7 columns:
\describe{
\item{\code{id}}{환자 ID}
\item{\code{trt}}{치료군 (0=Placebo; 1=UDCA)}
\item{\code{stage}}{질환 단계}
\item{\code{bili}}{기저 빌리루빈}
\item{\code{riskscore}}{기저 Mayo 위험점수}
\item{\code{futime}}{추적 시간}
\item{\code{status}}{사건 상태}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 170
\item One row per: 환자
\item Treatment group: \code{trt} (0 = 84; 1 = 86)
\item Identifier: \code{id}
\item Outcome: \code{Surv(futime, status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{udca1} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
T. M. Therneau and P. M. Grambsch, Modeling survival data: extending the Cox model. Springer, 2000. K. D. Lindor, E. R. Dickson, W. P Baldus, R.A. Jorgensen, J. Ludwig, P. A. Murtaugh, J. M. Harrison, R. H. Weisner, M. L. Anderson, S. M. Lange, G. LeSage, S. S. Rossi and A. F. Hofman. Ursodeoxycholic acid in the treatment of primary biliary cirrhosis. Gastroenterology, 106:1284-1290, 1994.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(futime, status) ~ trt, udca1)
}
\keyword{datasets}
