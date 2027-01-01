% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{pbcseq}
\alias{pbcseq}
\docType{data}
\title{PBC Trial: Follow-Up Laboratory Tests}
\description{
PBC 무작위배정 환자의 추적 혈액검사. 방문별 반복 측정이며 원자료 pbc와 일부 기저값이 다름.
}
\usage{pbcseq}
\format{
A data frame with 1945 rows and 19 columns:
\describe{
\item{\code{id}}{대상자 식별번호}
\item{\code{futime}}{Number of days between enrolment and death, transplantation or end of follow-up.}
\item{\code{status}}{추적 종료 상태 (0=Censored; 1=Transplant; 2=Death)}
\item{\code{trt}}{무작위배정 치료군 (1=D-penicillamine; 2=Placebo)}
\item{\code{age}}{등록 시 연령 (세)}
\item{\code{sex}}{성별 (m=Male; f=Female)}
\item{\code{day}}{등록 후 방문일까지 시간 (일)}
\item{\code{ascites}}{복수 여부 (0=No; 1=Yes)}
\item{\code{hepato}}{간비대 여부 (0=No; 1=Yes)}
\item{\code{spiders}}{거미상 혈관종 (0=No; 1=Yes)}
\item{\code{edema}}{부종 상태 (0=None; 0.5=Edema without diuretics or resolved with diuretics; 1=Edema despite diuretics)}
\item{\code{bili}}{혈청 빌리루빈 (mg/dL)}
\item{\code{chol}}{혈청 콜레스테롤 (mg/dL)}
\item{\code{albumin}}{혈청 알부민 (방문 시점)}
\item{\code{alk.phos}}{알칼리성 인산분해효소 (U/L)}
\item{\code{ast}}{AST (U/mL)}
\item{\code{platelet}}{혈소판 수 (10³/µL)}
\item{\code{protime}}{프로트롬빈 시간 (초)}
\item{\code{stage}}{조직학적 단계 (1–4)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 312
\item One row per: 반복 방문
\item Treatment group: \code{trt} (0 = 154; 1 = 158)
\item Identifier: \code{id}
\item Outcome: \code{bili ~ day}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{pbcseq} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
Murtaugh PA. Dickson ER. Van Dam GM. Malinchoc M. Grambsch PM. Langworthy AL. Gips CH. "Primary biliary cirrhosis: prediction of short-term survival based on repeated patient visits." Hepatology. 20(1.1):126-34, 1994. Fleming T and Harrington D., "Counting Processes and Survival Analysis", Wiley, New York, 1991. Source: T Therneau and P Grambsch, "Modeling Survival Data: Extending the Cox Model", Springer-Verlag, New York, 2000. ISBN: 0-387-98784-3.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(log(bili) ~ trt * day + (1 | id), transform(pbcseq, day = day / 365.25))
}
\keyword{datasets}
