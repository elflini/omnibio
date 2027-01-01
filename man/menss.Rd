% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{menss}
\alias{menss}
\docType{data}
\title{MenSS Pilot Trial: Costs and QALYs}
\description{
젊은 남성의 성매개감염 예방을 위한 예비 시험 159명. 비용과 QALY에 결측이 많아 경제성평가의 결측 처리 예제로 쓰임.
}
\usage{menss}
\format{
A data frame with 159 rows and 13 columns:
\describe{
\item{\code{id}}{id number.}
\item{\code{u.0}}{baseline utilities.}
\item{\code{e}}{Quality Adjusted Life Years (QALYs).}
\item{\code{c}}{Total costs in pounds.}
\item{\code{age}}{Age in years.}
\item{\code{ethnicity}}{binary: white (1) and other (0).}
\item{\code{employment}}{binary: working (1) and other (0).}
\item{\code{sex_inst.0}}{baseline number of instances of unprotected sex.}
\item{\code{sex_inst}}{number of instances of unprotected sex at 12 months follow-up.}
\item{\code{sti.0}}{binary : baseline sti diagnosis (1) and no baseline sti diagnosis (0).}
\item{\code{sti}}{binary : sti diagnosis (1) and no sti diagnosis (0) at 12 months follow-up.}
\item{\code{site}}{site number.}
\item{\code{trt}}{Treatment arm indicator for the control (t = 1) and the active intervention (t = 2).}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 159
\item One row per: 참여자
\item Treatment group: \code{trt} (1 = 75; 2 = 84)
\item Identifier: \code{id}
\item Outcome: \code{e; c}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{MenSS} of package missingHE 1.6.3. Licence: GPL (>= 2).
}
\references{
Bailey et al. (2016) Health Technology Assessment 20(91). doi:10.3310/hta20910
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
test_t(e ~ trt, menss)
}
\keyword{datasets}
