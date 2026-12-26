# Aalen-Johansen estimate of all cumulative incidences in one group, with the delta-method variance.
.cif <- function(t0, t1, d, K) {
  tm <- sort(unique(t1[d > 0])); if (!length(tm)) return(NULL); r <- findInterval(tm, sort(t0), left.open = TRUE) - findInterval(tm, sort(t1), left.open = TRUE); D <- vapply(seq_len(K), function(k) tabulate(match(t1[d == k], tm), length(tm)), numeric(length(tm))); D <- matrix(D, ncol = K); dd <- rowSums(D); S <- cumprod(1 - dd / r); Sm <- c(1, S)[seq_along(tm)]
  out <- lapply(seq_len(K), function(k) { F <- cumsum(Sm * D[, k] / r); a <- ifelse(r > dd, dd / (r * (r - dd)), 0); b <- Sm^2 * (r - D[, k]) * D[, k] / r^3; e <- Sm * D[, k] / r^2; v <- F^2 * cumsum(a) - 2 * F * cumsum(F * a) + cumsum(F^2 * a) + cumsum(b) - 2 * (F * cumsum(e) - cumsum(F * e)); data.frame(time = tm, est = F, se = sqrt(pmax(v, 0))) }); attr(out, "surv") <- data.frame(time = tm, surv = S, n.risk = r); out }
#' Cumulative incidence with competing risks
#'
#' `fit_cif()` estimates the cumulative incidence of every event type (Aalen-Johansen), `tab_cif()` lists it at chosen times and `test_gray()`
#' compares groups with Gray's test.
#' @param formula `Surv(time, event) ~ group` or `~ 1`, where `event` is a factor whose first level means censored.
#' @param data A data frame.
#' @param conf.level Confidence level; the intervals use the log-log transformation.
#' @param cif Result of `fit_cif()`.
#' @param times Time points.
#' @return `fit_cif()` and `test_gray()` return results, `tab_cif()` an `ob_table`.
#' @details One minus the Kaplan-Meier estimate that treats competing events as censored overestimates the incidence and should not be used.
#' @references Gray RJ (1988). *Annals of Statistics* 16, 1141-1154. Marubini E, Valsecchi MG (1995). *Analysing Survival Data from Clinical Trials and
#'   Observational Studies*. Wiley.
#' @examples
#' cif <- fit_cif(Surv(time, outcome) ~ arm, trial)
#' tab_cif(cif, c(12, 24))
#' plot_cif(cif)
#' test_gray(Surv(time, outcome) ~ arm, trial)
#' @export
fit_cif <- function(formula, data, conf.level = 0.95) {
  .need_level(conf.level); z <- .surv_groups(formula, data); if (is.null(z$states)) .stop("The status must be a factor with at least three levels; the first level means censored."); if (!is.null(z$strata)) .stop("strata() is not available here."); K <- length(z$states); L <- lapply(levels(z$g), function(l) { i <- z$g == l; .cif(z$t0[i], z$t1[i], z$d[i], K) }); names(L) <- levels(z$g); q <- qnorm((1 + conf.level) / 2)
  E <- .rb(lapply(names(L), function(l) .rb(lapply(seq_len(K), function(k) { c <- L[[l]][[k]]; if (is.null(c)) return(NULL); w <- ifelse(c$est > 0 & c$est < 1, exp(q * c$se / (c$est * log(c$est))), 1); data.frame(Group = l, Event = z$states[k], Time = c$time, Incidence = c$est, SE = c$se, Lower = c$est^(1 / w), Upper = c$est^w) })))); i <- E$Lower > E$Upper; E[i, c("Lower", "Upper")] <- E[i, c("Upper", "Lower")]
  N <- .rb(lapply(levels(z$g), function(l) { j <- z$g == l; o <- data.frame(Group = l, N = sum(j), Censored = sum(z$d[j] == 0)); for (k in seq_len(K)) o[[z$states[k]]] <- sum(z$d[j] == k); o })); names(N)[1] <- z$gname %||% "Group"
  .res("ob_cif", paste("Cumulative incidence:", z$yname), list(Events = N, Steps = E), if (z$dropped) paste(z$dropped, "rows with missing values were left out."), show = "Events", steps = E, states = z$states, groups = levels(z$g), gname = z$gname, t0 = z$t0, t1 = z$t1, d = z$d, g = z$g, conf.level = conf.level, formula = formula, data = data) }
