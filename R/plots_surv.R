#' Kaplan-Meier plot
#'
#' @param km Result of [fit_km()].
#' @param fun `"survival"`, `"risk"` (one minus survival), `"cumhaz"` or `"loglog"` (log minus log against log time, to judge proportional hazards).
#' @param conf.int Draw confidence bands?
#' @param risk.table Show the numbers at risk below the plot?
#' @param pvalue Show the p-value of the unstratified log-rank test? A character string is printed as given.
#' @param median Mark the median survival times?
#' @param censor Mark censored observations?
#' @param xlim Largest time shown.
#' @param by Distance of the axis ticks.
#' @param legend.labels Labels of the groups.
#' @param xlab,ylab,title,legend.title Labels.
#' @return An `ob_plot`.
#' @examples
#' km <- fit_km(Surv(time, status) ~ arm, trial)
#' plot_km(km, xlab = "Months", median = TRUE)
#' plot_km(km, fun = "loglog", xlab = "Months")
#' @export
plot_km <- function(km, fun = c("survival", "risk", "cumhaz", "loglog"), conf.int = TRUE, risk.table = TRUE, pvalue = TRUE, median = FALSE, censor = TRUE, xlim = NULL, by = NULL, legend.labels = NULL, xlab = "Time", ylab = NULL, title = NULL, legend.title = NULL) {
  .need_class(km, "ob_km", "fit_km()", "km"); fun <- match.arg(fun); K <- length(km$groups); cl <- ob_palette(K); lb <- legend.labels %||% km$groups; if (length(lb) != K) .stop("'legend.labels' needs ", K, " labels."); tr <- switch(fun, survival = identity, risk = function(s) 1 - s, cumhaz = function(s) -log(s), loglog = function(s) log(-log(s))); yl <- ylab %||% c(survival = "Survival probability", risk = "Cumulative risk", cumhaz = "Cumulative hazard", loglog = "log(-log(survival))")[[fun]]; mx <- xlim %||% max(km$t1); if (length(mx) > 1) mx <- max(mx); ll <- fun == "loglog"; if (ll) { risk.table <- conf.int <- median <- censor <- FALSE }
  pt <- if (is.character(pvalue)) pvalue else if (isTRUE(pvalue) && K > 1) paste("Log-rank", .ptext(.logrank(km$t0, km$t1, km$d, km$g)$p)); D <- lapply(km$km, function(k) { k <- k[k$time <= mx, ]; list(t = c(if (!ll) 0, k$time, if (!ll && nrow(k)) min(mx, max(k$time))), s = tr(c(if (!ll) 1, k$surv, if (!ll && nrow(k)) k$surv[nrow(k)])), lo = tr(c(if (!ll) 1, k$lower, if (!ll && nrow(k)) k$lower[nrow(k)])), hi = tr(c(if (!ll) 1, k$upper, if (!ll && nrow(k)) k$upper[nrow(k)])), ct = k$time[k$n.censor > 0], cs = tr(k$surv[k$n.censor > 0])) }); v <- unlist(lapply(D, `[[`, "s")); v <- v[is.finite(v)]; R <- switch(fun, survival = , risk = c(0, 1), cumhaz = c(0, max(v)), range(v)); xa <- if (ll) NULL else if (is.null(by)) pretty(c(0, mx), 6) else seq(0, mx, by); xr <- if (ll) range(unlist(lapply(D, `[[`, "t"))[unlist(lapply(D, `[[`, "t")) > 0]) else c(0, mx)
  .plot(function() { nl <- max(nchar(lb, "width")) * 0.075 * par("ps") / 11 / .csi(); .canvas(xr, R, xlab, yl, title, NULL, .leg(lb, cl), xat = xa, log = if (ll) "x" else "", bottom = if (risk.table) 5.2 + 1.12 * K else NULL, left = if (risk.table) max(4, nl + 1.3) else NULL, legend.title = legend.title, pad = c(0.015, if (fun == "survival") 0.02 else 0.03)); for (i in seq_len(K)) { d <- D[[i]]; if (conf.int) { a <- .stepxy(d$t, d$lo); b <- .stepxy(d$t, d$hi); .band(a$x, a$y, b$y, cl[i], 0.13) } }; for (i in seq_len(K)) { d <- D[[i]]; ok <- is.finite(d$s); lines(.stepxy(d$t[ok], d$s[ok]), col = cl[i], lwd = 2.2); if (censor && length(d$ct)) points(d$ct, d$cs, pch = 3, cex = 0.55, col = cl[i]) }
    if (median && fun == "survival") { m <- km$tables$Summary$Median; u <- !is.na(m) & m <= mx; if (any(u)) { segments(0, 0.5, max(m[u]), 0.5, lty = 2, col = .AXIS); segments(m[u], 0, m[u], 0.5, lty = 2, col = .AXIS) } }; if (!is.null(pt)) if (fun == "survival") text(grconvertX(0.02, "npc"), grconvertY(0.06, "npc"), pt, adj = c(0, 0.5), col = .INK) else text(grconvertX(0.02, "npc"), grconvertY(0.95, "npc"), pt, adj = c(0, 0.5), col = .INK)
    if (risk.table) { x <- xa[xa >= 0 & xa <= mx * 1.0001]; mtext("Number at risk", 1, 3.5, at = grconvertX(0, "npc"), adj = 0, cex = 0.92, font = 2, col = .INK); for (i in seq_len(K)) { n <- vapply(x, function(t) sum(km$g == km$groups[i] & km$t1 >= t & km$t0 < max(t, 1e-300)), 1); yy <- grconvertY(grconvertY(0, "npc", "inches") - (4.6 + 1.12 * i) * .csi(), "inches"); text(x, yy, n, cex = 0.92, col = .INK, xpd = NA); text(grconvertX(grconvertX(0, "npc", "inches") - 0.16, "inches"), yy, lb[i], adj = c(1, 0.5), cex = 0.92, col = .INK, xpd = NA) } } }, 6.5, 4.2 + if (risk.table) 0.45 + 0.19 * K else 0) }
