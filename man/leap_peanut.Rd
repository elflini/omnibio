% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{leap_peanut}
\alias{leap_peanut}
\docType{data}
\title{LEAP: Early Peanut Introduction}
\description{
땅콩 알레르기 고위험 영아 640명을 땅콩 섭취 또는 회피에 배정.
}
\usage{leap_peanut}
\format{
A data frame with 640 rows and 7 columns:
\describe{
\item{\code{participant.ID}}{Character vector, unique identifier for each participant.}
\item{\code{stratum}}{Factor, outcome of a skin prick test (SPT) conducted before randomization, with levels SPT-Negative, participant shows no evidence of peanut allergy, and SPT-Positive, evidence of a peanut allergy. Participants were randomized separately within each stratum. The primary analysis of the study is typically restricted to the SPT-Negative group.}
\item{\code{treatment.group}}{Factor, randomized assignment for each participant, with levels Peanut Avoidance and Peanut Consumption}
\item{\code{age.months}}{Participant age in months at randomization.}
\item{\code{sex}}{Factor, sex of participant with levels Female and Male}
\item{\code{primary.ethnicity}}{Factor variable with levels Asian, Black, Other, Mixed, and White.}
\item{\code{overall.V60.outcome}}{Factor, indicating whether after 5 years, the participant had an allergic reaction in the OFC, with levels for having a reaction to a peanut based oral food challenge, with levels (FAIL OFC) (allergic reaction), (PASS OFC) (no allergic reaction)}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 640
\item One row per: 참여자
\item Treatment group: \code{treatment.group} (Peanut Avoidance = 321; Peanut Consumption = 319)
\item Identifier: \code{participant.ID}
\item Outcome: \code{overall.V60.outcome}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{LEAP} of package openintro 2.5.1. Licence: GPL-3; ImmPort User Agreement (SDY660).
}
\references{
Du Toit, George, et al. "Randomized trial of peanut consumption in infants at risk for peanut allergy." New England Journal of Medicine 372.9 (2015): 803-813. doi 10.1056/nejmoa1414850 Source: These data are a subset of variables from the file ADSTART0_2015-03-03_14-20-10.txt, available by downloading study files from https://www.immport.org/shared/study/SDY660
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(overall.V60.outcome ~ treatment.group, leap_peanut)
}
\keyword{datasets}