#' @rdname fit_cif
#' @export
tab_cif <- function(cif, times) { .need_class(cif, "ob_cif", "fit_cif()", "cif"); if (missing(times)) .stop("Give the time points in 'times'."); o <- .rb(lapply(cif$groups, function(l) .rb(lapply(cif$states, function(s) { e <- cif$steps[cif$steps$Group == l & cif$steps$Event == s, ]; i <- findInterval(times, e$Time) + 1; r <- data.frame(Group = l, Event = s, Time = times, At_risk = vapply(times, function(t) sum(cif$g == l & cif$t1 >= t & cif$t0 < t), 1), Incidence = c(0, e$Incidence)[i], SE = c(0, e$SE)[i], Lower = c(0, e$Lower)[i], Upper = c(0, e$Upper)[i]); r[times > max(cif$t1[cif$g == l]), 5:8] <- NA; r })))); names(o)[1] <- cif$gname %||% "Group"; ob_table(o, "Cumulative incidence", paste0(.pct(cif$conf.level), " confidence limits.")) }
# Gray's K-sample statistic (rho = 0) with the variance estimator of Gray (1988).
.gray <- function(t1, d, g) {
  K <- nlevels(g); tm <- sort(unique(t1[d > 0])); gi <- as.integer(g); R <- D1 <- D2 <- matrix(0, length(tm), K); for (k in seq_len(K)) { a <- gi == k; R[, k] <- sum(a) - findInterval(tm, sort(t1[a]), left.open = TRUE); D1[, k] <- tabulate(match(t1[a & d == 1], tm), length(tm)); D2[, k] <- tabulate(match(t1[a & d == 2], tm), length(tm)) }
  Sm <- rep(1, K); Fm <- rep(0, K); f0 <- 0; U <- numeric(K); C <- matrix(0, K, K); V <- matrix(0, K, K); v3 <- numeric(K); v2 <- matrix(0, K, K)
  for (j in seq_along(tm)) { r <- R[j, ]; e1 <- D1[j, ]; e2 <- D2[j, ]; on <- r > 0; n1 <- sum(e1); S <- ifelse(on, Sm * (r - e1 - e2) / pmax(r, 1), Sm); F <- ifelse(on, Fm + Sm * e1 / pmax(r, 1), Fm); h <- ifelse(on, r / Sm, 0); tr <- sum(h); tq <- sum(h * (1 - Fm)); f1 <- f0 + n1 / tr; A <- diag(h, K) - tcrossprod(h) / tr; C <- C + A * n1 / (tr * (1 - f0)); U <- U + ifelse(on, e1 - n1 * h * (1 - Fm) / tq, 0)
    if (n1 > 0) for (k in which(on)) { t4 <- if (S[k] > 0) 1 - (1 - f1) / S[k] else 1; t5 <- if (n1 > 1) 1 - (n1 - 1) / (tr * Sm[k] - 1) else 1; t3 <- t5 * Sm[k] * n1 / (tr * r[k]); a <- A[, k] - t4 * C[, k]; v3[k] <- v3[k] + t4^2 * t3; v2[, k] <- v2[, k] + a * t4 * t3; V <- V + tcrossprod(a) * t3 }
    for (k in which(e2 > 0 & S > 0)) { t4 <- (1 - f1) / S[k]; t5 <- if (e2[k] > 1) 1 - (e2[k] - 1) / (r[k] - 1) else 1; t3 <- t5 * Sm[k]^2 * e2[k] / r[k]^2; a <- t4 * C[, k]; v3[k] <- v3[k] + t4^2 * t3; v2[, k] <- v2[, k] - a * t4 * t3; V <- V + tcrossprod(a) * t3 }; Sm <- S; Fm <- F; f0 <- f1 }
  V <- V + C %*% (v3 * t(C)) + C %*% t(v2) + v2 %*% t(C); i <- seq_len(K - 1); X <- sum(U[i] * solve(V[i, i, drop = FALSE], U[i])); c(X, K - 1) }