#' Predicted survival curves
#'
#' @param fit A model from [fit_cox()], [fit_parametric()] or [fit_aft()].
#' @param newdata A data frame or named list of covariate values; by default the levels of the first factor.
#' @param type `"survival"`, `"cumhaz"` or `"hazard"` (parametric models).
#' @param conf.int Draw confidence bands?
#' @param xlim Largest time shown.
#' @param labels Labels of the curves.
#' @param xlab,ylab,title Labels.
#' @return An `ob_plot`.
#' @examples
#' cx <- fit_cox(Surv(time, status) ~ arm + age, trial)
#' plot_surv(cx, list(arm = c("Placebo", "High"), age = 60), xlab = "Months")
#' @export
plot_surv <- function(fit, newdata = NULL, type = c("survival", "cumhaz", "hazard"), conf.int = TRUE, xlim = NULL, labels = NULL, xlab = "Time", ylab = NULL, title = NULL) {
  type <- match.arg(type); if (!inherits(fit, c("ob_cox", "ob_parametric"))) .stop("'fit' must come from fit_cox(), fit_parametric() or fit_aft()."); if (is.null(newdata)) newdata <- if (length(fit$xlevels)) fit$xlevels[1] else list(); mx <- xlim %||% max(fit$t1); cox <- inherits(fit, "ob_cox"); tm <- if (!cox) seq(if (type == "hazard") mx / 200 else 0, mx, length.out = 200); P <- as.data.frame(predict_surv(fit, newdata, tm, type)); j <- match("Time", names(P)); k <- names(P)[seq_len(j - 1)]; k <- k[vapply(P[k], function(z) length(unique(z)) > 1, NA)]; key <- if (length(k)) do.call(paste, c(lapply(P[k], as.character), sep = ", ")) else rep("All", nrow(P)); lv <- unique(key); lb <- labels %||% lv; if (length(lb) != length(lv)) .stop("'labels' needs ", length(lv), " labels."); K <- length(lv); cl <- ob_palette(K); v <- names(P)[j + 1]; P <- P[P$Time <= mx & !is.na(P[[v]]), ]; key <- key[as.integer(rownames(P))]
  .plot(function() { .canvas(c(0, mx), if (type == "survival") c(0, 1) else c(0, max(P[[v]], if (conf.int) pmin(P$Upper, 3 * max(P[[v]])))), xlab, ylab %||% c(survival = "Survival probability", cumhaz = "Cumulative hazard", hazard = "Hazard")[[type]], title, NULL, .leg(lb, cl), legend.title = if (K > 1) paste(k, collapse = ", ")); for (i in seq_len(K)) { d <- P[key == lv[i], ]; s <- if (cox) .stepxy else function(x, y) list(x = x, y = y); if (conf.int) { a <- s(d$Time, d$Lower); b <- s(d$Time, d$Upper); .band(a$x, a$y, b$y, cl[i], 0.13) }; lines(s(d$Time, d[[v]]), col = cl[i], lwd = 2.2) } }) }
