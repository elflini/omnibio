% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{seborrheic}
\alias{seborrheic}
\docType{data}
\title{Seborrhoeic Dermatitis, Eight Centres}
\description{
지루피부염에서 시험약과 위약의 얼굴, 두피, 가슴 점수를 비교한 다기관 시험.
}
\usage{seborrheic}
\format{
A data frame with 167 rows and 8 columns:
\describe{
\item{\code{center}}{a factor vector for eight centers}
\item{\code{treat}}{a factor with levels placebo and test for placebo and test treatments, resectively}
\item{\code{score1}}{a numeric vector for patient global scores for the face according to 6 categories (0 = cleared, 1 = excellent improvement, 2 = moderate improvement, 3 = slight improvement, 4 = no change, 5 = exacerbation)}
\item{\code{score2}}{a numeric vector for patient global scores for the scalp with same categories as score1}
\item{\code{score3}}{a numeric vector for patient global scores for the chest with same categories as score1}
\item{\code{severity1}}{a numeric vector for the baseline desease severity for the face according to 3 categories (1 = mild, 2 = moderate, 3 = severe)}
\item{\code{severity2}}{a numeric vector for the baseline desease severity for the scalp with same categories as severity1}
\item{\code{severity3}}{a numeric vector for the baseline desease severity for the chest with same categories as severity1}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 167
\item One row per: 환자
\item Treatment group: \code{treat} (placebo = 84; test = 83)
\item Outcome: \code{score1; score2; score3}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{sebor} of package sanon 1.6. Licence: GPL (>= 2).
}
\references{
Ramaswamy R, Koch G, Amara I (1997). "Application of rank analysis of covariance methods to analysis of multiple anatomical regions with treatment for seborrheic dermatitis." Journal of Biopharmaceutical Statistics, 7(3), 403-416.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_wilcoxon(score1 ~ treat, seborrheic)
}
\keyword{datasets}
