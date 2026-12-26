.num_summary <- function(x, conf = 0.95) {
  n0 <- length(x); x <- x[is.finite(x)]; n <- length(x); q <- if (n) quantile(x, c(0, .25, .5, .75, 1), names = FALSE) else rep(NA_real_, 5); s <- if (n > 1) sd(x) else NA_real_; m <- if (n) mean(x) else NA_real_; w <- if (n > 1) qt((1 + conf) / 2, n - 1) * s / sqrt(n) else NA_real_
  data.frame(N = n, Missing = n0 - n, Mean = m, SD = s, SE = s / sqrt(n), Lower = m - w, Upper = m + w, Median = q[3], Q1 = q[2], Q3 = q[4], IQR = q[4] - q[2], Min = q[1], Max = q[5])
}
.guess_num <- function(data) names(data)[vapply(data, function(z) is.numeric(z) && length(unique(na.omit(z))) > 2, NA)]
.group_summary <- function(x, g, conf = 0.95, name = "Group") { o <- .rb(lapply(levels(g), function(k) cbind(data.frame(Group = k), .num_summary(x[g == k], conf)))); names(o)[1] <- name; o }

#' Descriptive statistics of continuous variables
#'
#' @param data A data frame.
#' @param vars Names of the variables or a one-sided formula; by default all numeric variables with more than two values.
#' @param by Optional name of a grouping variable. Rows without a group are left out.
#' @param conf.level Confidence level of the interval for the mean (Student t).
#' @return An `ob_table` with N, mean, SD, SE, confidence limits, median, quartiles, minimum and maximum.
#' @examples
#' tab_describe(trial, c("age", "bmi", "crp"))
#' tab_describe(trial, "sbp1", by = "arm")
#' @export
tab_describe <- function(data, vars = NULL, by = NULL, conf.level = 0.95) {
  data <- .df(data); .need_level(conf.level); vars <- if (is.null(vars)) setdiff(.guess_num(data), by) else .vars(vars); .has(data, c(vars, by)); bad <- vars[!vapply(data[vars], is.numeric, NA)]; if (length(bad)) .stop("Not numeric: ", paste(bad, collapse = ", "), ". Use tab_freq() for categories."); if (!length(vars)) .stop("There are no numeric variables.")
  o <- .rb(lapply(vars, function(v) if (is.null(by)) cbind(Variable = v, .num_summary(data[[v]], conf.level)) else { g <- .fac(data[[by]]); k <- !is.na(g); cbind(Variable = v, .group_summary(data[[v]][k], g[k], conf.level, by)) }))
  ob_table(o, "Descriptive statistics", c(paste0("Lower and Upper: ", .pct(conf.level), " confidence limits of the mean."), if (!is.null(by) && anyNA(data[[by]])) paste0(sum(is.na(data[[by]])), " rows without a value of ", by, " were left out.")))
}
.cat_fac <- function(x, missing = FALSE) { f <- .fac(x); if (missing && anyNA(f)) { f <- addNA(f); levels(f)[is.na(levels(f))] <- "(Missing)" }; f }
#' Frequency table
#'
#' @param data A data frame.
#' @param vars Names of categorical variables or a one-sided formula.
#' @param missing Show missing values as a category and include them in the denominator?
#' @param conf.level Confidence level of the exact (Clopper-Pearson) intervals.
#' @return An `ob_table`.
#' @examples
#' tab_freq(trial, c("arm", "smoker"))
#' tab_freq(trial, "smoker", missing = TRUE)
#' @export
tab_freq <- function(data, vars, missing = FALSE, conf.level = 0.95) {
  data <- .df(data); vars <- .vars(vars); .has(data, vars)
  o <- .rb(lapply(vars, function(v) { f <- .cat_fac(data[[v]], missing); n <- tabulate(f, nlevels(f)); N <- sum(n); if (!N) .stop("'", v, "' has no observed values."); ci <- .exact_ci(n, N, conf.level); data.frame(Variable = v, Level = levels(f), N = n, Percent = 100 * n / N, Lower = 100 * ci[, 1], Upper = 100 * ci[, 2], Cumulative = 100 * cumsum(n) / N) }))
  ob_table(o, "Frequencies", paste0("Lower and Upper: exact ", .pct(conf.level), " confidence limits of the percentage."), digits = 1)
}
.exact_ci <- function(x, n, conf = 0.95) { a <- (1 - conf) / 2; cbind(ifelse(x == 0, 0, suppressWarnings(qbeta(a, x, n - x + 1))), ifelse(x == n, 1, suppressWarnings(qbeta(1 - a, x + 1, n - x)))) }
#' Cross table
#'
#' @param formula `column ~ row`, for example `response ~ arm`, or a matrix of counts.
#' @param data A data frame.
#' @param percent Percentages by `"row"`, `"column"`, `"total"`, or `"none"`.
#' @param digits Decimal places of the percentages.
#' @return An `ob_table` with formatted cells; the counts are in `attr(x, "counts")`.
#' @examples
#' tab_cross(response ~ arm, trial)
#' tab_cross(response ~ arm, trial, percent = "column")
#' @export
tab_cross <- function(formula, data, percent = c("row", "column", "total", "none"), digits = 1) {
  percent <- match.arg(percent); t <- .two_way(formula, data); structure(.cross(t, percent, digits), counts = t$m) }
