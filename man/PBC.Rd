% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{PBC}
\alias{PBC}
\docType{data}
\title{Mayo Clinic PBC Trial}
\description{
D-penicillamine과 위약 비교. PBC는 전체 418명이고, load_trial("PBC")는 무작위배정 환자 312명을 불러옵니다.
}
\usage{PBC}
\format{
A data frame with 418 rows and 20 columns:
\describe{
\item{\code{id}}{대상자 식별번호}
\item{\code{time}}{추적 종료까지 시간 (일)}
\item{\code{status}}{추적 종료 상태 (0=Censored; 1=Transplant; 2=Death)}
\item{\code{trt}}{무작위배정 치료군 (1=D-penicillamine; 2=Placebo)}
\item{\code{age}}{등록 시 연령 (세)}
\item{\code{sex}}{성별 (m=Male; f=Female)}
\item{\code{ascites}}{복수 여부 (0=No; 1=Yes)}
\item{\code{hepato}}{간비대 여부 (0=No; 1=Yes)}
\item{\code{spiders}}{거미상 혈관종 (0=No; 1=Yes)}
\item{\code{edema}}{부종 상태 (0=None; 0.5=Edema without diuretics or resolved with diuretics; 1=Edema despite diuretics)}
\item{\code{bili}}{혈청 빌리루빈 (mg/dL)}
\item{\code{chol}}{혈청 콜레스테롤 (mg/dL)}
\item{\code{albumin}}{혈청 알부민 (g/dL)}
\item{\code{copper}}{소변 구리 (µg/day)}
\item{\code{alk.phos}}{알칼리성 인산분해효소 (U/L)}
\item{\code{ast}}{AST (U/mL)}
\item{\code{trig}}{중성지방 (mg/dL)}
\item{\code{platelet}}{혈소판 수 (10³/µL)}
\item{\code{protime}}{프로트롬빈 시간 (초)}
\item{\code{stage}}{조직학적 단계 (1–4)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 418
\item One row per: 환자
\item Treatment group: \code{trt} (1 = 158; 2 = 154)
\item Identifier: \code{id}
\item Outcome: \code{Surv(time, status == 2)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{pbc} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
T Therneau and P Grambsch (2000), Modeling Survival Data: Extending the Cox Model, Springer-Verlag, New York. ISBN: 0-387-98784-3.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(time, status == 2) ~ trt, load_trial("PBC"))
}
\keyword{datasets}
