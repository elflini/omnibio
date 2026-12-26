#' Survival outcome
#'
#' Describes a right-censored outcome in a model formula. The object has the same structure as `survival::Surv()`, so both can be used in
#' either package.
#' @param time Follow-up time, or start of the interval if three arguments are given.
#' @param time2 Status, or end of the interval if three arguments are given.
#' @param event Status for interval data. The status is 0/1, `TRUE`/`FALSE`, 1/2 (2 = event) or, for competing risks, a factor whose first
#'   level means censored.
#' @return An object of class `Surv`.
#' @examples
#' head(with(trial, Surv(time, status)))
#' fit_km(Surv(time, status) ~ arm, trial)
#' @export
Surv <- function(time, time2, event) {
  if (missing(time2)) .stop("The status is missing: Surv(time, status)."); int <- !missing(event); st <- if (int) event else time2; if (!is.numeric(time) || (int && !is.numeric(time2))) .stop("Times must be numeric."); if (length(st) != length(time)) .stop("Time and status have different lengths."); sts <- NULL
  if (is.factor(st)) { lv <- levels(st); if (length(lv) < 2) .stop("The status needs at least two levels."); if (length(lv) > 2) sts <- lv[-1]; st <- as.integer(st) - 1L } else if (is.logical(st)) st <- as.integer(st) else if (is.character(st)) .stop("A character status is ambiguous. Use a factor whose first level means censored.") else { u <- unique(na.omit(st)); if (length(u) && max(u) == 2 && all(u %in% 1:2)) st <- st - 1; if (!all(u %in% 0:2) || (any(u == 0) && any(u == 2))) .stop("The status must be coded 0/1 (or 1/2). For competing events use a factor whose first level means censored.") }
  m <- if (int) cbind(start = as.numeric(time), stop = as.numeric(time2), status = as.numeric(st)) else cbind(time = as.numeric(time), status = as.numeric(st)); if (int && any(time >= time2, na.rm = TRUE)) .stop("Each interval must satisfy start < stop."); structure(m, type = if (is.null(sts)) if (int) "counting" else "right" else if (int) "mcounting" else "mright", states = sts, class = "Surv") }

.surv_y <- function(y) { if (!inherits(y, "Surv")) .stop("The left-hand side must be Surv(time, status)."); ty <- attr(y, "type"); st <- attr(y, "states"); m <- unclass(y); m <- matrix(as.vector(m), nrow = dim(y)[1]); if (ty %in% c("right", "mright")) list(t0 = rep(-Inf, nrow(m)), t1 = m[, 1], d = m[, 2], states = st, type = ty) else if (ty %in% c("counting", "mcounting")) list(t0 = m[, 1], t1 = m[, 2], d = m[, 3], states = st, type = ty) else .stop("Only right-censored and start-stop data are supported.") }
# Times that differ only by floating-point error are made identical so that ties are recognised.
.tfix <- function(y) { v <- c(y$t0[is.finite(y$t0)], y$t1); u <- sort(unique(v)); if (length(u) < 2) return(y); near <- c(FALSE, diff(u) <= 1e-9 * max(abs(u))); if (!any(near)) return(y); r <- u[cummax(ifelse(near, 0, seq_along(u)))]; f <- function(z) { i <- match(z, u); z[!is.na(i)] <- r[i[!is.na(i)]]; z }; y$t0 <- f(y$t0); y$t1 <- f(y$t1); y }
# Evaluate the outcome, then hand the right-hand side to the common design code.
.surv_design <- function(formula, data, strata = NULL, cluster = NULL, contrast = "contr.treatment", keep = NULL) {
  .check_formula(formula); z <- .expand(formula, data, only = "strata"); formula <- z$formula; data <- z$data; if ("." %in% all.vars(formula[[3]])) .stop("Write out the covariates instead of '.'."); s <- .special(formula, "strata"); k <- .special(s$formula, "cluster"); formula <- k$formula; strata <- union(.vars(strata), s$vars); cluster <- union(.vars(cluster), k$vars); .has(data, c(all.vars(formula[[2]])[!vapply(all.vars(formula[[2]]), exists, NA, envir = environment(formula), mode = "numeric") | all.vars(formula[[2]]) %in% names(data)], strata, cluster, keep))
  y <- .tfix(.surv_y(eval(formula[[2]], data, .fenv(formula)))); data$.y1 <- y$t1; data$.y0 <- ifelse(is.finite(y$t0), y$t0, 0); data$.d <- y$d; f <- formula; f[[2]] <- as.name(".y1"); environment(f) <- environment(formula); d <- .design(f, data, contrast, extra = c(".y0", ".d", strata, cluster, keep)); i <- d$rows
  d$t0 <- y$t0[i]; d$t1 <- y$t1[i]; d$d <- y$d[i]; if (any(d$t1 < 0) || any(d$t0 < 0 & is.finite(d$t0))) .stop("Times must not be negative."); d$states <- y$states; d$ytype <- y$type; d$strata <- if (length(strata)) interaction(d$data[strata], drop = TRUE, sep = ", "); d$cluster <- if (length(cluster)) interaction(d$data[cluster], drop = TRUE); d$snames <- strata; d$cname <- cluster; d$formula <- formula; d$n_input <- nrow(data); d$yname <- .deparse1(formula[[2]]); d }

