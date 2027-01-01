% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{help_rct}
\alias{help_rct}
\docType{data}
\title{HELP: Linking Detoxification Patients to Primary Care}
\description{
해독치료 입원환자를 일차의료에 연결하는 중재의 효과를 본 시험 453명.
}
\usage{help_rct}
\format{
A data frame with 453 rows and 30 columns:
\describe{
\item{\code{age}}{subject age at baseline (in years)}
\item{\code{anysubstatus}}{Use of any substance after detoxification (numeric indicator; see anysub).}
\item{\code{anysub}}{use of any substance post-detox: a factor with levels no yes}
\item{\code{cesd}}{Center for Epidemiologic Studies Depression measure at baseline (high scores indicate more depressive symptoms)}
\item{\code{d1}}{lifetime number of hospitalizations for medical problems (measured at baseline)}
\item{\code{daysanysub}}{time (in days) to first use of any substance post-detox}
\item{\code{dayslink}}{time (in days) to linkage to primary care}
\item{\code{drugrisk}}{Risk Assessment Battery drug risk scale at baseline}
\item{\code{e2b}}{number of times in past 6 months entered a detox program (measured at baseline)}
\item{\code{female}}{0 for male, 1 for female}
\item{\code{sex}}{a factor with levels male female}
\item{\code{g1b}}{experienced serious thoughts of suicide in last 30 days (measured at baseline): a factor with levels no yes}
\item{\code{homeless}}{housing status: a factor with levels housed homeless}
\item{\code{i1}}{average number of drinks (standard units) consumed per day, in the past 30 days (measured at baseline)}
\item{\code{i2}}{maximum number of drinks (standard units) consumed per day, in the past 30 days (measured at baseline)}
\item{\code{id}}{subject identifier}
\item{\code{indtot}}{Inventory of Drug Use Consequences (InDUC) total score (measured at baseline)}
\item{\code{linkstatus}}{post-detox linkage to primary care (0 = no, 1 = yes)}
\item{\code{link}}{post-detox linkage to primary care: no yes}
\item{\code{mcs}}{SF-36 Mental Component Score (measured at baseline, lower scores indicate worse status)}
\item{\code{pcs}}{SF-36 Physical Component Score (measured at baseline, lower scores indicate worse status)}
\item{\code{pss_fr}}{perceived social support by friends (measured at baseline, higher scores indicate more support)}
\item{\code{racegrp}}{race/ethnicity: levels black hispanic other white}
\item{\code{satreat}}{any BSAS substance abuse treatment at baseline: no yes}
\item{\code{sexrisk}}{Risk Assessment Battery sex risk score (measured at baseline)}
\item{\code{substance}}{primary substance of abuse: alcohol cocaine heroin}
\item{\code{treat}}{randomized to HELP clinic: no yes}
\item{\code{avg_drinks}}{Average number of drinks (standard units) consumed per day (same as i1).}
\item{\code{max_drinks}}{Maximum number of drinks (standard units) consumed per day (same as i2).}
\item{\code{hospitalizations}}{lifetime number of hospitalizations for medical problems (measured at baseline)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 453
\item One row per: 환자
\item Treatment group: \code{treat} (no = 228; yes = 225)
\item Identifier: \code{id}
\item Outcome: \code{Surv(dayslink, linkstatus == 1); cesd}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{HELPrct} of package mosaicData 0.20.4. Licence: GPL (>= 2).
}
\references{
Samet JH, Larson MJ, Horton NJ, Doyle K, Winter M, and Saitz R. Linking alcohol and drug-dependent adults to primary medical care: A randomized controlled trial of a multi-disciplinary health intervention in a detoxification unit. Addiction, 2003; 98(4):509-516. Source: https://nhorton.people.amherst.edu/help/
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_km(Surv(dayslink, linkstatus == 1) ~ treat, subset(help_rct, !is.na(dayslink)))
}
\keyword{datasets}
