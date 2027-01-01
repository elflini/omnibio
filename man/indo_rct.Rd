% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{indo_rct}
\alias{indo_rct}
\docType{data}
\title{Indomethacin Post-ERCP Trial}
\description{
ERCP 후 췌장염 예방을 위한 indomethacin 대 위약의 602명 RCT.
}
\usage{indo_rct}
\format{
A data frame with 602 rows and 33 columns:
\describe{
\item{\code{id}}{환자 식별번호}
\item{\code{site}}{등록 연구기관}
\item{\code{age}}{연령 (세)}
\item{\code{risk}}{췌장염 위험 점수}
\item{\code{gender}}{성별}
\item{\code{outcome}}{ERCP 후 췌장염 발생}
\item{\code{sod}}{Oddi 괄약근 기능장애}
\item{\code{pep}}{ERCP 후 췌장염 과거력}
\item{\code{recpanc}}{재발성 췌장염 과거력}
\item{\code{psphinc}}{췌관 괄약근 절개술}
\item{\code{precut}}{유두 사전 절개}
\item{\code{difcan}}{삽관 곤란}
\item{\code{pneudil}}{유두 풍선 확장술}
\item{\code{amp}}{팽대부 절제술}
\item{\code{paninj}}{췌관 조영제 주입}
\item{\code{acinar}}{영상상 선방 조영}
\item{\code{brush}}{췌관 솔질 검체 채취}
\item{\code{asa81}}{아스피린 81 mg 사용}
\item{\code{asa325}}{아스피린 325 mg 사용}
\item{\code{asa}}{아스피린 사용}
\item{\code{prophystent}}{예방적 췌관 스텐트}
\item{\code{therastent}}{치료적 췌관 스텐트}
\item{\code{pdstent}}{췌관 스텐트 사용}
\item{\code{sodsom}}{Oddi 괄약근 내압검사}
\item{\code{bsphinc}}{담도 괄약근 절개술}
\item{\code{bstent}}{담도 스텐트 삽입}
\item{\code{chole}}{총담관 결석}
\item{\code{pbmal}}{췌장 또는 담도 악성종양}
\item{\code{train}}{수련의 시술 참여}
\item{\code{status}}{외래·입원 상태}
\item{\code{type}}{Oddi 괄약근 기능장애 유형 (0–3)}
\item{\code{rx}}{Indomethacin 또는 위약 배정군}
\item{\code{bleed}}{위장관 출혈 발생}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 602
\item One row per: 환자
\item Treatment group: \code{rx} (0_placebo = 307; 1_indomethacin = 295)
\item Identifier: \code{id}
\item Outcome: \code{outcome}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{indo_rct} of package medicaldata 0.2.0. Licence: MIT.
}
\references{
This data set is sourced from the authors of the 2012 manuscript in the New England Journal of Medicine, entitled, A Randomized Trial of Rectal Indomethacin to Prevent Post-ERCP Pancreatitis, pages 1414-1422 volume 366, in the April 12, 2012 edition, authored by the Elmunzer, BJ, Higgins PDR, et al. You can find the manuscript at Indomethacin to Prevent Post-ERCP Pancreatitis.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(outcome ~ rx, indo_rct)
}
\keyword{datasets}
