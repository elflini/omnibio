% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{chemo_vomiting_crossover}
\alias{chemo_vomiting_crossover}
\docType{data}
\title{Marijuana for Chemotherapy Side Effects, Crossover}
\description{
항암치료 환자 15명의 이중눈가림 교차시험. 구토 횟수를 비교. 투여 순서는 자료에 없음.
}
\usage{chemo_vomiting_crossover}
\format{
A data frame with 15 rows and 3 columns:
\describe{
\item{\code{Subject}}{subject number 1--15}
\item{\code{Marijuana}}{total number of vomiting and retching episodes under marijuana treatment}
\item{\code{Placebo}}{total number of vomiting and retching episodes under placebo treatment}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 15
\item One row per: 환자
\item Identifier: \code{Subject}
\item Outcome: \code{Marijuana - Placebo}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{ex0432} of package Sleuth3 1.0-6. Licence: GPL (>= 2).
}
\references{
Chang, A.E., Shiling, D.J., Stillman, R.C., Goldberg, N.H., Seipp, C.A., Barofsky, I., Simon, R.M. and Rosenberg, S.A. (1979). Delta-9-Tetrahydrocannabinol as an Antiemetic in Cancer Patients Receiving High Dose Methotrexate, Annals of Internal Medicine 91(6): 819-824. Source: Ramsey, F.L. and Schafer, D.W. (2013). The Statistical Sleuth: A Course in Methods of Data Analysis (3rd ed), Cengage Learning.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_wilcoxon(data = chemo_vomiting_crossover, paired = c("Marijuana", "Placebo"))
}
\keyword{datasets}