# ---- Kaplan-Meier ------------------------------------------------------------------------------------------------------------------------
.km <- function(t0, t1, d, conf = 0.95, type = "log") {
  tm <- sort(unique(t1)); k <- factor(match(t1, tm), seq_along(tm)); ev <- as.vector(rowsum(d, k)); n <- as.vector(table(k)); ent <- sort(t0); so <- sort(t1); r <- findInterval(tm, ent, left.open = TRUE) - findInterval(tm, so, left.open = TRUE); s <- cumprod(1 - ev / r); v <- cumsum(ev / (r * (r - ev))); v[s == 0] <- NaN; se <- sqrt(v); q <- qnorm((1 + conf) / 2)
  ci <- switch(type, log = cbind(s * exp(-q * se), pmin(1, s * exp(q * se))), `log-log` = { l <- log(-log(s)); w <- se / log(s); cbind(exp(-exp(l - q * w)), exp(-exp(l + q * w))) }, plain = cbind(pmax(0, s - q * s * se), pmin(1, s + q * s * se))); if (type == "log-log") { ci <- t(apply(ci, 1, function(z) if (anyNA(z)) z else sort(z))); one <- s == 1; ci[one, ] <- 1 }
  data.frame(time = tm, n.risk = r, n.event = ev, n.censor = n - ev, surv = s, se = s * se, lower = ci[, 1], upper = ci[, 2], cumhaz = cumsum(ev / r)) }
.km_q <- function(tm, s, p) { ok <- !is.na(s); tm <- tm[ok]; s <- s[ok]; tol <- 1e-9; i <- which(s < p - tol)[1]; j <- which(abs(s - p) <= tol)[1]; if (!is.na(j)) return(if (is.na(i)) tm[j] else (tm[j] + tm[i]) / 2); if (is.na(i)) NA_real_ else tm[i] }
.km_at <- function(k, t, col = "surv", start = 1) c(start, k[[col]])[findInterval(t, k$time) + 1]
#' Kaplan-Meier estimation
#'
#' @param formula `Surv(time, status) ~ group` or `~ 1`. Several variables define groups by their combinations;
#'   expressions such as `(age > 60)` are allowed.
#' @param data A data frame.
#' @param conf.level Confidence level.
#' @param conf.type Transformation of the pointwise interval: `"log"` (the default of the 'survival' package), `"log-log"` or `"plain"`.
#' @return A result with the tables `Summary` and `Steps`. Continue with [plot_km()], [tab_survprob()], [tab_survtime()], [tab_rmst()] and
#'   [test_logrank()].
#' @details Standard errors use Greenwood's formula. The follow-up time is described by the reverse Kaplan-Meier method, in which censoring is
#'   the event. Note that omnisurv uses the log-log transformation by default.
#' @examples
#' km <- fit_km(Surv(time, status) ~ arm, trial)
#' km
#' plot_km(km, xlab = "Months")
#' tab_survprob(km, c(12, 24, 36))
#' tab_survtime(km, c(0.25, 0.5))
#' tab_rmst(km, tau = 36)
#' @export
fit_km <- function(formula, data, conf.level = 0.95, conf.type = c("log", "log-log", "plain")) {
  conf.type <- match.arg(conf.type); .need_level(conf.level); z <- .surv_groups(formula, data); if (!is.null(z$states)) .stop("The status has several event types. Use fit_cif()."); if (!is.null(z$strata)) .stop("strata() is for test_logrank() and fit_cox(). To draw one curve per stratum, add the variable itself to the formula."); if (!any(z$d == 1)) .stop("There are no events."); K <- lapply(levels(z$g), function(l) { i <- z$g == l; .km(z$t0[i], z$t1[i], z$d[i], conf.level, conf.type) }); names(K) <- levels(z$g)
  S <- .rb(lapply(levels(z$g), function(l) { i <- z$g == l; k <- K[[l]]; r <- .km(z$t0[i], z$t1[i], 1 - z$d[i]); data.frame(Group = l, N = sum(i), Events = sum(z$d[i]), Median = .km_q(k$time, k$surv, 0.5), Lower = .km_q(k$time, k$lower, 0.5), Upper = .km_q(k$time, k$upper, 0.5), Median_followup = .km_q(r$time, r$surv, 0.5)) })); names(S)[1] <- z$gname %||% "Group"
  o <- .res("ob_km", paste("Kaplan-Meier estimate:", z$yname), list(Summary = ob_table(S, "Survival time", c("Empty cells: not reached.", "Median_followup: reverse Kaplan-Meier estimate."), digits = 2), Steps = .rb(lapply(names(K), function(l) cbind(Group = l, K[[l]])))), c(paste0(.pct(conf.level), " confidence intervals, ", conf.type, " transformation."), if (z$dropped) paste(z$dropped, "rows with missing values were left out.")), show = "Summary", km = K, groups = names(K), gname = z$gname, t0 = z$t0, t1 = z$t1, d = z$d, g = z$g, conf.level = conf.level, conf.type = conf.type, formula = formula, data = data); o }