#' Cumulative incidence plot
#'
#' @param cif Result of [fit_cif()].
#' @param events Event types to show; all by default.
#' @param conf.int Draw confidence bands?
#' @param pvalue Show the p-value of Gray's test?
#' @param xlim Largest time shown.
#' @param xlab,ylab,title Labels.
#' @return An `ob_plot` with one panel per event type.
#' @examples
#' plot_cif(fit_cif(Surv(time, outcome) ~ arm, trial), xlab = "Months")
#' @export
plot_cif <- function(cif, events = NULL, conf.int = TRUE, pvalue = TRUE, xlim = NULL, xlab = "Time", ylab = "Cumulative incidence", title = NULL) {
  .need_class(cif, "ob_cif", "fit_cif()", "cif"); ev <- events %||% cif$states; if (!all(ev %in% cif$states)) .stop("Events: ", paste(cif$states, collapse = ", ")); mx <- xlim %||% max(cif$t1); K <- length(cif$groups); cl <- ob_palette(K); S <- cif$steps; S <- S[S$Time <= mx & S$Event %in% ev, ]; top <- min(1, max(if (conf.int) S$Upper else S$Incidence, na.rm = TRUE) * 1.05); pg <- if (pvalue && K > 1 && !any(is.finite(cif$t0))) as.data.frame(test_gray(cif$formula, cif$data)$tables$Test)
  L <- lapply(ev, function(e) .plot(function() { .canvas(c(0, mx), c(0, top), xlab, ylab, if (length(ev) > 1 || is.null(title)) e else title, if (!is.null(pg)) paste("Gray's test:", .ptext(pg$p_value[pg$Event == e])), .leg(cif$groups, cl), legend.title = NULL); for (p in 1:2) for (i in seq_len(K)) { d <- S[S$Group == cif$groups[i] & S$Event == e, ]; if (!nrow(d)) next; u <- max(cif$t1[cif$g == cif$groups[i]]); x <- c(0, d$Time, min(mx, u)); f <- function(v) .stepxy(x, c(0, v, v[length(v)])); if (p == 1 && conf.int) { a <- f(d$Lower); b <- f(d$Upper); .band(a$x, a$y, b$y, cl[i], 0.12) }; if (p == 2) lines(f(d$Incidence), col = cl[i], lwd = 2.2) } }, 4.6, 4.3)); if (length(L) == 1) L[[1]] else plot_grid(L, ncol = min(length(L), 3), width = min(12, 4.4 * min(length(L), 3)), height = 4.2 * ceiling(length(L) / 3)) }
