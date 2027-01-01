% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{arthritis_koch}
\alias{arthritis_koch}
\docType{data}
\title{Rheumatoid Arthritis, Koch and Edwards}
\description{
류마티스관절염 이중눈가림 시험 84명의 호전 정도(없음, 약간, 뚜렷).
}
\usage{arthritis_koch}
\format{
A data frame with 84 rows and 5 columns:
\describe{
\item{\code{ID}}{patient ID.}
\item{\code{Treatment}}{factor indicating treatment (Placebo, Treated).}
\item{\code{Sex}}{factor indicating sex (Female, Male).}
\item{\code{Age}}{age of patient.}
\item{\code{Improved}}{ordered factor indicating treatment outcome (None, Some, Marked).}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 84
\item One row per: 환자
\item Treatment group: \code{Treatment} (Placebo = 43; Treated = 41)
\item Identifier: \code{ID}
\item Outcome: \code{Improved}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{Arthritis} of package vcd 1.4-14. Licence: GPL-2.
}
\references{
G. Koch & S. Edwards (1988), Clinical efficiency trials with categorical data. In K. E. Peace (ed.), Biopharmaceutical Statistics for Drug Development, 403-451. Marcel Dekker, New York. M. Friendly (2000), Visualizing Categorical Data. SAS Institute, Cary, NC. Source: Michael Friendly (2000), Visualizing Categorical Data: http://euclid.psych.yorku.ca/ftp/sas/vcd/catdata/arthrit.sas
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_chisq(Improved ~ Treatment, arthritis_koch)
}
\keyword{datasets}