#' @rdname fit_cif
#' @export
test_gray <- function(formula, data) { z <- .surv_groups(formula, data); if (is.null(z$states)) .stop("The status must be a factor with at least three levels; the first level means censored."); if (!is.null(z$strata)) .stop("strata() is not available here."); if (nlevels(z$g) < 2) .stop("At least two groups are needed."); if (any(is.finite(z$t0))) .stop("Gray's test is not available for delayed entry."); r <- lapply(seq_along(z$states), function(k) .gray(z$t1, ifelse(z$d == 0, 0, ifelse(z$d == k, 1, 2)), z$g)); T <- data.frame(Event = z$states, Chi_squared = vapply(r, `[`, 0, 1), df = vapply(r, `[`, 0, 2)); T$p_value <- pchisq(T$Chi_squared, T$df, lower.tail = FALSE)
  .res("ob_gray", paste("Gray's test:", z$yname, "by", z$gname), list(Test = T), if (z$dropped) paste(z$dropped, "rows with missing values were left out."), .hyp("gray", T$Event, T$p_value, T$Chi_squared, "chi", T$df), formula = formula, data = data) }
#' Fine-Gray regression for the cumulative incidence
#'
#' Models the subdistribution hazard of one event type in the presence of competing events, with weights for censoring.
#' @param formula `Surv(time, event) ~ covariates`, where `event` is a factor whose first level means censored.
#' @param data A data frame.
#' @param event Event type of interest; by default the first one after censored.
#' @param conf.level Confidence level.
#' @return A fitted model with subdistribution hazard ratios (SHR). [tab_model()] and [plot_forest()] apply.
#' @details The variance accounts for the estimation of the censoring distribution. The SHR describes the effect on the cumulative incidence, not on
#'   the rate among those still at risk; for the latter fit a Cox model that censors competing events (cause-specific hazard).
#' @references Fine JP, Gray RJ (1999). *Journal of the American Statistical Association* 94, 496-509.
#' @examples
#' fit_finegray(Surv(time, outcome) ~ arm + age, trial, event = "Relapse")
#' @export
fit_finegray <- function(formula, data, event = NULL, conf.level = 0.95) {
  .need_level(conf.level); .check_formula(formula); .no_offset(formula); d <- .surv_design(formula, data); if (is.null(d$states)) .stop("The status must be a factor with at least three levels; the first level means censored."); if (d$ytype != "mright" || length(d$snames) || length(d$cname)) .stop("Only right-censored data without strata or clusters are supported."); ev <- event %||% d$states[1]; k <- match(ev, d$states); if (is.na(k)) .stop("'event' must be one of: ", paste(d$states, collapse = ", ")); X <- d$X[, -1, drop = FALSE]; if (!ncol(X)) .stop("Give at least one covariate.")
  cen <- colMeans(X); Z <- sweep(X, 2, cen); o <- order(d$t1); Z <- Z[o, , drop = FALSE]; t <- d$t1[o]; e <- d$d[o]; s <- ifelse(e == 0, 0, ifelse(e == k, 1, 2)); n <- length(t); p <- ncol(Z); if (!any(s == 1)) .stop("There are no events of interest."); G <- .km(rep(-Inf, n), t, as.numeric(s == 0)); Gm <- c(1, G$surv)[findInterval(t, G$time, left.open = TRUE) + 1]; tm <- sort(unique(t[s == 1])); Gt <- c(1, G$surv)[findInterval(tm, G$time, left.open = TRUE) + 1]
  first <- findInterval(tm, t, left.open = TRUE) + 1; cp <- which(s == 2); de <- lapply(tm, function(x) which(t == x & s == 1)); nd <- lengths(de); sm <- colSums(Z[s == 1, , drop = FALSE])
  wt <- function(j) { i <- first[j]:n; c0 <- cp[cp < first[j]]; list(i = c(i, c0), w = c(rep(1, length(i)), Gt[j] / Gm[c0])) }
  f <- function(b, keep = FALSE) { eta <- as.vector(Z %*% b); m <- max(eta); r <- exp(eta - m); ll <- 0; U <- sm; I <- matrix(0, p, p); S0 <- numeric(length(tm)); xb <- matrix(0, length(tm), p); for (j in seq_along(tm)) { a <- wt(j); w <- a$w * r[a$i]; z <- Z[a$i, , drop = FALSE]; s0 <- sum(w); x <- colSums(w * z) / s0; ll <- ll + sum(eta[de[[j]]] - m) - nd[j] * log(s0); U <- U - nd[j] * x; I <- I + nd[j] * (crossprod(z * sqrt(w)) / s0 - tcrossprod(x)); S0[j] <- s0 * exp(m); xb[j, ] <- x }; list(ll = ll, U = U, I = I, S0 = S0, xb = xb, eta = eta) }
  z <- .newton(f, rep(0, p)); if (!z$conv) .warn("The fitting algorithm did not converge."); z <- c(z, f(z$b)[c("S0", "xb", "eta")]); dL <- nd / z$S0; r <- exp(z$eta); J <- findInterval(t, tm); E <- matrix(0, n, p); A <- c(0, cumsum(dL)); B <- rbind(0, apply(z$xb * dL, 2, cumsum)); B <- matrix(B, ncol = p); E <- -r * (Z * A[J + 1] - B[J + 1, , drop = FALSE]); i1 <- which(s == 1); E[i1, ] <- E[i1, , drop = FALSE] + Z[i1, , drop = FALSE] - z$xb[match(t[i1], tm), , drop = FALSE]
  gA <- c(0, cumsum(Gt * dL)); gB <- matrix(rbind(0, apply(Gt * z$xb * dL, 2, cumsum)), ncol = p); L <- length(tm) + 1; if (length(cp)) E[cp, ] <- E[cp, , drop = FALSE] - r[cp] / Gm[cp] * (Z[cp, , drop = FALSE] * (gA[L] - gA[J[cp] + 1]) - sweep(-gB[J[cp] + 1, , drop = FALSE], 2, gB[L, ], "+"))
  ct <- G$time[G$n.censor >= 0 & G$n.event > 0]; Psi <- matrix(0, n, p); if (length(ct) && length(cp)) { Y <- G$n.risk[match(ct, G$time)]; dc <- G$n.event[match(ct, G$time)]; Q <- t(vapply(ct, function(u) { c0 <- cp[t[cp] < u]; if (!length(c0)) return(rep(0, p)); a <- findInterval(u, tm, left.open = FALSE); h <- r[c0] / Gm[c0]; colSums(h * (Z[c0, , drop = FALSE] * (gA[L] - gA[a + 1]) - matrix(gB[L, ] - gB[a + 1, ], length(c0), p, byrow = TRUE))) }, numeric(p))); if (p == 1) Q <- matrix(Q, ncol = 1); H <- matrix(rbind(0, apply(Q * dc / Y^2, 2, cumsum)), ncol = p); Psi <- -H[findInterval(t, ct) + 1, , drop = FALSE]; j <- match(t, ct); c1 <- which(s == 0); Psi[c1, ] <- Psi[c1, , drop = FALSE] + Q[j[c1], , drop = FALSE] / Y[j[c1]] }
  I1 <- .sinv(z$I); V <- I1 %*% crossprod(E + Psi) %*% I1; nm <- colnames(X); dimnames(V) <- list(nm, nm); b <- setNames(as.vector(z$b), nm); m <- list(call = match.call(), formula = d$formula, terms = d$terms, xlevels = d$xlevels, contrasts = d$contrasts, X = X, y = d$t1, assign = d$assign[-1], labels = d$labels, data = d$data, rows = d$rows, coefficients = b, vcov = V, loglik = z$ll, npar = p, nobs = n, tdf = Inf, ratio = "SHR", conf.level = conf.level, yname = d$yname, event = ev, times = tm, basehaz = cumsum(dL), centers = cen); co <- .coef_tab(b, sqrt(diag(V)), Inf, conf.level, "SHR")
  .with(m, class = c("ob_finegray", "ob_model"), title = paste0("Fine-Gray regression: ", ev), tables = list(Coefficients = co, Fit = data.frame(N = n, Events = sum(s == 1), Competing = sum(s == 2), Censored = sum(s == 0), Pseudo_LogLik = z$ll)), notes = c("SHR, subdistribution hazard ratio.", .left_out(list(n_input = d$n_input, y = d$t1))), hyp = .hyp("finegray", co$Term, co$p_value, co$z, "z")) }
