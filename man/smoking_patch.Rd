% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{smoking_patch}
\alias{smoking_patch}
\docType{data}
\title{Triple Therapy versus Patch for Smoking Cessation}
\description{
금연에서 세 약제 병용과 패치 단독의 재흡연 시간을 비교. 재흡연 시간이 0일인 참여자가 있어 일부 모수모형에서는 처리가 필요함.
}
\usage{smoking_patch}
\format{
A data frame with 125 rows and 14 columns:
\describe{
\item{\code{id}}{patient ID number}
\item{\code{ttr}}{Time in days until relapse}
\item{\code{relapse}}{Indicator of relapse (return to smoking)}
\item{\code{grp}}{Randomly assigned treatment group with levels combination or patchOnly}
\item{\code{age}}{Age in years at time of randomization}
\item{\code{gender}}{Female or Male}
\item{\code{race}}{black, hispanic, white, or other}
\item{\code{employment}}{ft (full-time), pt (part-time), or other}
\item{\code{yearsSmoking}}{Number of years the patient had been a smoker}
\item{\code{levelSmoking}}{heavy or light}
\item{\code{ageGroup2}}{Age group with levels 21-49 or 50+}
\item{\code{ageGroup4}}{Age group with levels 21-34, 35-49, 50-64, or 65+}
\item{\code{priorAttempts}}{The number of prior attempts to quit smoking}
\item{\code{longestNoSmoke}}{The longest period of time, in days, that the patient has previously gone without smoking}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 125
\item One row per: 참여자
\item Treatment group: \code{grp} (combination = 61; patchOnly = 64)
\item Identifier: \code{id}
\item Outcome: \code{Surv(ttr, relapse)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{pharmacoSmoking} of package asaur 0.50. Licence: CC0.
}
\references{
Steinberg, M.B. Greenhaus, S. Schmelzer, A.C. Bover, M.T., Foulds, J., Hoover, D.R., and Carson, J.L. (2009) Triple-combination pharmacotherapy for medically ill smokers: A randomized trial. Annals of Internal Medicine 150, 447-454. Source: This data is from a clinical trial described in Steinberg et al. (2009)
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(ttr, relapse) ~ grp, smoking_patch)
}
\keyword{datasets}
