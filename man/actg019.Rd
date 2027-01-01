% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{actg019}
\alias{actg019}
\docType{data}
\title{ACTG 019: Zidovudine in Asymptomatic HIV Infection}
\description{
무증상 HIV 감염 성인에서 zidovudine과 위약을 비교. actg036의 과거자료(historical data)로 쓰는 베이지안 차용 예제에 적합.
}
\usage{actg019}
\format{
A data frame with 822 rows and 5 columns:
\describe{
\item{\code{outcome}}{outcome variable with 1 indicating death, development of AIDS or AIDS-related complex (ARC) and 0 otherwise}
\item{\code{age}}{patient age in years}
\item{\code{treatment}}{treatment indicator, 0 = placebo, 1 = AZT}
\item{\code{race}}{race indicator, 0 = non-white, 1 = white}
\item{\code{cd4}}{CD4 cell count}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 822
\item One row per: 환자
\item Treatment group: \code{treatment} (0 = 404; 1 = 418)
\item Outcome: \code{outcome}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{actg019} of package hdbayes 0.2.0. Licence: MIT.
}
\references{
Volberding, P. A., Lagakos, S. W., Koch, M. A., Pettinelli, C., Myers, M. W., Booth, D. K., Balfour, H. H., Reichman, R. C., Bartlett, J. A., Hirsch, M. S., Murphy, R. L., Hardy, W. D., Soeiro, R., Fischl, M. A., Bartlett, J. G., Merigan, T. C., Hyslop, N. E., Richman, D. D., Valentine, F. T., Corey, L., and the AIDS Clinical Trials Group of the National Institute of Allergy and Infectious Diseases (1990). Zidovudine in asymptomatic human immunodeficiency virus infection. New England Journal of Medicine, 322(14), 941–949. Chen, M.-H., Ibrahim, J. G., and Yiannoutsos, C. (1999). Prior elicitation, Variable Selection and Bayesian computation for Logistic Regression Models. Journal of the Royal Statistical Society Series B: Statistical Methodology, 61(1), 223–242.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(outcome ~ treatment, actg019)
}
\keyword{datasets}
