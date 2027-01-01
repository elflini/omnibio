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
.catalog <- function() { z <- .tsv("catalog.tsv"); for (j in c("N", "Arms", "Rows", "Columns", "Missing")) z[[j]] <- suppressWarnings(as.numeric(z[[j]])); z$Example <- gsub("\\n", "\n", z$Example, fixed = TRUE); k <- .tsv("kinds.tsv"); z$KindCode <- z$Kind; z$Kind <- k$Korean[match(z$KindCode, k$Code)]; z }
.find_data <- function(name) {
  if (!is.character(name) || length(name) != 1 || is.na(name)) .stop("'name' must be the name of one data set.")
  z <- .tsv("catalog.tsv")$Dataset; i <- match(name, z); if (is.na(i)) i <- match(tolower(name), tolower(z)); if (!is.na(i)) return(i)
  r <- .tsv("removed.tsv"); k <- match(tolower(name), tolower(r$Dataset))
  if (!is.na(k)) .stop("Data set '", r$Dataset[k], "' is not part of omnibio: ", r$English[k], ".", if (nzchar(r$Instead[k])) paste0(" See ?", r$Instead[k], "."))
  s <- z[grepl(tolower(name), tolower(z), fixed = TRUE) | utils::adist(tolower(name), tolower(z))[1, ] <= 2]; .stop("Unknown data set '", name, "'.", if (length(s)) paste0(" Did you mean: ", paste(utils::head(s, 6), collapse = ", "), "?") else " See data_catalog().")
}
.pick_data <- function(z, col, value, code = NULL) {
  if (is.null(value)) return(rep(TRUE, nrow(z))); k <- rep(FALSE, nrow(z))
  for (v in as.character(value)) { h <- grepl(tolower(v), tolower(z[[col]]), fixed = TRUE); if (!is.null(code)) { e <- tolower(z[[code]]) == tolower(v); if (any(e)) h <- e }; if (!any(h)) .stop("No data set has ", tolower(col), " '", v, "'. Available: ", paste(sort(unique(trimws(unlist(strsplit(z[[col]], ","))))), collapse = ", "), "."); k <- k | h }
  k
}
#' Clinical data sets of the package
#'
#' omnibio contains 141 clinical data sets, most of them from randomised trials, and the reconstructed survival curves of 153 oncology trials
#' ([km_catalog()]). No other package is needed. Every data set can be used by its name, for example `ACTG175`, and has a help page.
#' `data_catalog()` searches the list, `data_info()` describes one data set with its variables, source, licence and a first analysis,
#' `variable_dictionary()` returns the variables as a table, `load_trial()` returns the data, and `data_sources()` lists the packages from which
#' the data were taken. The descriptions are in Korean.
#'
#' The data sets are collected as an aggregate and each keeps the licence of its source, see `data_sources()` and the folder `licenses` of the
#' installed package. In publications, cite the trial (column `Reference`).
#'
#' Data sets with the same participants and values as another one, and data sets with unclear terms of redistribution or a risk to privacy, are
#' not included. Asking for one of them gives the reason.
#' @param search Words to search for in names, titles, descriptions, references and variables. All words must occur.
#' @param area,design Clinical area and trial design in Korean, as shown in the catalogue. A part of the word is enough.
#' @param method Type of outcome or analysis in Korean, as shown in column `Methods`.
#' @param kind Kind of data: the label shown in the catalogue or its code, `"IPD"` (individual data), `"SUB"` (part of a trial), `"MOD"` (altered
#'   real data), `"TAB"` (expanded from a table), `"REC"` (reconstructed from curves), `"AGG"` (aggregate), `"REL"` (related data),
#'   `"HIST"` (historical) or `"SIM"` (simulated).
#' @param full Return all columns of the catalogue?
#' @param name Name of a data set, see column `Dataset` of `data_catalog()`. Upper and lower case are not distinguished.
#' @param population For the PBC trial: the 312 randomised patients or all 418 patients. The object `PBC` has all patients.
#' @return `data_catalog()`, `variable_dictionary()`, `load_trial()` and `data_sources()` return a data frame. `data_info()` returns a list with
#'   `catalog` (one row) and `variables`, which is printed as a description.
#' @examples
#' data_catalog("melanoma")
#' data_catalog(method = "\uc7ac\ubc1c\uc0ac\uac74")      # recurrent events
#' data_info("leap_peanut")
#' d <- load_trial("PBC")
#' tab_describe(d, c("age", "bili"))
#' head(variable_dictionary("PBC"), 3)
#' head(data_sources()[c("Package", "Version", "License")], 3)
#' @export
data_catalog <- function(search = NULL, area = NULL, method = NULL, kind = NULL, design = NULL, full = FALSE) {
  if (is.logical(search) && length(search) == 1) { full <- isTRUE(search); search <- NULL }
  z <- .catalog(); k <- .pick_data(z, "Area", area) & .pick_data(z, "Methods", method) & .pick_data(z, "Kind", kind, "KindCode") & .pick_data(z, "Design", design)
  if (!is.null(search)) { if (!is.character(search) || anyNA(search)) .stop("'search' must be text."); v <- .tsv("variables.tsv"); w <- vapply(split(paste(v$Variable, v$Description), factor(v$Dataset, levels = z$Dataset)), paste, "", collapse = " ")
    a <- tolower(paste(z$Dataset, z$Title, z$Area, z$Kind, z$Design, z$Methods, z$Description, z$Reference, z$SourcePackage, z$SourceObject, w)); for (p in tolower(unlist(strsplit(search, "[[:space:]]+")))) if (nzchar(p)) k <- k & grepl(p, a, fixed = TRUE) }
  z <- z[k, , drop = FALSE]; rownames(z) <- NULL; if (!nrow(z)) message("No data set matches."); if (full) z else z[c("Dataset", "Title", "Area", "Kind", "Design", "Methods", "N", "Arms", "Rows")]
}
#' @rdname data_catalog
#' @export
load_trial <- function(name, population = c("randomized", "all")) {
  population <- match.arg(population); n <- .tsv("catalog.tsv")$Dataset[.find_data(name)]; d <- getExportedValue("omnibio", n)
  if (n == "PBC" && population == "randomized") { d <- d[!is.na(d$trt), , drop = FALSE]; rownames(d) <- NULL }; d
}
#' @rdname data_catalog
#' @export
variable_dictionary <- function(name) { n <- .tsv("catalog.tsv")$Dataset[.find_data(name)]; z <- .tsv("variables.tsv"); z <- z[z$Dataset == n, c("Variable", "Description", "Type", "Values", "Missing", "Role")]; z$Missing <- as.numeric(z$Missing); rownames(z) <- NULL; z }
#' @rdname data_catalog
#' @export
data_info <- function(name) { z <- .catalog()[.find_data(name), ]; rownames(z) <- NULL; structure(list(catalog = z, variables = variable_dictionary(z$Dataset)), class = "ob_data_info") }
#' @export
print.ob_data_info <- function(x, ...) {
  z <- x$catalog; w <- getOption("width"); f <- function(l, v) if (!is.na(v) && nzchar(v)) cat(strwrap(v, w, initial = formatC(l, width = -11), prefix = strrep(" ", 11)), sep = "\n"); K <- .tsv("kinds.tsv")
  cat(z$Dataset, "\n", z$Title, "\n\n", sep = ""); cat(strwrap(z$Description, w), sep = "\n"); cat("\n")
  f("Data", paste0(K$English[match(z$KindCode, K$Code)], " (", z$Kind, ")")); f("Design", paste0(z$Design, "; ", z$Methods)); f("Size", paste0(z$Rows, " rows, ", z$Columns, " columns", if (!is.na(z$N)) paste0("; ", z$N, " participants"), "; one row per ", z$Unit)); f("ID", z$ID)
  f("Group", if (nzchar(z$Group)) paste0(z$Group, if (nzchar(z$ArmN)) paste0(" (", z$ArmN, ")")) else ""); f("Outcome", z$Outcome); f("Reference", z$Reference); f("Source", paste0(z$SourcePackage, "::", z$SourceObject, ", licence ", z$License))
  v <- x$variables; cat("\nVariables\n"); m <- min(22L, max(nchar(v$Variable)) + 2L); p <- strrep(" ", m)
  for (i in seq_len(nrow(v))) { q <- c(v$Type[i], v$Values[i], if (v$Missing[i] > 0) paste(v$Missing[i], "missing")); l <- strwrap(paste0(v$Description[i], " [", paste(q[nzchar(q)], collapse = "; "), "]"), max(40, w - m)); k <- v$Variable[i]; if (nchar(k) > m - 1) { cat(k, "\n", sep = ""); k <- "" }; cat(paste0(c(formatC(k, width = -m), rep(p, length(l) - 1)), l), sep = "\n") }
  cat("\nFirst analysis\n"); cat(paste0("  ", strsplit(z$Example, "\n", fixed = TRUE)[[1]]), sep = "\n"); invisible(x)
}
#' @rdname data_catalog
#' @export
data_sources <- function() .tsv("sources.tsv")
#' Reconstructed survival curves of oncology trials
#'
#' `km_catalog()` lists 304 published Kaplan-Meier curves of 153 phase 3 trials in breast, colorectal, lung and prostate cancer, and `get_km()`
#' returns the times and events of one or more curves. The records were reconstructed from the figures by the KMDATA project with the method of
#' Guyot et al. They contain no covariates, and the records of different curves cannot be linked. See [km_index] for the columns.
#' @param cancer,outcome,result Values to keep, for example `"Lung"`, `"OS"` and `"Positive"`.
#' @param min_quality Lowest quality score of the reconstruction, 0 to 100.
#' @param full Return all columns?
#' @param curve One or more names from column `curve` of `km_catalog()`.
#' @return A data frame. `get_km()` gives `time`, `event` (1 = event, 0 = censored) and `arm`, and also `curve` if several curves are requested.
#' @references Fell G, et al. KMDATA: a curated database of reconstructed individual patient-level data from 153 oncology clinical trials.
#'   Database 2021; baab037. \doi{10.1093/database/baab037}
#' @examples
#' k <- km_catalog(cancer = "Lung", outcome = "OS", min_quality = 90)
#' head(k, 3)
#' d <- get_km(k$curve[1])
#' fit_cox(Surv(time, event) ~ arm, d)
#' @export
km_catalog <- function(cancer = NULL, outcome = NULL, result = NULL, min_quality = 0, full = FALSE) {
  z <- getExportedValue("omnibio", "km_index"); k <- rep(TRUE, nrow(z)); a <- list(cancer = cancer, outcome = outcome, result = result)
  for (n in names(a)) if (!is.null(a[[n]])) { h <- match(tolower(a[[n]]), tolower(z[[n]])); if (anyNA(h)) .stop("No curve has ", n, " '", a[[n]][is.na(h)][1], "'. Available: ", paste(sort(unique(z[[n]])), collapse = ", "), "."); k <- k & tolower(z[[n]]) %in% tolower(a[[n]]) }
  if (!is.numeric(min_quality) || length(min_quality) != 1 || is.na(min_quality)) .stop("'min_quality' must be one number from 0 to 100."); if (min_quality > 0) k <- k & !is.na(z$quality) & z$quality >= min_quality
  z <- z[k, , drop = FALSE]; rownames(z) <- NULL; if (full) z else z[c("curve", "trial", "cancer", "outcome", "units", "arms", "n", "events", "reported_hr", "quality", "year")]
}
#' @rdname km_catalog
#' @export
get_km <- function(curve) {
  z <- getExportedValue("omnibio", "km_index"); if (!is.character(curve) || !length(curve) || anyNA(curve)) .stop("'curve' must contain names of curves, see km_catalog()."); i <- match(tolower(curve), tolower(z$curve)); if (anyNA(i)) .stop("Unknown curve: ", paste(curve[is.na(i)], collapse = ", "), ". See km_catalog().")
  d <- getExportedValue("omnibio", "km_curves"); d <- droplevels(d[d$curve %in% z$curve[i], , drop = FALSE]); rownames(d) <- NULL
  if (length(i) == 1) { d$curve <- NULL; d$arm <- factor(d$arm, levels = intersect(trimws(strsplit(z$arms[i], ",")[[1]]), levels(d$arm))) }; d
}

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
