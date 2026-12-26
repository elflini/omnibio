# ---- exact p-value of an r x c table ----------------------------------------------------------------------------------------------
# Columns are filled one at a time; partial tables that share the same remaining row totals are merged, together with equal partial
# probabilities, so that the full reference set is covered without listing every table.
.fisher_p <- function(m, limit = 4e5, B = 1e5) {
  m <- m[rowSums(m) > 0, colSums(m) > 0, drop = FALSE]; if (nrow(m) < 2 || ncol(m) < 2) return(1); if (nrow(m) > ncol(m)) m <- t(m)
  r <- rowSums(m); cc <- sort(colSums(m), decreasing = TRUE); N <- sum(m); K <- sum(lfactorial(r)) + sum(lfactorial(cc)) - lfactorial(N); obs <- K - sum(lfactorial(m)); tol <- 1e-7; lf <- lfactorial(0:max(N, 1))
  fill <- function(R, total) { if (length(R) == 1) return(if (R >= total) matrix(total, 1) else matrix(0, 0, 1)); rest <- sum(R[-1]); a <- max(0, total - rest):min(R[1], total); do.call(rbind, lapply(a, function(i) { z <- fill(R[-1], total - i); cbind(rep(i, nrow(z)), z, deparse.level = 0) })) }
  nodes <- list(list(R = sort(r), v = 0, w = 1)); size <- 0
  ok <- tryCatch({ for (j in seq_along(cc)[-length(cc)]) { new <- new.env(hash = TRUE)
      for (nd in nodes) { Z <- fill(nd$R, cc[j]); size <- size + nrow(Z) * length(nd$v); if (size > limit * 10 || nrow(Z) > limit) stop("large"); Q <- matrix(nd$R, nrow(Z), length(nd$R), byrow = TRUE) - Z; lp <- -rowSums(matrix(lf[Z + 1], nrow(Z))); Q <- t(apply(Q, 1, sort)); if (length(nd$R) == 1) Q <- t(Q)
        key <- do.call(paste, as.data.frame(Q)); for (k in unique(key)) { i <- which(key == k); v <- as.vector(outer(nd$v, lp[i], "+")); w <- rep(nd$w, length(i)); o <- new[[k]]; new[[k]] <- if (is.null(o)) list(R = Q[i[1], ], v = v, w = w) else list(R = o$R, v = c(o$v, v), w = c(o$w, w)) } }
      nodes <- lapply(as.list(new), function(o) { u <- round(o$v, 9); s <- unique(u); list(R = o$R, v = s, w = as.vector(rowsum(o$w, match(u, s)))) }) }
    TRUE }, error = function(e) FALSE)
  if (ok) { p <- 0; for (nd in nodes) { l <- K + nd$v - sum(lf[nd$R + 1]); p <- p + sum((nd$w * exp(l))[l <= obs + tol]) }; return(min(p, 1)) }
  s <- .with_seed(1, vapply(r2dtable(B, r, colSums(m)), function(z) sum(lf[z + 1]), 0)); structure((1 + sum(-s <= -sum(lfactorial(m)) + tol)) / (B + 1), simulated = B)
}
# 2 x 2: conditional maximum likelihood odds ratio with exact limits (noncentral hypergeometric distribution).
.fisher_or <- function(m, level = 0.95) {
  n1 <- sum(m[1, ]); n2 <- sum(m[2, ]); k <- sum(m[, 1]); x <- m[1, 1]; lo <- max(0, k - n2); hi <- min(k, n1); if (lo == hi) return(c(est = NA_real_, lower = 0, upper = Inf)); s <- lo:hi; lc <- dhyper(s, n1, n2, k, log = TRUE)
  d <- function(l) { z <- lc + l * s; z <- exp(z - max(z)); z / sum(z) }; up <- function(l) sum(d(l)[s >= x]); dn <- function(l) sum(d(l)[s <= x]); a <- (1 - level) / 2; so <- function(f, t) exp(uniroot(function(l) f(l) - t, c(-1, 1), extendInt = "yes", tol = 1e-10)$root)
  c(est = if (x == lo) 0 else if (x == hi) Inf else so(function(l) sum(s * d(l)), x), lower = if (x == lo) 0 else so(up, a), upper = if (x == hi) Inf else so(dn, a))
}
#' Tests of independence
#'
#' `test_chisq()` gives Pearson's chi-squared test (without and, for 2 x 2 tables, with continuity correction), the likelihood ratio test,
#' expected counts, residuals, Cramer's V, and Fisher's exact test. `test_fisher()` gives the exact test alone, with the conditional odds
#' ratio for 2 x 2 tables.
#' @param formula `column ~ row`, for example `response ~ arm`, or a matrix of counts.
#' @param data A data frame.
#' @param fisher Add Fisher's exact test to `test_chisq()`? `NULL` adds it for 2 x 2 tables or if an expected count is below 5.
#' @param conf.level Confidence level.
#' @return A result; `plot()` draws the bar chart of the table.
#' @details In a formula the variables can be expressions such as `(age > 60)`. Exact p-values of tables larger than 2 x 2 are computed by a recursion over the columns. If the reference set is too large,
#'   100,000 random tables are drawn instead and the method column says so.
#' @examples
#' test_chisq(response ~ arm, trial)
#' test_fisher(matrix(c(8, 2, 1, 9), 2, dimnames = list(Drug = c("A", "B"), Cure = c("Yes", "No"))))
#' @export
test_chisq <- function(formula, data, fisher = NULL) {
  t <- .two_way(formula, data); m <- t$m; if (any(rowSums(m) == 0) || any(colSums(m) == 0)) .stop("A row or column has no observations."); N <- sum(m); E <- outer(rowSums(m), colSums(m)) / N; df <- (nrow(m) - 1) * (ncol(m) - 1); X <- sum((m - E)^2 / E); G <- 2 * sum(ifelse(m > 0, m * log(m / E), 0)); two <- all(dim(m) == 2)
  T <- data.frame(Test = c("Pearson chi-squared", "Likelihood ratio"), Statistic = c(X, G), df = df); if (two) T <- rbind(T, data.frame(Test = "Pearson, continuity corrected", Statistic = sum((abs(m - E) - min(0.5, abs(m - E)))^2 / E), df = 1)); T$p_value <- pchisq(T$Statistic, T$df, lower.tail = FALSE)
  hy <- .hyp("indep", T$Test[1], T$p_value[1], X, "chi", df); if (is.null(fisher)) fisher <- two || any(E < 5); if (fisher) { p <- .fisher_p(m); T <- rbind(T, data.frame(Test = if (is.null(attr(p, "simulated"))) "Fisher exact" else "Fisher (Monte Carlo)", Statistic = NA, df = NA, p_value = as.numeric(p))); hy <- rbind(hy, .hyp("indep", "Fisher exact", p)) }
  mk <- function(z) { d <- data.frame(rownames(m), z, check.names = FALSE); names(d) <- c(t$row, colnames(m)); d }; low <- sum(E < 5); R <- (m - E) / sqrt(E); S <- R / sqrt(outer(1 - rowSums(m) / N, 1 - colSums(m) / N))
  .res("ob_chisq", paste("Test of independence:", t$col, "by", t$row), list(Contingency = .cross(t), Test = T, `Effect size` = data.frame(N = N, Cramers_V = sqrt(X / (N * min(dim(m) - 1))), Contingency_C = sqrt(X / (X + N)), Smallest_expected = min(E), Cells_below_5 = low), Expected = mk(E), `Pearson residuals` = mk(R), `Adjusted residuals` = mk(S)),
    c(if (low) paste0(low, " of ", length(E), " expected counts are below 5; the chi-squared approximation may be poor."), if (isTRUE(t$dropped > 0)) paste(t$dropped, "rows with missing values were left out.")), hy, c("Contingency", "Test", "Effect size"), m = m, row = t$row, col = t$col, main = "Test")
}
#' @rdname test_chisq
#' @export
test_fisher <- function(formula, data, conf.level = 0.95) {
  .need_level(conf.level); t <- .two_way(formula, data); p <- .fisher_p(t$m); two <- all(dim(t$m) == 2); o <- if (two) .fisher_or(t$m, conf.level)
  .res("ob_chisq", paste("Fisher exact test:", t$col, "by", t$row), list(Contingency = .cross(t), Test = data.frame(Test = "Fisher exact", p_value = as.numeric(p), Method = if (is.null(attr(p, "simulated"))) "exact" else paste(attr(p, "simulated"), "random tables")), `Odds ratio` = if (two) data.frame(Estimate = o[[1]], Lower = o[[2]], Upper = o[[3]])),
    if (two) "Odds ratio: conditional maximum likelihood estimate with exact limits.", .hyp("indep", "Fisher exact", p), m = t$m, row = t$row, col = t$col, main = "Test")
}
#' McNemar test for paired proportions
#'
#' @param formula `~ before + after`, two variables with the same two values.
#' @param data A data frame with one row per pair.
#' @param event The value counted as positive; by default the second level.
#' @param conf.level Confidence level.
#' @return A result with the paired table, the asymptotic and exact tests and the difference of the proportions.
#' @examples
#' test_mcnemar(~ pain0 + pain1, trial, event = "Yes")
#' @export
test_mcnemar <- function(formula, data, event = NULL, conf.level = 0.95) {
  .need_level(conf.level); .check_formula(formula, FALSE); z <- .expand(formula, data, TRUE); formula <- z$formula; data <- z$data; v <- if (length(formula) == 2) all.vars(formula) else c(all.vars(formula[[3]]), all.vars(formula[[2]])); if (length(v) != 2) .stop("Give two paired variables, e.g. ~ before + after."); .has(data, v); ok <- complete.cases(data[v]); if (!any(ok)) .stop("There are no complete pairs.")
  u <- unique(c(if (is.factor(data[[v[1]]])) levels(droplevels(data[[v[1]]])), sort(unique(as.character(unlist(lapply(data[v], as.character))))))); u <- u[!is.na(u)]; if (length(u) != 2) .stop("Both variables must share the same two values."); event <- as.character(event %||% u[2]); if (!event %in% u) .stop("'event' must be one of: ", paste(u, collapse = ", "))
  a <- as.character(data[[v[1]]][ok]) == event; b <- as.character(data[[v[2]]][ok]) == event; oth <- setdiff(u, event); lv <- c(event, oth); m <- matrix(c(sum(a & b), sum(!a & b), sum(a & !b), sum(!a & !b)), 2, dimnames = list(lv, lv)); n10 <- m[1, 2]; n01 <- m[2, 1]; n <- sum(m); k <- n10 + n01
  T <- if (k) data.frame(Test = c("McNemar", "McNemar, continuity corrected", "Exact (binomial)"), Statistic = c((n10 - n01)^2 / k, max(abs(n10 - n01) - 1, 0)^2 / k, NA), df = c(1, 1, NA)) else data.frame(Test = "No discordant pairs", Statistic = NA_real_, df = NA_real_)
  T$p_value <- if (k) c(pchisq(T$Statistic[1:2], 1, lower.tail = FALSE), min(1, 2 * pbinom(min(n10, n01), k, 0.5))) else NA_real_; d <- (n10 - n01) / n; se <- sqrt(k - (n10 - n01)^2 / n) / n; q <- qnorm((1 + conf.level) / 2); xc <- .exact_ci(n10, max(k, 1), conf.level); o <- xc / (1 - xc)
  .res("ob_mcnemar", paste("McNemar test:", v[1], "and", v[2]), list(Pairs = .cross(list(m = m, row = v[1], col = v[2]), "total"), Test = T, Estimate = data.frame(Measure = c(paste0("P(", v[1], ")"), paste0("P(", v[2], ")"), "Difference (first - second)", "Odds ratio (paired)"), Estimate = c(mean(a), mean(b), d, n10 / n01), Lower = c(NA, NA, d - q * se, o[1]), Upper = c(NA, NA, d + q * se, o[2]))),
    c(paste0("Event: ", event, ". Discordant pairs: ", n10, " and ", n01, ". Odds ratio limits are exact."), if (any(!ok)) paste(sum(!ok), "incomplete pairs were left out.")), if (k) .hyp("mcnemar", T$Test, T$p_value, T$Statistic, c("chi", "chi", NA), T$df), m = m, row = v[1], col = v[2], main = "Test")
}
#' Risk difference, risk ratio and odds ratio
#'
#' @param formula `outcome ~ exposure` with a two-valued outcome.
#' @param data A data frame, or omitted if `formula` is a 2 x 2 matrix with the exposed group in the first row and events in the first column.
#' @param event The value of the outcome counted as the event; by default the second level.
#' @param ref Reference group; by default the first level. Every other level is compared with it.
#' @param conf.level Confidence level.
#' @return A result with the tables `Risks` and `Effects`; [plot_forest()] draws the effects.
#' @details `event` and `ref` apply to formulas only. Wald intervals, on the log scale for ratios. If a table has a zero cell, 0.5 is added to its cells for the ratios only.
#' @examples
#' r <- fit_risk(response ~ arm, trial, event = "Yes", ref = "Placebo")
#' r
#' plot_forest(r, measure = "RR")
#' @export
fit_risk <- function(formula, data, event = NULL, ref = NULL, conf.level = 0.95) {
  .need_level(conf.level); q <- qnorm((1 + conf.level) / 2)
  if (is.matrix(formula) || is.table(formula)) { t <- .two_way(formula); if (any(dim(t$m) != 2)) .stop("The matrix must be 2 x 2."); if (!is.null(event) || !is.null(ref)) .stop("'event' and 'ref' do not apply to a matrix: put the exposed group in the first row and the events in the first column."); lv <- rownames(t$m); x <- t$m[2:1, 1]; n <- rowSums(t$m)[2:1]; ev <- colnames(t$m)[1]; lv <- rev(lv); gn <- t$row; yn <- t$col; dr <- 0 }
  else { .check_formula(formula); z <- .expand(formula, data, TRUE); formula <- z$formula; data <- z$data; gn <- all.vars(formula[[3]]); yn <- all.vars(formula[[2]]); if (length(gn) != 1 || length(yn) != 1) .stop("Give outcome ~ exposure."); .has(data, c(gn, yn)); y <- .binary(data[[yn]], event, yn); g <- data[[gn]]; ok <- !is.na(y) & !is.na(g); dr <- sum(!ok); ev <- attr(y, "event"); y <- y[ok]; g <- .fac(g[ok]); if (!is.null(ref)) { if (!as.character(ref) %in% levels(g)) .stop("'ref' must be one of: ", paste(levels(g), collapse = ", ")); g <- factor(g, levels = union(as.character(ref), levels(g))) }; if (nlevels(g) < 2) .stop("The exposure needs at least two groups."); lv <- levels(g); n <- tabulate(g, length(lv)); x <- as.vector(rowsum(y, g)) }
  ci <- .exact_ci(x, n, conf.level); z0 <- FALSE
  E <- .rb(lapply(seq_along(lv)[-1], function(i) { a <- x[i]; b <- n[i] - a; c0 <- x[1]; d <- n[1] - c0; p1 <- a / n[i]; p0 <- c0 / n[1]; k <- if (any(c(a, b, c0, d) == 0)) 0.5 else 0; if (k) z0 <<- TRUE; A <- a + k; B <- b + k; C <- c0 + k; D <- d + k; rd <- p1 - p0; s <- sqrt(p1 * (1 - p1) / n[i] + p0 * (1 - p0) / n[1]); lr <- log(A / (A + B) / (C / (C + D))); sr <- sqrt(1 / A - 1 / (A + B) + 1 / C - 1 / (C + D)); lo <- log(A * D / (B * C)); so <- sqrt(1 / A + 1 / B + 1 / C + 1 / D)
    data.frame(Contrast = paste(lv[i], "vs", lv[1]), Measure = c("RD", "RR", "OR"), Estimate = c(rd, exp(lr), exp(lo)), Lower = c(rd - q * s, exp(lr - q * sr), exp(lo - q * so)), Upper = c(rd + q * s, exp(lr + q * sr), exp(lo + q * so)), z = c(rd / s, lr / sr, lo / so), p_value = 2 * pnorm(-abs(c(rd / s, lr / sr, lo / so)))) }))
  .res("ob_risk", paste("Risks and effect measures:", yn, "by", gn), list(Risks = data.frame(Group = lv, Events = x, N = n, Risk = x / n, Lower = ci[, 1], Upper = ci[, 2]), Effects = E), c(paste0("Event: ", ev, ". RD, risk difference; RR, risk ratio; OR, odds ratio. Limits of the risks are exact, those of the effects are Wald limits."), if (z0) "0.5 was added to the cells of tables with a zero count for RR and OR.", if (dr) paste(dr, "rows with missing values were left out.")), .hyp("risk", paste(E$Contrast, E$Measure), E$p_value, E$z, "z"), conf.level = conf.level, main = "Effects", gname = gn, yname = yn)
}