.surv_groups <- function(formula, data) { .check_formula(formula); z <- .expand(formula, data); formula <- z$formula; data <- z$data; s <- .special(formula, "strata"); f <- s$formula; gv <- all.vars(f[[3]]); .has(data, c(gv, s$vars)); y <- .tfix(.surv_y(eval(f[[2]], data, .fenv(f)))); ok <- !is.na(y$t1) & !is.na(y$d) & !is.na(y$t0); if (length(c(gv, s$vars))) ok <- ok & complete.cases(data[c(gv, s$vars)]); if (!any(ok)) .stop("No complete observations.")
  g <- if (length(gv)) { G <- lapply(data[ok, gv, drop = FALSE], .fac); if (length(G) == 1) G[[1]] else interaction(G, sep = ", ", lex.order = TRUE, drop = TRUE) } else factor(rep("All", sum(ok))); if (nlevels(g) > 30) .stop("The grouping variable has more than 30 levels."); if (any(y$t1[ok] < 0)) .stop("Times must not be negative.")
  list(t0 = y$t0[ok], t1 = y$t1[ok], d = y$d[ok], g = g, gname = if (length(gv)) paste(gv, collapse = ", "), states = y$states, yname = .deparse1(f[[2]]), dropped = sum(!ok), strata = if (length(s$vars)) interaction(data[ok, s$vars, drop = FALSE], drop = TRUE), rows = which(ok)) }
