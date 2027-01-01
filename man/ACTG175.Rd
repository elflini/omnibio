% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{ACTG175}
\alias{ACTG175}
\docType{data}
\title{ACTG175 HIV Trial}
\description{
HIV 감염 성인의 네 가지 항레트로바이러스 치료 비교.
}
\usage{ACTG175}
\format{
A data frame with 2139 rows and 27 columns:
\describe{
\item{\code{pidnum}}{대상자 식별번호}
\item{\code{age}}{기저 연령 (세)}
\item{\code{wtkg}}{기저 체중 (kg)}
\item{\code{hemo}}{혈우병 여부 (0=No; 1=Yes)}
\item{\code{homo}}{동성 간 성적 활동 여부 (0=No; 1=Yes)}
\item{\code{drugs}}{정맥주사 약물 사용력 (0=No; 1=Yes)}
\item{\code{karnof}}{Karnofsky 수행 상태 점수 (0–100)}
\item{\code{oprior}}{이전 비-ZDV 항레트로바이러스 치료 (0=No; 1=Yes)}
\item{\code{z30}}{최근 30일 ZDV 사용 (0=No; 1=Yes)}
\item{\code{zprior}}{이전 ZDV 사용 (0=No; 1=Yes)}
\item{\code{preanti}}{이전 항레트로바이러스 치료 기간 (일)}
\item{\code{race}}{인종 (0=White; 1=Non-white)}
\item{\code{gender}}{성별 (0=Female; 1=Male)}
\item{\code{str2}}{항레트로바이러스 치료 경험 (0=Naive; 1=Experienced)}
\item{\code{strat}}{이전 항레트로바이러스 치료 기간 층화 (1=Naive; 2=>1 to 52 weeks; 3=>52 weeks)}
\item{\code{symptom}}{증상 여부 (0=Asymptomatic; 1=Symptomatic)}
\item{\code{treat}}{치료 지시자 (0=ZDV only; 1=Other therapy)}
\item{\code{offtrt}}{96주 이전 치료 중단 (0=No; 1=Yes)}
\item{\code{cd40}}{기저 CD4 세포 수}
\item{\code{cd420}}{20주 CD4 세포 수}
\item{\code{cd496}}{96주 CD4 세포 수}
\item{\code{r}}{96주 CD4 관측 여부 (0=Missing; 1=Observed)}
\item{\code{cd80}}{기저 CD8 세포 수}
\item{\code{cd820}}{20주 CD8 세포 수}
\item{\code{cens}}{복합 사건 관측 여부 (0=Censored; 1=Event)}
\item{\code{days}}{복합 사건 또는 중도절단까지 시간 (일)}
\item{\code{arms}}{무작위배정 치료군 (0=ZDV; 1=ZDV + ddI; 2=ZDV + ddC; 3=ddI)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 2139
\item One row per: 환자
\item Treatment group: \code{arms} (0 = 532; 1 = 522; 2 = 524; 3 = 561)
\item Identifier: \code{pidnum}
\item Outcome: \code{Surv(days, cens); cd420}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{ACTG175} of package speff2trial 1.0.5. Licence: GPL-2.
}
\references{
Hammer SM, et al. (1996), "A trial comparing nucleoside monotherapy with combination therapy in HIV-infected adults with CD4 cell counts from 200 to 500 per cubic millimeter.", New England Journal of Medicine, 335:1081-1090.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(days, cens) ~ arms, ACTG175)
}
\keyword{datasets}
