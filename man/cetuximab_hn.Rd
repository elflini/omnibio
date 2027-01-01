% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{cetuximab_hn}
\alias{cetuximab_hn}
\docType{data}
\title{Cetuximab with Radiotherapy in Head and Neck Cancer}
\description{
두경부암에서 방사선 단독과 cetuximab 병용을 비교. 공표 곡선에서 생성한 합성 개인자료이며 생존 외삽 예제로 쓰임.
}
\usage{cetuximab_hn}
\format{
A data frame with 424 rows and 4 columns:
\describe{
\item{\code{months}}{Survival in months since the date of diagnosis.}
\item{\code{years}}{Survival in years since the date of diagnosis.}
\item{\code{d}}{0 = censored, 1 = death.}
\item{\code{treat}}{Treatment group: Cetuximab or Control. Both groups also received radiotherapy.}
}
}
\details{
\itemize{
\item Data: Reconstructed from published survival curves
\item Participants: 424
\item One row per: 환자
\item Treatment group: \code{treat} (Control = 213; Cetuximab = 211)
\item Outcome: \code{Surv(months, d)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{cetux} of package survextrap 1.0.2. Licence: GPL (>= 3).
}
\references{
Guyot, P., Ades, A.E., Beasley, M., Lueza, B., Pignon, J.P. and Welton, N.J., (2017). Extrapolation of survival curves from cancer trials using external information. Medical Decision Making, 37(4), pp.353-366. Bonner, J.A., Harari, P.M., Giralt, J., Azarnia, N., Shin, D.M., Cohen, R.B., Jones, C.U., Sur, R., Raben, D., Jassem, J. and Ove, R., (2006) Radiotherapy plus cetuximab for squamous-cell carcinoma of the head and neck. New England Journal of Medicine, 354(6), pp.567-578. Guyot, P., Ades, A.E., Ouwens, M.J. and Welton, N.J., (2012) Enhanced secondary analysis of survival data: reconstructing the data from published Kaplan-Meier survival curves. BMC Medical Research Methodology, 12, pp.1-13.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(months, d) ~ treat, cetuximab_hn)
}
\keyword{datasets}