#' Tables from Kaplan-Meier estimates
#'
#' `tab_survprob()` gives survival probabilities at chosen times, `tab_survtime()` quantiles of the survival time and `tab_rmst()` the restricted
#' mean survival time (RMST) with differences and ratios between groups.
#' @param km Result of [fit_km()].
#' @param times Time points.
#' @param probs Quantiles; 0.5 is the median.
#' @param tau Upper limit of the restricted mean; by default the smallest of the largest observed times of the groups.
#' @return An `ob_table`; `tab_rmst()` returns a result with the tables `RMST` and `Contrasts`.
#' @examples
#' km <- fit_km(Surv(time, status) ~ arm, trial)
#' tab_survprob(km, c(12, 24))
#' tab_rmst(km, tau = 36)
#' @export
tab_survprob <- function(km, times) { .need_class(km, "ob_km", "fit_km()", "km"); if (missing(times)) .stop("Give the time points in 'times'."); o <- .rb(lapply(names(km$km), function(l) { k <- km$km[[l]]; mx <- max(k$time); i <- km$g == l; b <- times > mx; e <- data.frame(Group = l, Time = times, At_risk = vapply(times, function(t) sum(km$t1[i] >= t & km$t0[i] < t), 1), Events = vapply(times, function(t) sum(km$d[i] == 1 & km$t1[i] <= t), 1), Survival = .km_at(k, times), SE = .km_at(k, times, "se", 0), Lower = .km_at(k, times, "lower"), Upper = .km_at(k, times, "upper")); e[b, 5:8] <- NA; e })); names(o)[1] <- km$gname %||% "Group"; ob_table(o, "Survival probabilities", c(paste0(.pct(km$conf.level), " confidence limits."), if (anyNA(o$Survival)) "Empty cells: beyond the last observed time.")) }
#' @rdname tab_survprob
#' @export
tab_survtime <- function(km, probs = 0.5) { .need_class(km, "ob_km", "fit_km()", "km"); if (any(probs <= 0 | probs >= 1)) .stop("'probs' must lie between 0 and 1."); o <- .rb(lapply(names(km$km), function(l) { k <- km$km[[l]]; .rb(lapply(probs, function(p) data.frame(Group = l, Quantile = p, Time = .km_q(k$time, k$surv, 1 - p), Lower = .km_q(k$time, k$lower, 1 - p), Upper = .km_q(k$time, k$upper, 1 - p)))) })); names(o)[1] <- km$gname %||% "Group"; ob_table(o, "Quantiles of the survival time", "Empty cells: not reached.", digits = 2) }
.rmst <- function(k, tau) { i <- k$time <= tau; t <- c(0, k$time[i], tau); s <- c(1, k$surv[i]); a <- diff(t) * s; A <- rev(cumsum(rev(a)))[-1]; r <- k$n.risk[i]; d <- k$n.event[i]; v <- ifelse(r > d, d / (r * (r - d)), 0); c(sum(a), sum(A^2 * v)) }
#' @rdname tab_survprob
#' @export
tab_rmst <- function(km, tau = NULL) { .need_class(km, "ob_km", "fit_km()", "km"); mx <- min(vapply(km$km, function(k) max(k$time), 0)); tau <- tau %||% mx; if (tau <= 0 || tau > mx + 1e-9) .stop("'tau' must not exceed ", format(mx), ", the shortest follow-up of a group."); q <- qnorm((1 + km$conf.level) / 2); R <- vapply(km$km, .rmst, c(0, 0), tau = tau); se <- sqrt(R[2, ]); o <- data.frame(Group = colnames(R), Tau = tau, RMST = R[1, ], SE = se, Lower = R[1, ] - q * se, Upper = R[1, ] + q * se, Lost = tau - R[1, ]); names(o)[1] <- km$gname %||% "Group"; C <- NULL; n <- ncol(R)
  if (n > 1) C <- .rb(lapply(combn(n, 2, simplify = FALSE), function(i) { a <- i[2]; b <- i[1]; d <- R[1, a] - R[1, b]; s <- sqrt(R[2, a] + R[2, b]); l <- log(R[1, a] / R[1, b]); sl <- sqrt(R[2, a] / R[1, a]^2 + R[2, b] / R[1, b]^2); data.frame(Contrast = paste(colnames(R)[a], "vs", colnames(R)[b]), Measure = c("Difference", "Ratio"), Estimate = c(d, exp(l)), Lower = c(d - q * s, exp(l - q * sl)), Upper = c(d + q * s, exp(l + q * sl)), z = c(d / s, l / sl), p_value = 2 * pnorm(-abs(c(d / s, l / sl)))) }))
  .res("ob_rmst", paste("Restricted mean survival time up to", format(tau)), list(RMST = o, Contrasts = C), "Lost: tau minus RMST, the mean time lost.", if (!is.null(C)) .hyp("rmst", paste(C$Contrast, C$Measure), C$p_value, C$z, "z"), km = km, tau = tau) }

