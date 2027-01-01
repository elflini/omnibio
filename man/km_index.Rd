% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{km_index}
\alias{km_index}
\alias{km_curves}
\docType{data}
\title{Reconstructed Survival Curves of Oncology Trials (KMDATA)}
\description{
Individual times and events of two treatment groups for 304 survival curves of 153 phase 3 trials in breast, colorectal, lung and prostate cancer. The KMDATA project digitised the published Kaplan-Meier curves and reconstructed the records with the method of Guyot et al. They are not the original participant data: covariates are missing, and records of different curves of one trial cannot be linked.
}
\usage{
km_index

km_curves
}
\format{
\code{km_index} has one row per curve (304 rows):
\describe{
\item{\code{curve}}{Name of the curve: trial and figure of the publication}
\item{\code{trial}}{Trial}
\item{\code{figure}}{Figure}
\item{\code{cancer}}{Cancer}
\item{\code{metastatic}}{Metastatic or non-metastatic disease}
\item{\code{subgroup}}{Subgroup shown by the curve, missing if none}
\item{\code{outcome}}{Outcome}
\item{\code{units}}{Unit of time}
\item{\code{arms}}{Treatment groups}
\item{\code{n}}{Reconstructed participants}
\item{\code{events}}{Reconstructed events}
\item{\code{reported_n}}{Sample size reported by the publication}
\item{\code{reported_hr}}{Hazard ratio reported by the publication}
\item{\code{result}}{Result of the primary analysis of the trial}
\item{\code{design}}{Superiority or non-inferiority design}
\item{\code{intervention}}{Class of the intervention}
\item{\code{quality}}{Quality score of the reconstruction in percent of the maximum, as rated by the KMDATA authors}
\item{\code{journal}}{Journal}
\item{\code{year}}{Year of publication}
\item{\code{pmid}}{PubMed identifier}
\item{\code{registration}}{Trial registration}
\item{\code{title}}{Title of the publication}
}
\code{km_curves} has 262570 rows with the columns \code{curve}, \code{time}, \code{event} (1 = event, 0 = censored) and \code{arm}. Use \code{\link{get_km}} to extract a curve.
}
\source{Package kmdata 1.0.1, https://github.com/raredd/kmdata. Licence: MIT.}
\references{
Fell G, Redd RA, Vanderbeek AM, et al. KMDATA: a curated database of reconstructed individual patient-level data from 153 oncology clinical trials. Database. 2021;2021:baab037. \doi{10.1093/database/baab037}
}
\examples{
head(km_catalog(cancer = "Lung", outcome = "OS"))
}
\keyword{datasets}
