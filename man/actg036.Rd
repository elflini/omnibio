% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{actg036}
\alias{actg036}
\docType{data}
\title{ACTG 036: Zidovudine in Hemophilia Patients with HIV}
\description{
유전성 응고장애가 있는 HIV 감염인에서 zidovudine과 위약을 비교. actg019와 변수가 같음.
}
\usage{actg036}
\format{
A data frame with 183 rows and 5 columns:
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
\item Participants: 183
\item One row per: 환자
\item Treatment group: \code{treatment} (0 = 94; 1 = 89)
\item Outcome: \code{outcome}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{actg036} of package hdbayes 0.2.0. Licence: MIT.
}
\references{
Merigan, T., Amato, D., Balsley, J., Power, M., Price, W., Benoit, S., Perez-Michael, A., Brownstein, A., Kramer, A., and Brettler, D. (1991). Placebo-controlled trial to evaluate zidovudine in treatment of human immunodeficiency virus infection in asymptomatic patients with hemophilia. NHF-ACTG 036 Study Group. Blood, 78(4), 900–906. Chen, M.-H., Ibrahim, J. G., and Yiannoutsos, C. (1999). Prior elicitation, Variable Selection and Bayesian computation for Logistic Regression Models. Journal of the Royal Statistical Society Series B: Statistical Methodology, 61(1), 223–242.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(outcome ~ treatment, actg036)
}
\keyword{datasets}
