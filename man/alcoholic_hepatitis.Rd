% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{alcoholic_hepatitis}
\alias{alcoholic_hepatitis}
\docType{data}
\title{Glucocorticoids plus N-Acetylcysteine in Alcoholic Hepatitis}
\description{
중증 알코올성 간염 174명의 생존. 공표 KM 곡선에서 재구성한 자료이며 군 코드(1, 2)의 뜻은 원 도움말에 없음.
}
\usage{alcoholic_hepatitis}
\format{
A data frame with 174 rows and 3 columns:
\describe{
\item{\code{time}}{the observed survival and censoring times}
\item{\code{censor}}{the censoring indicator}
\item{\code{group}}{the grouping variable}
}
}
\details{
\itemize{
\item Data: Reconstructed from published survival curves
\item Participants: 174
\item One row per: 환자
\item Treatment group: \code{group} (1 = 85; 2 = 89)
\item Outcome: \code{Surv(time, censor)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{hepatitis} of package survELtest 2.0.1. Licence: GPL (>= 2).
}
\references{
P. Guyot, A. E. Ades, M. J. N. M. Ouwens, and N. J. Welton, "Enhanced secondary analysis of survival data: reconstructing the data from published Kaplan-Meier survival curves," BMC Medical Research Methodology, 12(1):9. http://bmcmedresmethodol.biomedcentral.com/articles/10.1186/1471-2288-12-9 Nguyen-Khac et al., "Glucocorticoids plus N-Acetylcysteine in Severe Alcoholic Hepatitis," The New England Journal of Medicine, Vol. 365, No. 19, pp. 1781-1789 (2011). http://www.nejm.org/doi/full/10.1056/NEJMoa1101214#t=article P. Guyot, A. E. Ades, M. J. N. M. Ouwens, and N. J. Welton, "Enhanced secondary analysis of survival data: reconstructing the data from published Kaplan-Meier survival curves," BMC Medical Research Methodology, 12(1):9. http://bmcmedresmethodol.biomedcentral.com/articles/10.1186/1471-2288-12-9 Source: Nguyen-Khac et al., "Glucocorticoids plus N-Acetylcysteine in Severe Alcoholic Hepatitis," The New England Journal of Medicine, Vol. 365, No. 19, pp. 1781-1789 (2011). http://www.nejm.org/doi/full/10.1056/NEJMoa1101214#t=article
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(time, censor) ~ group, alcoholic_hepatitis)
}
\keyword{datasets}