# ---- diagnostic accuracy ------------------------------------------------------------------------------------------------------------
.roc <- function(s, y) { o <- order(s, decreasing = TRUE); s <- s[o]; y <- y[o]; e <- which(!duplicated(s, fromLast = TRUE)); data.frame(Cutoff = c(Inf, s[e]), FPR = c(0, cumsum(1 - y)[e] / sum(1 - y)), TPR = c(0, cumsum(y)[e] / sum(y))) }
.auc <- function(s, y, level = 0.95) { a <- s[y == 1]; b <- s[y == 0]; n1 <- length(a); n0 <- length(b); r <- rank(c(a, b)); v10 <- (r[seq_len(n1)] - rank(a)) / n0; v01 <- 1 - (r[-seq_len(n1)] - rank(b)) / n1; A <- mean(v10); se <- if (n1 > 1 && n0 > 1) sqrt(var(v10) / n1 + var(v01) / n0) else NA; q <- qnorm((1 + level) / 2); c(auc = A, se = se, lower = max(0, A - q * se), upper = min(1, A + q * se)) }
.confusion <- function(y, pred, level = 0.95) {
  tp <- sum(pred & y == 1); fp <- sum(pred & y == 0); fn <- sum(!pred & y == 1); tn <- sum(!pred & y == 0); N <- tp + fp + fn + tn; d <- function(a, b) if (b > 0) a / b else NA_real_; se <- d(tp, tp + fn); sp <- d(tn, tn + fp); q <- qnorm((1 + level) / 2)
  k <- c(tp, tn, tp, tn, tp + tn); n <- c(tp + fn, tn + fp, tp + fp, tn + fn, N); ci <- .exact_ci(k, n, level); ci[n == 0, ] <- NA; lp <- se / (1 - sp); ln <- (1 - se) / sp; sl <- function(a, b, c, d) if (min(a, c) > 0) sqrt(1 / a - 1 / b + 1 / c - 1 / d) else NA; s1 <- sl(tp, tp + fn, fp, tn + fp); s2 <- sl(fn, tp + fn, tn, tn + fp); pe <- ((tp + fn) * (tp + fp) + (tn + fp) * (tn + fn)) / N^2; ac <- (tp + tn) / N
  M <- data.frame(Metric = c("Sensitivity", "Specificity", "PPV", "NPV", "Accuracy", "LR+", "LR-", "Diagnostic OR", "Youden J", "Balanced accuracy", "F1 score", "MCC", "Cohen kappa", "Prevalence"), Estimate = c(ifelse(n > 0, k / n, NA), lp, ln, d(tp * tn, fp * fn), se + sp - 1, (se + sp) / 2, d(2 * tp, 2 * tp + fp + fn), d(tp * tn - fp * fn, sqrt(prod(c(tp + fp, tp + fn, tn + fp, tn + fn)))), (ac - pe) / (1 - pe), (tp + fn) / N), Lower = c(ci[, 1], exp(log(lp) - q * s1), exp(log(ln) - q * s2), rep(NA, 7)), Upper = c(ci[, 2], exp(log(lp) + q * s1), exp(log(ln) + q * s2), rep(NA, 7)))
  list(metrics = M, table = data.frame(Predicted = c("Positive", "Negative", "Total"), Reference_positive = c(tp, fn, tp + fn), Reference_negative = c(fp, tn, fp + tn), Total = c(tp + fp, fn + tn, N)), cells = c(tp = tp, fp = fp, fn = fn, tn = tn))
}
#' Diagnostic accuracy and ROC curve
#'
#' @param formula `reference ~ marker` with a two-valued reference standard and a numeric marker.
#' @param data A data frame.
#' @param event The value of the reference standard that means diseased; by default the second level.
#' @param cutoff Cut-off; by default the one with the largest Youden index.
#' @param direction `">="` if high values indicate disease, `"<="` if low values do.
#' @param conf.level Confidence level.
#' @return A result with the tables `Confusion matrix`, `Metrics`, `AUC` and `ROC`. [plot_roc()] draws the curve.
#' @details Intervals of proportions are exact, those of likelihood ratios use the log scale, and that of the AUC uses the DeLong
#'   variance. A cut-off chosen from the same data gives optimistic accuracy.
#' @references DeLong ER, DeLong DM, Clarke-Pearson DL (1988). *Biometrics* 44, 837-845.
#' @examples
#' r <- fit_diagnostic(disease ~ marker, trial, event = "Present")
#' r
#' plot_roc(r)
#' @export
fit_diagnostic <- function(formula, data, event = NULL, cutoff = NULL, direction = c(">=", "<="), conf.level = 0.95) {
  direction <- match.arg(direction); .need_level(conf.level); .check_formula(formula); z <- .expand(formula, data, TRUE); formula[[2]] <- z$formula[[2]]; data <- z$data; yn <- all.vars(formula[[2]]); .has(data, all.vars(formula)); y <- .binary(data[[yn]], event, yn); ev <- attr(y, "event"); x <- eval(formula[[3]], data, environment(formula)); if (!is.numeric(x)) .stop("The marker must be numeric."); ok <- !is.na(y) & is.finite(x); y <- as.numeric(y)[ok]; x <- x[ok]; if (length(unique(y)) < 2) .stop("Both diseased and non-diseased participants are needed.")
  sg <- if (direction == ">=") 1 else -1; R <- .roc(sg * x, y); R$Cutoff <- sg * R$Cutoff; R$Youden <- R$TPR - R$FPR; best <- is.null(cutoff); if (best) cutoff <- R$Cutoff[which.max(R$Youden)]; C <- .confusion(y, sg * x >= sg * cutoff, conf.level); A <- .auc(sg * x, y, conf.level); mn <- .deparse1(formula[[3]])
  .res(c("ob_diagnostic", "ob_roc"), paste("Diagnostic accuracy:", mn, "for", yn), list(`Confusion matrix` = C$table, Metrics = C$metrics, AUC = data.frame(AUC = A[[1]], SE = A[[2]], Lower = A[[3]], Upper = A[[4]], p_value = 2 * pnorm(-abs((A[[1]] - 0.5) / A[[2]]))), ROC = R),
    c(paste0("Reference positive: ", ev, ". Test positive: ", mn, " ", direction, " ", format(cutoff), if (best) " (largest Youden index)", "."), if (any(!ok)) paste(sum(!ok), "rows with missing values were left out.")), .hyp("auc", "AUC", 2 * pnorm(-abs((A[[1]] - 0.5) / A[[2]])), (A[[1]] - 0.5) / A[[2]], "z"), c("Confusion matrix", "Metrics", "AUC"), roc = R, auc = A, cells = C$cells, cutoff = cutoff, marker = x, y = y, main = "Metrics", conf.level = conf.level)
}