# ---- weighted log-rank tests -------------------------------------------------------------------------------------------------------------------
.lr_weights <- c(logrank = "Log-rank", gehan = "Gehan-Breslow", tarone = "Tarone-Ware", peto = "Peto-Peto")
.logrank <- function(t0, t1, d, g, w = "logrank", strata = NULL) {
  K <- nlevels(g); U <- numeric(K); V <- matrix(0, K, K); O <- E <- numeric(K)
  for (h in if (is.null(strata)) list(seq_along(t1)) else split(seq_along(t1), strata)) { tm <- sort(unique(t1[h][d[h] == 1])); if (!length(tm)) next; gi <- as.integer(g[h]); R <- D <- matrix(0, length(tm), K); for (k in seq_len(K)) { a <- h[gi == k]; if (!length(a)) next; R[, k] <- findInterval(tm, sort(t0[a]), left.open = TRUE) - findInterval(tm, sort(t1[a]), left.open = TRUE); D[, k] <- tabulate(match(t1[a][d[a] == 1], tm), length(tm)) }
    n <- rowSums(R); dd <- rowSums(D); W <- switch(w, logrank = rep(1, length(tm)), gehan = n, tarone = sqrt(n), peto = c(1, cumprod(1 - dd / n))[seq_along(tm)]); P <- R / n; U <- U + colSums(W * (D - dd * P)); O <- O + colSums(D); E <- E + colSums(dd * P); vv <- W^2 * dd * ifelse(n > 1, (n - dd) / (n - 1), 0); V <- V + diag(colSums(vv * P), K) - crossprod(P * sqrt(vv)) }
  i <- -K; q <- qr(V[i, i, drop = FALSE]); if (q$rank < K - 1) { e <- eigen(V, symmetric = TRUE); j <- e$values > 1e-9 * max(e$values); X <- sum(crossprod(e$vectors[, j, drop = FALSE], U)^2 / e$values[j]); df <- sum(j) } else { X <- sum(U[i] * qr.solve(q, U[i])); df <- K - 1 }; list(X = X, df = df, p = pchisq(X, df, lower.tail = FALSE), O = O, E = E) }
#' Comparison of survival curves
#'
#' Log-rank test and its weighted versions, with pairwise comparisons for more than two groups.
#' @param formula `Surv(time, status) ~ group`; add `strata(x)` for a stratified test. Start-stop data are allowed.
#' @param data A data frame.
#' @param weights `"logrank"`, `"gehan"` (early differences), `"tarone"`, `"peto"`, or `"all"`.
#' @param adjust Adjustment of the pairwise p-values, a method of [stats::p.adjust()].
#' @return A result with the tables `Test`, `Counts` and `Pairwise`.
#' @details With `weights = "all"` the pairwise comparisons and the expected counts use the log-rank weights. Choose the weights before looking at the data; picking the smallest of several p-values inflates the type I error.
#' @examples
#' test_logrank(Surv(time, status) ~ arm, trial)
#' test_logrank(Surv(time, status) ~ arm + strata(stage), trial, weights = "all")
#' @export
test_logrank <- function(formula, data, weights = c("logrank", "gehan", "tarone", "peto", "all"), adjust = "holm") {
  weights <- match.arg(weights); adjust <- match.arg(adjust, stats::p.adjust.methods); z <- .surv_groups(formula, data); if (!is.null(z$states)) .stop("The status has several event types. Use test_gray()."); if (nlevels(z$g) < 2) .stop("At least two groups are needed."); ws <- if (weights == "all") names(.lr_weights) else weights; r <- lapply(ws, function(w) .logrank(z$t0, z$t1, z$d, z$g, w, z$strata)); T <- data.frame(Test = unname(.lr_weights[ws]), Chi_squared = vapply(r, `[[`, 0, "X"), df = vapply(r, `[[`, 0, "df"), p_value = vapply(r, `[[`, 0, "p")); lv <- levels(z$g); P <- NULL
  if (length(lv) > 2) { P <- .rb(combn(length(lv), 2, function(i) { k <- z$g %in% lv[i]; a <- .logrank(z$t0[k], z$t1[k], z$d[k], factor(z$g[k], lv[i]), ws[1], if (!is.null(z$strata)) z$strata[k]); data.frame(A = lv[i[1]], B = lv[i[2]], Chi_squared = a$X, p_value = a$p) }, simplify = FALSE)); P$p_adjusted <- p.adjust(P$p_value, adjust); P <- ob_table(P, paste("Pairwise comparisons,", .lr_weights[[ws[1]]]), paste0("p_adjusted: ", adjust, ".")) }
  .res("ob_logrank", paste("Comparison of survival curves:", z$yname, "by", z$gname), list(Test = T, Counts = data.frame(Group = lv, N = tabulate(z$g, length(lv)), Observed = r[[1]]$O, Expected = r[[1]]$E, Ratio = r[[1]]$O / r[[1]]$E), Pairwise = P), c(if (!is.null(z$strata)) "Stratified test.", if (z$dropped) paste(z$dropped, "rows with missing values were left out.")), rbind(.hyp("logrank", T$Test, T$p_value, T$Chi_squared, "chi", T$df), if (!is.null(P)) .hyp("logrank_pair", paste(P$A, "vs", P$B), P$p_adjusted)), formula = formula, data = data) }
