% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{scurvy}
\alias{scurvy}
\docType{data}
\title{James Lind's Scurvy Trial, Reconstructed}
\description{
역사적 괴혈병 치료 비교의 재구성 자료. 현대적 RCT 및 원본 IPD로 해석하지 않음.
}
\usage{scurvy}
\format{
A data frame with 12 rows and 8 columns:
\describe{
\item{\code{study_id}}{재구성 대상자 ID}
\item{\code{treatment}}{괴혈병 치료군}
\item{\code{dosing_regimen_for_scurvy}}{치료 용량 및 투여 일정 설명}
\item{\code{gum_rot_d6}}{6일째 잇몸 병변 중증도}
\item{\code{skin_sores_d6}}{6일째 피부 병변 중증도}
\item{\code{weakness_of_the_knees_d6}}{6일째 무릎 쇠약 중증도}
\item{\code{lassitude_d6}}{6일째 전신 쇠약 중증도}
\item{\code{fit_for_duty_d6}}{6일째 선원 업무 수행 가능 여부}
}
}
\details{
\itemize{
\item Data: Historical data
\item Participants: 12
\item One row per: 환자
\item Treatment group: \code{treatment} (cider = 2; citrus = 2; dilute_sulfuric_acid = 2; purgative_mixture = 2; sea_water = 2; vinegar = 2)
\item Identifier: \code{study_id}
\item Outcome: \code{gum_rot_d6; fit_for_duty_d6}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{scurvy} of package medicaldata 0.2.0. Licence: MIT.
}
\references{
This data set is faithfully reconstructed from a report published in 1757 as A Treatise on the Scurvy in 3 Parts, by James Lind, pp. 149-153, and you can find a scan of the source document that you can read yourself on Google Books here.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
tab_cross(fit_for_duty_d6 ~ treatment, scurvy)
}
\keyword{datasets}
