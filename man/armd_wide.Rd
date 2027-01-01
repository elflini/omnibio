% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{armd_wide}
\alias{armd_wide}
\docType{data}
\title{Interferon-Alpha in Age-Related Macular Degeneration, Wide}
\description{
나이관련 황반변성에서 interferon-alpha와 위약의 시력을 52주까지 측정한 240명의 넓은 형식. 결측 패턴을 포함.
}
\usage{armd_wide}
\format{
A data frame with 240 rows and 10 columns:
\describe{
\item{\code{subject}}{A factor with 240 levels: 1, 2, 3, 4, 5, ..., 240}
\item{\code{lesion}}{An integer vector with values 1, 2, 3, 4}
\item{\code{line0}}{An integer vector with values ranging from 5 to 17}
\item{\code{visual0}}{An integer vector with values of visual acuity measured at baseline ranging from 20 to 85}
\item{\code{visual4}}{An integer vector with values of visual acuity measured at 4 weeks ranging from 12 to 84}
\item{\code{visual12}}{An integer vector with values of visual acuity measured at 12 weeks ranging from 3 to 85}
\item{\code{visual24}}{An integer vector with values of visual acuity measured at 24 weeks ranging from 5 to 85}
\item{\code{visual52}}{An integer vector with values of visual acuity measured at 52 weeks from 4 to 85}
\item{\code{treat.f}}{A factor with 2 levels: Placebo, Active}
\item{\code{miss.pat}}{A factor with 9 levels: ----, ---X, --X-, --XX, -XX-, ..., XXXX}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 240
\item One row per: 환자
\item Treatment group: \code{treat.f} (Placebo = 119; Active = 121)
\item Identifier: \code{subject}
\item Outcome: \code{cbind(visual4, visual12, visual24, visual52)}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{armd.wide} of package nlmeU 0.71.7. Licence: GPL-2.
}
\references{
Pharmacological Therapy for Macular Degeneration Study Group (1997). Interferon alpha-IIA is ineffective for patients with choroidal neovascularization secondary to age-related macular degeneration. Results of a prospective randomized placebo-controlled clinical trial. Archives of Ophthalmology, 115, 865-872.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
d <- to_long(armd_wide, c("visual4", "visual12", "visual24", "visual52"), id = "subject", times = c(4, 12, 24, 52))
fit_lmm(value ~ visual0 + treat.f * visit + (1 | subject), d)
}
\keyword{datasets}