.cross <- function(t, percent = "row", digits = 1) {
  m <- t$m; a <- rbind(cbind(m, Total = rowSums(m)), Total = c(colSums(m), sum(m))); d <- switch(percent, row = matrix(a[, ncol(a)], nrow(a), ncol(a)), column = matrix(a[nrow(a), ], nrow(a), ncol(a), byrow = TRUE), total = matrix(sum(m), nrow(a), ncol(a)), none = NULL)
  s <- if (is.null(d)) format(a, trim = TRUE) else matrix(paste0(a, " (", .num(100 * a / d, digits), "%)"), nrow(a)); o <- data.frame(rownames(a), matrix(s, nrow(a)), stringsAsFactors = FALSE); names(o) <- c(t$row, colnames(a))
  ob_table(o, paste0(t$row, " by ", t$col), if (percent != "none") paste0("N (", switch(percent, row = "row", column = "column", total = "total"), " %)."))
}
#' Baseline characteristics (Table 1)
#'
#' Summarises continuous and categorical variables overall and by group.
#' @param data A data frame.
#' @param vars Names of the variables or a one-sided formula. By default all columns except identifiers (integer or character columns
#'   with a different value in every row).
#' @param by Optional name of the grouping variable.
#' @param nonnormal Continuous variables to be shown as median and quartiles.
#' @param categorical Numeric variables to be treated as categories.
#' @param missing Show the number of missing values?
#' @param test Add p-values for the comparison of the groups in `by`? See Details for the choice of the test.
#' @param smd Add standardised mean differences between the groups in `by`? With more than two groups the largest pairwise value is shown.
#' @param labels Named vector of variable labels.
#' @param digits Decimal places.
#' @return An `ob_table`.
#' @details
#' With `test = TRUE` the column `Test` names the test behind each p-value:
#'
#' | Variable | Two groups | More than two groups |
#' |:---|:---|:---|
#' | Continuous | Welch t test | One-way ANOVA (equal variances) |
#' | Continuous, listed in `nonnormal` | Kruskal-Wallis | Kruskal-Wallis |
#' | Categorical, all expected counts at least 5 | Pearson chi-squared | Pearson chi-squared |
#' | Categorical, any expected count below 5 | Fisher's exact | Fisher's exact |
#'
#' * Normality is not tested automatically; list skewed variables in `nonnormal`.
#' * The chi-squared test has no continuity correction, unlike the default of `stats::chisq.test()` for 2 x 2 tables.
#' * For two groups the Kruskal-Wallis test equals the Wilcoxon rank-sum test with the normal approximation and no continuity correction.
#' * Missing values are left out variable by variable.
#' * The p-values are not adjusted for the number of variables, and with more than two groups they compare all groups at once; see
#'   [tab_posthoc()] and [test_kruskal()] for pairs.
#' * `test` and `smd` need `by`. Without it they are ignored with a message.
#'
#' In randomised trials p-values for baseline differences are discouraged; `smd` describes the imbalance without a test.
#' @examples
#' tab_one(trial, c("age", "sex", "bmi", "crp", "stage"), by = "arm", nonnormal = "crp", smd = TRUE)
#' tab_one(trial, c("age", "crp", "stage"), by = "arm", nonnormal = "crp", test = TRUE)
#' @export
tab_one <- function(data, vars = NULL, by = NULL, nonnormal = NULL, categorical = NULL, missing = TRUE, test = FALSE, smd = FALSE, labels = NULL, digits = 1) {
  data <- .df(data); if (is.null(by) && (test || smd)) { message("'test' and 'smd' compare groups. Name the grouping variable in 'by' to use them."); test <- smd <- FALSE }; vars <- if (is.null(vars)) setdiff(names(data)[!vapply(data, function(x) !(is.numeric(x) || is.factor(x) || is.character(x) || is.logical(x)) || all(is.na(x)) || (!is.double(x) && nrow(data) > 1 && !anyDuplicated(x)), TRUE)], by) else setdiff(.vars(vars), by); .has(data, c(vars, by, nonnormal, categorical)); drop <- 0
  if (!is.null(by)) { k <- !is.na(data[[by]]); drop <- sum(!k); data <- data[k, , drop = FALSE]; g <- .fac(data[[by]]); if (nlevels(g) < 2) .stop("'by' needs at least two groups."); if (nlevels(g) > 20) .stop("'by' has more than 20 groups.") }
  G <- c(list(rep(TRUE, nrow(data))), if (!is.null(by)) lapply(levels(g), function(l) g == l)); hd <- paste0(c("Overall", if (!is.null(by)) levels(g)), " (N = ", vapply(G, sum, 1), ")"); rows <- list(); fmt <- function(z) .num(z, digits)
  add <- function(v, s, cells, p = NA, d = NA, t = "") rows[[length(rows) + 1]] <<- c(v, s, cells, if (test && !is.null(by)) c(.pval(p), if (is.na(p)) "" else t), if (smd && !is.null(by)) .num(d, 3))
  for (v in vars) { x <- data[[v]]; lb <- .lab(v, labels); cont <- is.numeric(x) && !v %in% categorical; ok <- !is.na(x); p <- d <- NA; t <- ""
    if (cont) { ok <- is.finite(x); md <- v %in% nonnormal; cells <- vapply(G, function(i) { z <- x[i & ok]; if (!length(z)) return(""); q <- quantile(z, c(.25, .5, .75), names = FALSE); if (md) paste0(fmt(q[2]), " [", fmt(q[1]), ", ", fmt(q[3]), "]") else paste0(fmt(mean(z)), " (", fmt(sd(z)), ")") }, "")
      if (!is.null(by) && test && all(table(g[ok]) > 1)) { if (md) { p <- .kw(x[ok], g[ok])$p; t <- "Kruskal-Wallis" } else { p <- .welch_f(x[ok], g[ok], var.equal = nlevels(g) > 2)$p; t <- if (nlevels(g) > 2) "ANOVA" else "Welch t" } }
      if (!is.null(by) && smd) { s <- split(x[ok], g[ok]); d <- max(combn(length(s), 2, function(i) abs(mean(s[[i[1]]]) - mean(s[[i[2]]])) / sqrt((var(s[[i[1]]]) + var(s[[i[2]]])) / 2))) }
      add(lb, if (md) "Median [Q1, Q3]" else "Mean (SD)", cells, p, d, t)
    } else { f <- .fac(x); M <- vapply(G, function(i) tabulate(f[i], nlevels(f)), numeric(nlevels(f))); M <- matrix(M, nlevels(f))
      if (!is.null(by) && nlevels(f) > 1) { m <- M[, -1, drop = FALSE]; if (test) { E <- outer(rowSums(m), colSums(m)) / sum(m); if (any(E < 5)) { p <- .fisher_p(m); t <- "Fisher" } else { p <- pchisq(sum((m - E)^2 / E), (nrow(m) - 1) * (ncol(m) - 1), lower.tail = FALSE); t <- "Chi-squared" } }; if (smd) d <- max(combn(ncol(m), 2, function(i) .smd_cat(m[, i[1]], m[, i[2]]))) }
      add(lb, "N (%)", rep("", length(G)), p, d, t); for (j in seq_len(nlevels(f))) add("", levels(f)[j], paste0(M[j, ], " (", .num(100 * M[j, ] / colSums(M), 1), "%)")) }
    if (missing && any(!ok)) add("", "Missing", vapply(G, function(i) as.character(sum(!ok & i)), "")) }
  o <- as.data.frame(do.call(rbind, rows), stringsAsFactors = FALSE); names(o) <- c("Variable", "Statistic", hd, if (test && !is.null(by)) c("p", "Test"), if (smd && !is.null(by)) "SMD")
  ob_table(o, "Baseline characteristics", c("Percentages use the non-missing values as denominator.", if (drop) paste(drop, "rows without a group were left out."), if (smd && !is.null(by) && nlevels(g) > 2) "SMD: largest pairwise standardised mean difference."))
}
.smd_cat <- function(a, b) { p <- a / sum(a); q <- b / sum(b); if (length(p) < 2) return(NA); p1 <- p[-1]; q1 <- q[-1]; S <- (diag(p1, length(p1)) - tcrossprod(p1) + diag(q1, length(q1)) - tcrossprod(q1)) / 2; e <- eigen(S, symmetric = TRUE); k <- e$values > 1e-10; if (!any(k)) return(NA); z <- crossprod(e$vectors[, k, drop = FALSE], p1 - q1); sqrt(sum(z^2 / e$values[k])) }
#' Summary of two variables
#'
#' Two continuous variables are summarised by correlations, a continuous and a categorical variable by group statistics, and two
#' categorical variables by a cross table. `tab_cov()` gives the covariance and correlation matrix of several continuous variables.
#' @param data A data frame.
#' @param x,y Names of the variables.
#' @param conf.level Confidence level.
#' @param vars Names of continuous variables.
#' @param method `"covariance"`, `"pearson"` or `"spearman"`.
#' @return An `ob_table`.
#' @examples
#' tab_bivariate(trial, "age", "sbp0")
#' tab_bivariate(trial, "arm", "change")
#' tab_cov(trial, c("age", "bmi", "sbp0"))
#' @export
tab_bivariate <- function(data, x, y, conf.level = 0.95) {
  data <- .df(data); .has(data, c(x, y)); a <- data[[x]]; b <- data[[y]]; ca <- .is_cat(a); cb <- .is_cat(b)
  if (ca && cb) return(tab_cross(reformulate(.bt(x), as.name(y)), data))
  if (!ca && !cb) { ok <- is.finite(a) & is.finite(b); a <- a[ok]; b <- b[ok]; v <- length(a) > 2 && sd(a) > 0 && sd(b) > 0; return(ob_table(data.frame(Statistic = c("Complete pairs", "Covariance", "Pearson r", "Spearman rho"), Value = c(length(a), cov(a, b), if (v) c(cor(a, b), cor(rank(a), rank(b))) else c(NA, NA))), paste(x, "and", y))) }
  if (ca) tab_describe(data, y, by = x, conf.level = conf.level) else tab_describe(data, x, by = y, conf.level = conf.level)
}
#' @rdname tab_bivariate
#' @export
tab_cov <- function(data, vars, method = c("covariance", "pearson", "spearman")) {
  method <- match.arg(method); data <- .df(data); vars <- .vars(vars); .has(data, vars); z <- as.matrix(data[vars]); if (!is.numeric(z)) .stop("All variables must be numeric."); z <- z[rowSums(!is.finite(z)) == 0, , drop = FALSE]; if (method == "spearman") z <- apply(z, 2, rank)
  ob_table(data.frame(Variable = vars, if (method == "covariance") cov(z) else cor(z), check.names = FALSE), c(covariance = "Covariance matrix", pearson = "Pearson correlations", spearman = "Spearman correlations")[[method]], paste(nrow(z), "complete observations."))
}
