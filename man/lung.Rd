% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{lung}
\alias{lung}
\docType{data}
\title{NCCTG Lung Cancer: Prognostic Data}
\description{
진행성 폐암의 예후 자료. 공개 데이터에 치료군 정보가 없으며 무작위배정 효과 분석용 아님.
}
\usage{lung}
\format{
A data frame with 228 rows and 10 columns:
\describe{
\item{\code{inst}}{기관 코드}
\item{\code{time}}{생존기간 (일)}
\item{\code{status}}{사건 상태 (1=Censored; 2=Death)}
\item{\code{age}}{연령 (세)}
\item{\code{sex}}{성별 (1=Male; 2=Female)}
\item{\code{ph.ecog}}{ECOG 수행 상태}
\item{\code{ph.karno}}{의사 Karnofsky 점수}
\item{\code{pat.karno}}{환자 Karnofsky 점수}
\item{\code{meal.cal}}{식사 열량}
\item{\code{wt.loss}}{6개월 체중 감소 (lb)}
}
}
\details{
\itemize{
\item Data: Clinical data; randomised treatment groups absent or not documented
\item Participants: 228
\item One row per: 환자
\item Outcome: \code{Surv(time, status == 2)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{lung} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
Loprinzi CL. Laurie JA. Wieand HS. Krook JE. Novotny PJ. Kugler JW. Bartel J. Law M. Bateman M. Klatt NE. et al. Prospective evaluation of prognostic variables from patient-completed questionnaires. North Central Cancer Treatment Group. Journal of Clinical Oncology. 12(3):601-7, 1994. Source: Terry Therneau
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(time, status == 2) ~ sex, lung)
}
\keyword{datasets}
