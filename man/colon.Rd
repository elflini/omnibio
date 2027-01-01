% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{colon}
\alias{colon}
\docType{data}
\title{Colon Cancer Adjuvant Trial}
\description{
관찰군/levamisole/levamisole+5-FU 비교. 환자별 재발과 사망 두 행. nodes와 node4의 불일치는 원자료 그대로.
}
\usage{colon}
\format{
A data frame with 1858 rows and 16 columns:
\describe{
\item{\code{id}}{환자 ID}
\item{\code{study}}{연구 코드}
\item{\code{rx}}{치료군}
\item{\code{sex}}{성별 (0=Female; 1=Male)}
\item{\code{age}}{연령 (세)}
\item{\code{obstruct}}{종양 폐색}
\item{\code{perfor}}{천공}
\item{\code{adhere}}{주변 장기 유착}
\item{\code{nodes}}{양성 림프절 수}
\item{\code{status}}{사건 상태}
\item{\code{differ}}{종양 분화도}
\item{\code{extent}}{국소 확장 범위}
\item{\code{surg}}{수술 후 등록까지 시간 범주}
\item{\code{node4}}{양성 림프절 4개 초과}
\item{\code{time}}{사건/중도절단까지 (일)}
\item{\code{etype}}{평가 사건 유형 (1=Recurrence; 2=Death)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 929
\item One row per: 평가변수별 관찰
\item Treatment group: \code{rx} (Obs = 315; Lev = 310; Lev+5FU = 304)
\item Identifier: \code{id}
\item Outcome: \code{Surv(time, status)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{colon} of package survival 3.8-13. Licence: LGPL (>= 2).
}
\references{
JA Laurie, CG Moertel, TR Fleming, HS Wieand, JE Leigh, J Rubin, GW McCormack, JB Gerstner, JE Krook and J Malliard. Surgical adjuvant therapy of large-bowel carcinoma: An evaluation of levamisole and the combination of levamisole and fluorouracil: The North Central Cancer Treatment Group and the Mayo Clinic. J Clinical Oncology, 7:1447-1456, 1989. DY Lin. Cox regression analysis of multivariate failure time data: the marginal approach. Statistics in Medicine, 13:2233-2247, 1994. CG Moertel, TR Fleming, JS MacDonald, DG Haller, JA Laurie, PJ Goodman, JS Ungerleider, WA Emerson, DC Tormey, JH Glick, MH Veeder and JA Maillard. Levamisole and fluorouracil for adjuvant therapy of resected colon carcinoma. New England J of Medicine, 322:352-358, 1990. PMID 2300087 CG Moertel, TR Fleming, JS MacDonald, DG Haller, JA Laurie, CM Tangen, JS Ungerleider, WA Emerson, DC Tormey, JH Glick, MH Veeder and JA Maillard, Fluorouracil plus Levamisole as an effective adjuvant therapy after resection of stage III colon carcinoma: a final report. Annals of Internal Med, 122:321-326, 1995. PMID 7847642
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(time, status) ~ rx, subset(colon, etype == 2))
}
\keyword{datasets}
