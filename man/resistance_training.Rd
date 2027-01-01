% Data set: written by data-raw/import_datasets.R, do not edit by hand
\name{resistance_training}
\alias{resistance_training}
\docType{data}
\title{Progressive Resistance Training and Muscle Fibres}
\description{
저항운동 강도를 비교한 무작위시험에서 얻은 근섬유별 측정. 한 사람에게서 많은 섬유를 측정한 다수준 자료.
}
\usage{resistance_training}
\format{
A data frame with 2471 rows and 9 columns:
\describe{
\item{\code{id}}{A factor with 63 levels: 5, 10, 15, 20, 25, ..., 520 (subject id)}
\item{\code{prt.f}}{A factor with 2 levels: High, Low, i.e., training (intervention) intensity}
\item{\code{age.f}}{A factor with 2 levels: Young, Old (stratifying variable)}
\item{\code{sex.f}}{A factor with 2 levels: Female, Male (stratifying variable)}
\item{\code{bmi}}{A numeric vector with values of BMI at baseline ranging from 18.36 to 32.29}
\item{\code{iso.fo}}{A numeric vector with values of isometric force ranging from 0.16 to 2.565}
\item{\code{spec.fo}}{A numeric vector with values of specific force ranging from 80.5 to 290}
\item{\code{occ.f}}{A factor with 2 levels: Pre, Pos, i.e., pre- and post-intervention}
\item{\code{fiber.f}}{A factor with 2 levels: Type 1, Type 2, i.e., Type 1 and Type 2 muscle fiber}
}
}
\details{
\itemize{
\item Data: Individual participant data
\item Participants: 63
\item One row per: 근섬유
\item Treatment group: \code{prt.f} (High = 31; Low = 32)
\item Identifier: \code{id}
\item Outcome: \code{spec.fo; iso.fo}
}
The example shows how to start. It is not a re-analysis of the trial.
}
\source{
Object \code{prt} of package nlmeU 0.71.7. Licence: GPL-2.
}
\references{
Claflin, D.R., Larkin, L.M., Cederna, P.S., Horowitz, J.F., Alexander, N.B., Cole, N.M., Galecki, A.T., Chen, S., Nyquist, L.V., Carlson, B.M., Faulkner, J.A., & Ashton-Miller, J.A. (2011). Effects of high- and low-velocity resistance training on the contractile properties of skeletal muscle fibers from young and older humans. Journal of Applied Physiology, 111, 1021-1030.
}
\seealso{\code{\link{data_info}}, \code{\link{data_catalog}}}
\examples{
fit_lmm(spec.fo ~ prt.f + (1 | id), resistance_training)
}
\keyword{datasets}
