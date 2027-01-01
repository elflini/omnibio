% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{polyps}
\alias{polyps}
\docType{data}
\title{Sulindac Polyp Trial}
\description{
가족성 선종성 용종증 환자 22명의 sulindac 대 위약 시험. 기저/3개월/12개월 용종 수.
}
\usage{polyps}
\format{
A data frame with 22 rows and 7 columns:
\describe{
\item{\code{participant_id}}{환자 ID}
\item{\code{sex}}{성별}
\item{\code{age}}{연령 (세)}
\item{\code{baseline}}{기저 대장 용종 수}
\item{\code{treatment}}{Sulindac 또는 위약 배정군}
\item{\code{number3m}}{3개월 대장 용종 수}
\item{\code{number12m}}{12개월 대장 용종 수}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 22
\item One row per: 환자
\item Treatment group: \code{treatment} (placebo = 11; sulindac = 11)
\item Identifier: \code{participant_id}
\item Outcome: \code{number3m; number12m}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{polyps} of package medicaldata 0.2.0. Licence: MIT.
}
\references{
This data set is from a study published in 1993 in the New England Journal of Medicine, F. M. Giardiello, S. R. Hamilton, A. J. Krush, S. Piantadosi, L. M. Hylind, P. Celano, S. V. Booker, C. R. Robinson and G. J. A. Offerhaus (1993), Treatment of colonic and rectal adenomas with sulindac in familial adenomatous polyposis. New England Journal of Medicine, 328(18), 1313-1316. This dataset is derived from and improved upon from the HSAUR package.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_wilcoxon(number12m ~ treatment, polyps)
}
\keyword{datasets}