#' Plots of time-varying effects
#'
#' `plot_ph()` draws the scaled Schoenfeld residuals of a Cox model with a smooth curve; a flat curve supports proportional hazards. `plot_tvhr()` draws the hazard ratio
#' over time for a model with a time-dependent effect (`tvc`).
#' @param fit A model from [fit_cox()].
#' @param terms Coefficients to show; up to nine by default.
#' @param conf.level Confidence level.
#' @param xlab Label of the time axis.
#' @param title Title; for `plot_ph()` one title per coefficient, by default its name.
#' @return An `ob_plot`.
#' @examples
#' plot_ph(fit_cox(Surv(time, status) ~ arm + age, trial))
#' plot_tvhr(fit_cox(Surv(time, status) ~ age + arm, trial, tvc = "age"))
#' @export
plot_ph <- function(fit, terms = NULL, xlab = "Time", title = NULL) { p <- test_ph(fit); nm <- colnames(p$scaled); terms <- terms %||% head(nm, 9); k0 <- match(.bt(terms), .bt(nm)); if (anyNA(k0)) .stop("Coefficients: ", paste(.bt(nm), collapse = ", ")); terms <- nm[k0]; tl <- if (is.null(title)) .bt(terms) else rep_len(title, length(terms)); col <- ob_palette(1); L <- lapply(seq_along(terms), function(i) .plot(function() { k <- terms[i]; y <- p$scaled[, k]; q <- quantile(y, c(.01, .99), names = FALSE); .canvas(range(p$time), range(q, fit$coefficients[[k]], 0), xlab, "Beta(t)", tl[i]); points(p$time, y, pch = 16, cex = 0.6, col = .fade(col, 0.4)); abline(h = fit$coefficients[[k]], col = .AXIS, lty = 2); lines(lowess(p$time, y), col = .PAL[2], lwd = 2.3) })); if (length(L) == 1) L[[1]] else plot_grid(L) }
#' @rdname plot_ph
#' @export
plot_tvhr <- function(fit, conf.level = 0.95, xlab = "Time", title = NULL) { if (!inherits(fit, "ob_cox") || !length(fit$tvc)) .stop("'fit' must be a Cox model with 'tvc'."); j <- which(fit$assign == match(fit$tvc, .bt(fit$labels))); k <- which(fit$assign == length(fit$labels)); t <- seq(0, max(fit$t1), length.out = 200); g <- fit$tt(t); q <- qnorm((1 + conf.level) / 2); P <- lapply(seq_along(j), function(i) { X <- cbind(1, g); b <- fit$coefficients[c(j[i], k[i])]; V <- fit$vcov[c(j[i], k[i]), c(j[i], k[i])]; e <- as.vector(X %*% b); s <- sqrt(rowSums((X %*% V) * X)); list(e = exp(e), lo = exp(e - q * s), hi = exp(e + q * s)) }); lb <- .bt(names(fit$coefficients)[j]); cl <- ob_palette(length(j)); i0 <- t >= quantile(fit$t1[fit$d == 1], 0.02) ; R <- range(unlist(lapply(P, function(z) c(z$lo[i0], z$hi[i0]))), 1); .plot(function() { .canvas(range(t), R, xlab, "Hazard ratio (log scale)", title, if (length(j) == 1) lb, .leg(lb, cl), log = "y"); abline(h = 1, col = .AXIS, lty = 2); for (i in seq_along(P)) { .band(t, pmax(P[[i]]$lo, R[1]), pmin(P[[i]]$hi, R[2]), cl[i]); lines(t, P[[i]]$e, col = cl[i], lwd = 2.3) } }) }
#' Parametric models against the Kaplan-Meier curve
#'
#' @param x Result of [compare_dists()], or a parametric model without covariates or with one factor.
#' @param type `"survival"` or `"hazard"`.
#' @param dists Distributions to show; all by default.
#' @param xlim Largest time shown; may exceed the follow-up to look at the extrapolation.
#' @param xlab,title Labels.
#' @return An `ob_plot`.
#' @examples
#' cd <- compare_dists(Surv(time, status) ~ 1, trial, c("weibull", "gompertz", "lognormal"))
#' plot_parametric(cd, xlim = 120, xlab = "Months")
#' plot_parametric(cd, "hazard")
#' @export
plot_parametric <- function(x, type = c("survival", "hazard"), dists = NULL, xlim = NULL, xlab = "Time", title = NULL) {
  type <- match.arg(type); if (inherits(x, "ob_dists")) { F <- x$fits; if (!is.null(dists)) { if (!all(dists %in% names(F))) .stop("Fitted: ", paste(names(F), collapse = ", ")); F <- F[dists] } } else { .need_class(x, "ob_parametric", "fit_parametric() or compare_dists()", "x"); F <- setNames(list(x), x$dist) }; f1 <- F[[1]]; xl <- f1$xlevels; if (ncol(f1$X) > 1 && (length(f1$labels) != 1 || !length(xl))) .stop("Only models without covariates or with one factor can be drawn; use plot_surv() for others."); g <- if (length(xl)) f1$data[[names(xl)]] else factor(rep("All", length(f1$t1))); if (length(F) > 1 && length(xl)) .stop("Draw one model at a time if there are groups."); mx <- xlim %||% max(f1$t1); t <- seq(mx / 300, mx, length.out = 300); k <- lapply(levels(g), function(l) .km(f1$t0[g == l], f1$t1[g == l], f1$d[g == l])); lv <- if (length(xl)) xl[[1]] else vapply(names(F), function(n) .pdist[[n]]$lab, ""); K <- length(lv); cl <- ob_palette(K); v <- if (type == "survival") "Survival" else "Hazard"
  C <- if (length(xl)) { p <- as.data.frame(predict_surv(f1, xl, t, type)); lapply(lv, function(l) p[p[[1]] == l, v]) } else lapply(F, function(m) predict_surv(m, times = t, type = type)[[v]]); R <- if (type == "survival") c(0, 1) else c(0, min(max(unlist(C)), 4 * quantile(unlist(C), 0.9, names = FALSE)))
  .plot(function() { .canvas(c(0, mx), R, xlab, if (type == "survival") "Survival probability" else "Hazard", title, if (type == "survival") "Steps: Kaplan-Meier" else NULL, .leg(lv, cl), pad = c(0.01, 0.02)); if (type == "survival") for (i in seq_along(k)) lines(.stepxy(c(0, k[[i]]$time), c(1, k[[i]]$surv)), col = if (length(xl)) .fade(cl[i], 0.6) else .INK2, lwd = 1.6); for (i in seq_len(K)) lines(c(if (type == "survival") 0, t), pmin(c(if (type == "survival") 1, C[[i]]), R[2]), col = cl[i], lwd = 2.1); if (mx > max(f1$t1) * 1.001) { segments(max(f1$t1), R[1], max(f1$t1), R[2], col = .AXIS, lty = 3); .ptx(max(f1$t1), R[2] * 0.96, "end of follow-up", pos = 4, cex = 0.85) } }) }
