#' Simulated parallel-group trial
#'
#' A simulated three-arm trial of 360 participants used in the examples. The data are artificial.
#' @format A data frame with 360 rows and 24 columns:
#' \describe{
#' \item{id, site}{Participant and centre}
#' \item{arm}{Randomised group: Placebo, Low, High}
#' \item{sex, age, bmi, smoker, stage}{Baseline characteristics; `bmi` and `smoker` have missing values}
#' \item{crp}{C-reactive protein, right-skewed, with missing values}
#' \item{marker, disease}{A diagnostic marker and the reference standard (Absent, Present)}
#' \item{sbp0, sbp1, change}{Systolic blood pressure at baseline and week 12, and their difference}
#' \item{response}{Treatment response (No, Yes)}
#' \item{pain0, pain1}{Pain before and after treatment (No, Yes)}
#' \item{visits, fu}{Number of emergency visits and years of follow-up}
#' \item{cost}{Cost, positive and skewed}
#' \item{time, status, outcome}{Months to relapse, death or censoring; 0/1 event indicator; event type (Censored, Relapse, Death)}
#' }
#' @source Simulated by `data-raw/make_data.R`.
"trial"
#' Simulated repeated measurements
#'
#' Four scheduled visits of 120 simulated participants in long format; some later visits are missing.
#' @format A data frame with columns `id`, `arm` (Control, Active), `sex`, `age`, `week` (0, 4, 8, 12), `visit` (W0 to W12), the continuous outcome
#'   `score`, the binary outcome `symptom` (No, Yes) and the count `attacks`.
#' @source Simulated by `data-raw/make_data.R`.
"trial_long"
#' Simulated recurrent events
#'
#' Relapses of 150 simulated participants in counting-process format, one row per interval.
#' @format A data frame with columns `id`, `arm`, `age`, `start`, `stop` (months), `event` (0/1) and `enum` (number of the interval).
#' @source Simulated by `data-raw/make_data.R`.
"relapse"

.tsv <- function(f) read.delim(system.file("extdata", f, package = "omnibio", mustWork = TRUE), encoding = "UTF-8", colClasses = "character", quote = "", na.strings = character(), check.names = FALSE)
#' Teaching data sets of the BioStatLab course
#'
#' `data_catalog()` lists 35 public clinical data sets that are distributed with other R packages, `load_trial()` loads one of them and
#' `variable_dictionary()` describes its variables. The data are not redistributed with omnibio, so the source package has to be installed;
#' 'survival' and 'MASS' (23 of the data sets) come with R. The descriptions are in Korean.
#' @param name Name of a data set, see column `Dataset` of `data_catalog()`.
#' @param population For the PBC trial: the randomised patients or all patients.
#' @param full Return all columns of the catalogue?
#' @return A data frame.
#' @examples
#' head(data_catalog(), 3)
#' if (requireNamespace("survival", quietly = TRUE)) {
#'   d <- load_trial("PBC")
#'   tab_describe(d, c("age", "bili"))
#' }
#' head(variable_dictionary("PBC"), 3)
#' @export
data_catalog <- function(full = FALSE) { z <- .tsv("catalog.tsv"); z$Installed <- vapply(z$Package, function(p) nzchar(system.file(package = p)), NA); if (full) z else z[c("Dataset", "Package", "Title", "Unit", "Learning", "Installed")] }
#' @rdname data_catalog
#' @export
load_trial <- function(name, population = c("randomized", "all")) {
  population <- match.arg(population); z <- .tsv("catalog.tsv"); i <- match(tolower(name), tolower(z$Dataset)); if (length(i) != 1 || is.na(i)) .stop("Unknown data set. See data_catalog().")
  pkg <- z$Package[i]; obj <- z$Object[i]; if (!nzchar(system.file(package = pkg))) .stop("The data set is part of package '", pkg, "'. Install it with install.packages(\"", pkg, "\").")
  d <- tryCatch(getExportedValue(pkg, obj), error = function(e) NULL)
  if (!is.data.frame(d)) { e <- new.env(); for (t in unique(c(obj, z$Topic[i], if (pkg == "survival") c("cancer", "pbc", "udca", "cgd")))) { suppressWarnings(try(utils::data(list = t, package = pkg, envir = e), silent = TRUE)); if (exists(obj, e, inherits = FALSE)) { d <- get(obj, e); break } } }
  if (!is.data.frame(d)) .stop("Could not load ", pkg, "::", obj, "."); d <- as.data.frame(d); if (z$Dataset[i] == "PBC" && population == "randomized") d <- d[!is.na(d$trt), , drop = FALSE]; rownames(d) <- NULL; d
}
#' @rdname data_catalog
#' @export
variable_dictionary <- function(name) { z <- .tsv("dictionary.tsv"); k <- z[tolower(z$Dataset) == tolower(name), , drop = FALSE]; if (!nrow(k)) .stop("Unknown data set. See data_catalog()."); k <- k[c("Variable", "Description", "Type", "Codes", "Role")]; rownames(k) <- NULL; k }

#' Reshape repeated measurements from wide to long format
#'
#' @param data A data frame with one row per participant.
#' @param measures Names of the columns with the repeated measurements, in order.
#' @param id Name of the participant identifier; the row number is used if omitted.
#' @param times Numeric times of the measurements.
#' @param value,visit,time Names of the new columns.
#' @return A data frame with one row per participant and visit; the other columns are repeated.
#' @examples
#' d <- to_long(trial, c("sbp0", "sbp1"), id = "id", times = c(0, 12), value = "sbp")
#' head(d[c("id", "arm", "visit", "time", "sbp")])
#' @export
to_long <- function(data, measures, id = NULL, times = NULL, value = "value", visit = "visit", time = "time") {
  data <- .df(data); .has(data, c(measures, id)); if (length(measures) < 2) .stop("At least two measurement columns are needed."); if (is.null(id)) { id <- "id"; data$id <- seq_len(nrow(data)) }
  if (anyDuplicated(data[[id]])) .stop("'", id, "' is not unique; the data are not in wide format."); times <- times %||% (seq_along(measures) - 1); if (length(times) != length(measures)) .stop("'times' needs one value per measurement.")
  keep <- data[setdiff(names(data), measures)]; o <- do.call(rbind, lapply(seq_along(measures), function(j) { z <- keep; z[[visit]] <- factor(measures[j], levels = measures); z[[time]] <- times[j]; z[[value]] <- data[[measures[j]]]; z })); o <- o[order(match(o[[id]], data[[id]]), o[[time]]), ]; rownames(o) <- NULL; o
}
