% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{wound_zinc}
\alias{wound_zinc}
\docType{data}
\title{Topical Zinc Sulfate on Epidermal Wounds}
\description{
건강한 자원자 30명의 상처에 아연 겔, 위약 겔, 대조 처치를 하고 통증을 비교. 한 사람 안에서 처치를 비교한 자료.
}
\usage{wound_zinc}
\format{
A data frame with 90 rows and 5 columns:
\describe{
\item{\code{id}}{patient identifier.}
\item{\code{group}}{treatment group to which the patient has been randomized.}
\item{\code{treat.num}}{Treatment number.}
\item{\code{vas}}{VAS-score relative to the wound.}
\item{\code{treatment}}{Treatment used on the wound. A: active treatment (zink shower gel), B: placebo treatment (shower gel without zink), C: control treatment (demineralized water).}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 30
\item One row per: 상처
\item Treatment group: \code{treatment} (A = 30; B = 30; C = 30)
\item Identifier: \code{id}
\item Outcome: \code{vas}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{vasscoresL} of package LMMstar 1.1.0. Licence: GPL-3.
}
\references{
Not given in the source documentation.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(vas ~ treatment + (1 | id), wound_zinc)
}
\keyword{datasets}
