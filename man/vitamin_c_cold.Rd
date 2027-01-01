% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{vitamin_c_cold}
\alias{vitamin_c_cold}
\docType{data}
\title{Vitamin C and the Common Cold}
\description{
감기 철에 비타민 C 1,000 mg 또는 위약을 복용한 자원자의 감기 발생 집계표.
}
\usage{vitamin_c_cold}
\format{
A data frame with 2 rows and 3 columns:
\describe{
\item{\code{Treatment}}{a factor with levels "Placebo" and "VitC"}
\item{\code{Cold}}{the number of who got colds}
\item{\code{NoCold}}{the number that did not get any colds}
}
}
\details{
\itemize{
\item Data: Aggregate data
\item Participants: 818
\item One row per: 집단
\item Treatment group: \code{Treatment}
\item Outcome: \code{cbind(Cold, NoCold)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{case1802} of package Sleuth3 1.0-6. Licence: GPL (>= 2).
}
\references{
Anderson, T.W., Reid, D.B.W. and Beaton, G. H. (1972). Vitamin C and the Common Cold, Canadian Medial Association Journal 107: 503-508. Source: Ramsey, F.L. and Schafer, D.W. (2013). The Statistical Sleuth: A Course in Methods of Data Analysis (3rd ed), Cenage Learning.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(as.matrix(vitamin_c_cold[c("Cold", "NoCold")]))
}
\keyword{datasets}
