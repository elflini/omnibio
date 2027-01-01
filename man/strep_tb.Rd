% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{strep_tb}
\alias{strep_tb}
\docType{data}
\title{Streptomycin for Tuberculosis, Reconstructed}
\description{
1948년 결핵 스트렙토마이신 임상시험의 재구성 자료. 원본 IPD가 아님.
}
\usage{strep_tb}
\format{
A data frame with 107 rows and 13 columns:
\describe{
\item{\code{patient_id}}{재구성 환자 ID}
\item{\code{arm}}{Streptomycin 또는 대조군}
\item{\code{dose_strep_g}}{Streptomycin 용량 (g)}
\item{\code{dose_PAS_g}}{PAS 용량 (g)}
\item{\code{gender}}{성별}
\item{\code{baseline_condition}}{기저 전신 상태}
\item{\code{baseline_temp}}{기저 체온 범주}
\item{\code{baseline_esr}}{기저 적혈구 침강속도 범주}
\item{\code{baseline_cavitation}}{기저 흉부 영상 공동 여부}
\item{\code{strep_resistance}}{6개월 Streptomycin 내성 등급}
\item{\code{radiologic_6m}}{6개월 흉부 영상 반응 등급}
\item{\code{rad_num}}{6개월 흉부 영상 반응 순위 점수 (1–6)}
\item{\code{improved}}{영상 반응 호전 여부}
}
}
\details{
\itemize{
\item Data: Historical data
\item Participants: 107
\item One row per: 환자
\item Treatment group: \code{arm} (Streptomycin = 55; Control = 52)
\item Identifier: \code{patient_id}
\item Outcome: \code{radiologic_6m; improved}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{strep_tb} of package medicaldata 0.2.0. Licence: MIT.
}
\references{
This data set is reconstructed to the best of my ability from the paper in the British Medical Journal from 1948, entitled, Streptomycin Treatment of Pulmonary Tuberculosis, pages 769-782 in the October 30, 1948 edition, authored by the Streptomycin in Tuberculosis Trials Committee. You can find the pdf at Streptomycin in TB.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(improved ~ arm, strep_tb)
}
\keyword{datasets}
