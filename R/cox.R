# ---- partial likelihood engine -------------------------------------------------------------------------------------------------------------------
# One "step" per event; with Efron's method the l-th of d tied events removes a share l/d of the tied subjects from the risk set.
.cox_prep <- function(t0, t1, d, strata = NULL, ties = "efron") lapply(if (is.null(strata)) list(seq_along(t1)) else split(seq_along(t1), strata), function(h) {
  tm <- sort(unique(t1[h][d[h] == 1])); if (!length(tm)) return(NULL); o1 <- h[order(-t1[h])]; late <- any(is.finite(t0[h])); o0 <- if (late) h[order(-t0[h])]; ev <- h[d[h] == 1]; ti <- match(t1[ev], tm); nd <- tabulate(ti, length(tm)); st <- rep(seq_along(tm), nd)
  list(h = h, tm = tm, o1 = o1, n1 = findInterval(-tm, -t1[o1]), o0 = o0, n0 = if (late) findInterval(-tm, -t0[o0]), ev = ev, ti = ti, nd = nd, st = st, fr = if (ties == "efron") (sequence(nd) - 1) / nd[st] else rep(0, length(st)), k1 = findInterval(t1[h], tm), k0 = findInterval(t0[h], tm)) })
.cs <- function(M, o, n) { S <- M[o, , drop = FALSE]; for (j in seq_len(ncol(S))) S[, j] <- cumsum(S[, j]); rbind(0, S)[n + 1, , drop = FALSE] }
.cox_eval <- function(P, X, b, off, full = TRUE, keep = FALSE) {
  p <- ncol(X); eta <- as.vector(X %*% b) + off; w <- exp(eta - mean(eta)); sh <- mean(eta); ll <- 0; U <- numeric(p); I <- matrix(0, p, p); ut <- which(upper.tri(I, TRUE), arr.ind = TRUE); K <- list()
  for (s in P) { if (is.null(s)) { K[length(K) + 1] <- list(NULL); next }; M <- cbind(w, w * X, if (full && p) w * X[, ut[, 1], drop = FALSE] * X[, ut[, 2], drop = FALSE]); S <- .cs(M, s$o1, s$n1); if (!is.null(s$o0)) S <- S - .cs(M, s$o0, s$n0); T <- rowsum(M[s$ev, , drop = FALSE], factor(s$ti, seq_along(s$tm))); Z <- S[s$st, , drop = FALSE] - s$fr * T[s$st, , drop = FALSE]; S0 <- Z[, 1]
    ll <- ll + sum(eta[s$ev] - sh) - sum(log(S0)); if (p) { xb <- Z[, 1 + seq_len(p), drop = FALSE] / S0; U <- U + colSums(X[s$ev, , drop = FALSE]) - colSums(xb); if (full) { v <- colSums(Z[, -seq_len(p + 1), drop = FALSE] / S0); J <- matrix(0, p, p); J[ut] <- v; J[ut[, 2:1, drop = FALSE]] <- v; I <- I + J - crossprod(xb) } } else xb <- NULL; if (keep) K[[length(K) + 1]] <- list(S0 = S0 * exp(sh), xb = xb, S2 = if (full && p) Z[, -seq_len(p + 1), drop = FALSE] / S0) }
  list(ll = ll, U = U, I = I, K = K, eta = eta, ut = ut) }
.newton <- function(f, b, tol = 1e-9, maxit = 50) { z <- f(b); conv <- !length(b); for (it in seq_len(maxit)) { if (conv) break; s <- tryCatch(solve(z$I, z$U), error = function(e) .stop("The information matrix is singular: a covariate may be constant in the risk sets or separate the events.")); h <- 1; repeat { n <- f(b + h * s); if (is.finite(n$ll) && n$ll >= z$ll - 1e-10 * abs(z$ll)) break; h <- h / 2; if (h < 1e-8) break }; d <- abs(n$ll - z$ll); b <- b + h * s; z <- n; if (d < tol * (abs(z$ll) + 1e-3) || max(abs(s)) < 1e-10) conv <- TRUE }; z$b <- b; z$conv <- conv; z }
# Martingale and score residuals from the step quantities.
.cox_resid <- function(P, z, X, d, off) { n <- length(d); p <- ncol(X); M <- numeric(n); R <- matrix(0, n, p); r <- exp(z$eta)
  for (k in seq_along(P)) { s <- P[[k]]; if (is.null(s)) next; q <- z$K[[k]]; g <- factor(s$st, seq_along(s$tm)); a <- as.vector(rowsum(1 / q$S0, g)); A <- c(0, cumsum(a)); B <- rowsum(q$xb / q$S0, g); CB <- rbind(0, apply(B, 2, cumsum)); if (p == 1) CB <- matrix(CB, ncol = 1); h <- s$h; i1 <- s$k1 + 1; i0 <- s$k0 + 1; L <- A[i1] - A[i0]; Q <- CB[i1, , drop = FALSE] - CB[i0, , drop = FALSE]
    e <- as.vector(rowsum(s$fr / q$S0, g)); Eb <- rowsum(s$fr * q$xb / q$S0, g); xm <- rowsum(q$xb, g) / s$nd; m <- match(s$ev, h); L[m] <- L[m] - e[s$ti]; Q[m, ] <- Q[m, , drop = FALSE] - Eb[s$ti, , drop = FALSE]; M[h] <- d[h] - r[h] * L; R[h, ] <- -r[h] * (X[h, , drop = FALSE] * L - Q); R[s$ev, ] <- R[s$ev, , drop = FALSE] + X[s$ev, , drop = FALSE] - xm[s$ti, , drop = FALSE] }
  list(mart = M, score = R) }
.basehaz <- function(P, z) lapply(seq_along(P), function(k) { s <- P[[k]]; if (is.null(s)) return(data.frame(time = numeric(), hazard = numeric())); data.frame(time = s$tm, hazard = cumsum(as.vector(rowsum(1 / z$K[[k]]$S0, factor(s$st, seq_along(s$tm)))))) })
.concord <- function(t0, t1, d, lp, strata = NULL) { C <- D <- T <- 0; for (h in if (is.null(strata)) list(seq_along(t1)) else split(seq_along(t1), strata)) { a <- t1[h]; b <- t0[h]; e <- d[h]; l <- lp[h]; for (i in which(e == 1)) { j <- (a > a[i] | (a == a[i] & e == 0)) & b < a[i]; x <- l[j]; C <- C + sum(x < l[i]); D <- D + sum(x > l[i]); T <- T + sum(x == l[i]) } }; (C + T / 2) / (C + D + T) }
# Time-dependent effect x * g(t): the linear predictor changes from one event time to the next.
.cox_eval_tt <- function(P, X, Z, g, b) { p <- ncol(X); q <- ncol(Z); ll <- 0; U <- numeric(p + q); I <- matrix(0, p + q, p + q); e0 <- as.vector(X %*% b[seq_len(p)]); e1 <- as.vector(Z %*% b[p + seq_len(q)])
  for (s in P) { if (is.null(s)) next; for (j in seq_along(s$tm)) { r <- s$o1[seq_len(s$n1[j])]; if (!is.null(s$o0) && s$n0[j]) r <- setdiff(r, s$o0[seq_len(s$n0[j])]); gt <- g(s$tm[j]); e <- e0[r] + gt * e1[r]; m <- max(e); w <- exp(e - m); W <- cbind(X[r, , drop = FALSE], gt * Z[r, , drop = FALSE]); dd <- s$ev[s$ti == j]; k <- match(dd, r); fr <- s$fr[s$st == j]
      S0 <- sum(w); S1 <- colSums(w * W); S2 <- crossprod(W * sqrt(w)); D0 <- sum(w[k]); D1 <- colSums(w[k] * W[k, , drop = FALSE]); D2 <- crossprod(W[k, , drop = FALSE] * sqrt(w[k])); ll <- ll + sum(e[k] - m); U <- U + colSums(W[k, , drop = FALSE]); for (f in fr) { a <- S0 - f * D0; x <- (S1 - f * D1) / a; ll <- ll - log(a); U <- U - x; I <- I + (S2 - f * D2) / a - tcrossprod(x) } } }
  list(ll = ll, U = U, I = I) }
# Gamma frailty: penalised partial likelihood for fixed variance, profiled over the variance.
.cox_frail <- function(P, X, d, off, cl, theta, start = NULL) {
  p <- ncol(X); K <- nlevels(cl); ci <- as.integer(cl); dk <- as.vector(rowsum(d, cl)); b <- start %||% rep(0, p + K); nu <- 1 / theta
  ev <- function(b) { u <- b[p + seq_len(K)]; eta <- as.vector(X %*% b[seq_len(p)]) + u[ci] + off; m <- mean(eta); w <- exp(eta - m); ll <- nu * sum(u - exp(u)); U <- c(rep(0, p), dk + nu * (1 - exp(u))); H <- diag(c(rep(0, p), nu * exp(u)), p + K); G <- matrix(0, length(w), K); G[cbind(seq_along(w), ci)] <- w; Y <- list()
    for (s in P) { if (is.null(s)) next; cs <- function(M) { S <- .cs(M, s$o1, s$n1); if (!is.null(s$o0)) S <- S - .cs(M, s$o0, s$n0); T <- rowsum(M[s$ev, , drop = FALSE], factor(s$ti, seq_along(s$tm))); S[s$st, , drop = FALSE] - s$fr * T[s$st, , drop = FALSE] }; wX <- w * X; A <- cs(cbind(w, wX, G)); S0 <- A[, 1]; B <- A[, -1, drop = FALSE] / S0; ll <- ll + sum(eta[s$ev] - m) - sum(log(S0)); U <- U - colSums(B); if (p) U[seq_len(p)] <- U[seq_len(p)] + colSums(X[s$ev, , drop = FALSE])
      H <- H - crossprod(B) + diag(c(rep(0, p), colSums(B[, p + seq_len(K), drop = FALSE])), p + K); if (p) { ut <- which(upper.tri(diag(p), TRUE), arr.ind = TRUE); v <- colSums(cs(w * X[, ut[, 1], drop = FALSE] * X[, ut[, 2], drop = FALSE]) / S0); J <- matrix(0, p, p); J[ut] <- v; J[ut[, 2:1, drop = FALSE]] <- v; H[seq_len(p), seq_len(p)] <- H[seq_len(p), seq_len(p)] + J; for (j in seq_len(p)) { v <- colSums(cs(G * X[, j]) / S0); H[j, p + seq_len(K)] <- H[j, p + seq_len(K)] + v; H[p + seq_len(K), j] <- H[p + seq_len(K), j] + v } }; Y[[length(Y) + 1]] <- S0 * exp(m) }
    list(ll = ll, U = U, I = H, S0 = Y, eta = eta) }
  z <- .newton(ev, b, 1e-10); u <- z$b[p + seq_len(K)]; pl <- z$ll - nu * sum(u - exp(u)); z$pl <- pl; z$mll <- pl + nu * sum(u) + sum(lgamma(dk + nu) - lgamma(nu) + nu * log(nu) - (nu + dk) * log(nu + dk)) + sum(d); z$u <- u; z }
#' Cox proportional hazards regression
#'
#' Fits the Cox model with optional stratification, start-stop data, cluster-robust standard errors, a time-dependent effect or a shared
#' gamma frailty.
#' @param formula `Surv(time, status) ~ covariates` or `Surv(start, stop, status) ~ covariates`. Terms `strata(x)` and `cluster(id)` are accepted.
#' @param data A data frame.
#' @param strata Names of stratification variables; each stratum has its own baseline hazard.
#' @param cluster Name of a cluster identifier for robust (sandwich) standard errors, for example the participant in recurrent-event data.
#' @param frailty Name of a cluster identifier for a shared gamma frailty.
#' @param tvc Name of a covariate whose log hazard ratio changes with `tt(time)`.
#' @param tt Function of time used with `tvc`; by default `log(1 + t)`.
#' @param ties `"efron"` or `"breslow"`.
#' @param conf.level Confidence level.
#' @return A fitted model with the tables `Coefficients`, `Fit`, `Overall test` and `Terms`. Continue with [tab_model()], [plot_forest()],
#'   [test_ph()], [plot_ph()], [predict_surv()] and [plot_surv()].
#' @details With start-stop data for recurrent events and `cluster`, this is the Andersen-Gill model. The frailty variance is estimated by
#'   maximising the marginal likelihood; its test against zero uses half the chi-squared p-value. Hazard ratios of a frailty model apply within
#'   clusters.
#' @references Therneau TM, Grambsch PM (2000). *Modeling Survival Data: Extending the Cox Model*. Springer. Therneau TM, Grambsch PM, Pankratz VS
#'   (2003). *Journal of Computational and Graphical Statistics* 12, 156-175.
#' @examples
#' cx <- fit_cox(Surv(time, status) ~ arm + age + stage, trial)
#' cx
#' tab_model(cx)
#' fit_cox(Surv(time, status) ~ arm + age, trial, strata = "stage")
#' fit_cox(Surv(start, stop, event) ~ arm + age, relapse, cluster = "id")
#' fit_cox(Surv(start, stop, event) ~ arm + age, relapse, frailty = "id")
#' @export
fit_cox <- function(formula, data, strata = NULL, cluster = NULL, frailty = NULL, tvc = NULL, tt = function(t) log1p(t), ties = c("efron", "breslow"), conf.level = 0.95) {
  ttx <- substitute(tt); ties <- match.arg(ties); .need_level(conf.level); frailty <- .vars(frailty); d <- .surv_design(formula, data, strata, cluster, keep = c(frailty, .vars(tvc))); if (!is.null(d$states)) .stop("The status has several event types. Use fit_finegray(), or code the event of interest as 0/1."); if (length(frailty) && (length(d$cname) || !is.null(tvc))) .stop("'frailty' cannot be combined with 'cluster' or 'tvc'.")
  if (attr(d$terms, "intercept") == 0) .stop("Do not remove the intercept in a Cox model."); X <- d$X[, -1, drop = FALSE]; if (!ncol(X) && !length(frailty)) .stop("Give at least one covariate."); a <- d$assign[-1]; cen <- colMeans(X); Xc <- sweep(X, 2, cen); off <- d$offset %||% rep(0, nrow(X)); D <- d$d; ne <- sum(D); if (!ne) .stop("There are no events."); P <- .cox_prep(d$t0, d$t1, D, d$strata, ties); p <- ncol(X); n <- nrow(X); f <- function(b) .cox_eval(P, Xc, b, off)
  z0 <- .cox_eval(P, Xc[, 0, drop = FALSE], numeric(0), off); fr <- NULL; nt <- character()
  if (length(frailty)) { cl <- .fac(d$data[[frailty]]); if (max(table(cl)) < 2) .stop("Each value of '", frailty, "' occurs only once; a shared frailty cannot be estimated."); if (nlevels(cl) > 600) .stop("More than 600 clusters are not supported; use 'cluster' for robust standard errors."); b1 <- .newton(f, rep(0, p)); st <- c(b1$b, rep(0, nlevels(cl))); g <- function(l) { z <- .cox_frail(P, Xc, D, off, cl, exp(l), st); st <<- z$b; z$mll }; o <- optimize(g, c(-8, 3), maximum = TRUE, tol = 1e-5); th <- exp(o$maximum); z <- .cox_frail(P, Xc, D, off, cl, th, st); if (o$objective <= b1$ll + 1e-6) th <- 0
    V <- if (p) .sinv(z$I)[seq_len(p), seq_len(p), drop = FALSE] else matrix(0, 0, 0); b <- z$b[seq_len(p)]; lr <- max(0, 2 * (z$mll - b1$ll)); fr <- data.frame(Cluster = frailty, Clusters = nlevels(cl), Theta = th, LR = lr, p_value = if (lr > 0) pchisq(lr, 1, lower.tail = FALSE) / 2 else 1, Kendall_tau = th / (th + 2)); ll <- z$mll; u <- setNames(exp(z$u), levels(cl)); np <- p + 1; eta <- z$eta; nt <- "Hazard ratios are conditional on the frailty. Theta: variance of the gamma frailty." ; zz <- .cox_eval(P, Xc, b, off + z$u[as.integer(cl)], keep = TRUE) }
  else if (length(tvc)) { tvc <- .vars(tvc); if (length(tvc) != 1 || !tvc %in% .bt(d$labels)) .stop("'tvc' must name one covariate of the formula."); if (is.character(tt)) tt <- match.fun(tt); j <- a == match(tvc, .bt(d$labels)); Z <- Xc[, j, drop = FALSE]; z <- .newton(function(b) .cox_eval_tt(P, Xc, Z, tt, b), c(.newton(f, rep(0, p))$b, rep(0, sum(j)))); V <- .sinv(z$I); b <- z$b; ll <- z$ll; np <- length(b); nt <- paste0("The effect of ", tvc, " changes with ", .fun_label(tt, ttx), "; see plot_tvhr()."); zz <- NULL }
  else { z <- .newton(f, rep(0, p)); if (!z$conv) .warn("The fitting algorithm did not converge."); V <- .sinv(z$I); b <- z$b; ll <- z$ll; np <- p; zz <- .cox_eval(P, Xc, b, off, keep = TRUE) }
  nm <- c(colnames(X), if (length(tvc)) paste0(colnames(X)[j], ":tt(time)")); b <- setNames(as.vector(b), nm); dimnames(V) <- list(nm, nm); Vm <- V; res <- if (!is.null(zz)) .cox_resid(P, zz, Xc, D, off); if (!is.null(d$cluster)) { if (length(tvc)) .stop("'cluster' cannot be combined with 'tvc'."); B <- rowsum(res$score %*% V, d$cluster); V <- crossprod(B); dimnames(V) <- list(nm, nm); nt <- c(nt, paste0("Standard errors are robust for ", nlevels(d$cluster), " clusters (", paste(d$cname, collapse = ", "), ").")) }
  if (any(abs(b) > 15)) .warn("A coefficient is very large; a covariate may separate the events perfectly."); m <- list(call = match.call(), formula = d$formula, terms = d$terms, xlevels = d$xlevels, contrasts = d$contrasts, X = X, Xc = Xc, y = d$t1, assign = c(a, if (length(tvc)) rep(length(d$labels) + 1, sum(j))), labels = c(d$labels, if (length(tvc)) paste0(tvc, ":tt(time)")), data = d$data, rows = d$rows, offset = d$offset, coefficients = b, vcov = V, vcov_model = Vm, centers = cen, loglik = ll, loglik0 = z0$ll, npar = np, nobs = n, events = ne, tdf = Inf, ratio = "HR", conf.level = conf.level, yname = d$yname, t0 = d$t0, t1 = d$t1, d = D, strata = d$strata, snames = d$snames, cluster = d$cluster, prep = P, K = zz, ties = ties, frailty = fr, u = if (length(frailty)) u, tvc = tvc, tt = tt, resid = res, off = off)
  m$basehaz <- if (!is.null(zz)) setNames(.basehaz(P, zz), levels(d$strata) %||% "All"); co <- .coef_tab(b, sqrt(diag(V)), Inf, conf.level, "HR"); W <- if (p) as.vector(crossprod(b, .sinv(V) %*% b)) else NA; q <- length(b); C <- if (p && !length(tvc)) .concord(d$t0, d$t1, D, as.vector(X %*% b[seq_len(p)]) + off, d$strata) else NA; ft <- data.frame(N = n, Events = ne, LogLik = ll, AIC = -2 * ll + 2 * np, BIC = -2 * ll + log(ne) * np, C_index = C); if (length(frailty)) ft$C_index <- NULL
  ov <- if (q) { lr <- 2 * (ll - z0$ll); sc <- if (!length(frailty) && !length(tvc)) { s <- .cox_eval(P, Xc, rep(0, p), off); as.vector(crossprod(s$U, solve(s$I, s$U))) }; S <- c(if (!length(frailty)) lr, W, sc); o <- data.frame(Test = c(if (!length(frailty)) "Likelihood ratio", "Wald", if (!is.null(sc)) "Score"), Chi_squared = S, df = q); o$p_value <- pchisq(S, q, lower.tail = FALSE); if (!is.null(d$cluster)) o <- o[o$Test == "Wald", ]; o }
  tm <- .rb(lapply(seq_along(m$labels), function(k) { i <- m$assign == k; w <- as.vector(crossprod(b[i], .sinv(V[i, i, drop = FALSE]) %*% b[i])); data.frame(Term = m$labels[k], Test = "Wald", df = sum(i), Statistic = w, p_value = pchisq(w, sum(i), lower.tail = FALSE)) })); tb <- list(Coefficients = co, Fit = ft, `Overall test` = ov, Terms = tm, Frailty = fr)
  if (is.null(d$cluster) && !length(frailty) && !length(tvc)) m$refit1 <- local({ X <- Xc; m0 <- m[c("labels", "assign", "xlevels", "conf.level", "yname")]; P <- P; off <- off; function(t) { k <- match(t, m0$labels); i <- m0$assign == k; r <- .newton(function(b) .cox_eval(P, X[, i, drop = FALSE], b, off), rep(0, sum(i))); z <- m0; z$X <- X[, i, drop = FALSE]; z$labels <- t; z$assign <- rep(1, sum(i)); z$xlevels <- m0$xlevels[intersect(names(m0$xlevels), .bt(t))]; z$ratio <- "HR"; z$title <- t; z$tables <- list(Coefficients = .coef_tab(setNames(r$b, colnames(X)[i]), sqrt(diag(.sinv(r$I))), Inf, m0$conf.level, "HR")); class(z) <- "ob_model"; z } })
  .with(m, class = c("ob_cox", "ob_model"), title = paste0("Cox regression", if (length(d$snames)) paste0(" stratified by ", paste(d$snames, collapse = ", ")), if (length(frailty)) " with gamma frailty", ": ", d$yname), tables = tb, notes = c(nt, .left_out(list(n_input = d$n_input, y = d$t1))), hyp = rbind(if (!is.null(ov)) .hyp("cox_all", ov$Test, ov$p_value, ov$Chi_squared, "chi", ov$df), .hyp("cox", co$Term, co$p_value, co$z, "z"), .hyp("term", tm$Term, tm$p_value, tm$Statistic, "chi", tm$df), if (length(frailty)) .hyp("frailty", "Frailty variance", fr$p_value)), show = c("Coefficients", "Fit", "Overall test", if (max(table(m$assign)) > 1) "Terms", "Frailty")) }
#' Check of the proportional hazards assumption
#'
#' Score test of a trend of each effect over time, for every term and overall. A small p-value indicates that the hazard ratio changes with time.
#' @param fit A model from [fit_cox()].
#' @param transform Time scale: `"km"`, `"identity"`, `"rank"` or `"log"`.
#' @return A result with the table `PH test`; [plot_ph()] draws the scaled Schoenfeld residuals.
#' @references Grambsch PM, Therneau TM (1994). *Biometrika* 81, 515-526.
#' @examples
#' cx <- fit_cox(Surv(time, status) ~ arm + age + stage, trial)
#' test_ph(cx)
#' plot_ph(cx)
#' @export
test_ph <- function(fit, transform = c("km", "identity", "rank", "log")) {
  transform <- match.arg(transform); if (!inherits(fit, "ob_cox") || length(fit$tvc) || is.null(fit$K)) .stop("'fit' must be a Cox model without 'tvc'."); X <- fit$Xc; p <- ncol(X); if (!p) .stop("The model has no covariates."); off <- fit$off + if (!is.null(fit$u)) log(fit$u[as.character(fit$data[[fit$frailty$Cluster]])]) else 0; z <- .cox_eval(fit$prep, X, fit$coefficients, off, keep = TRUE); k <- .km(fit$t0, fit$t1, fit$d)
  te <- fit$t1[fit$d == 1]; g <- switch(transform, km = function(t) 1 - c(1, k$surv)[findInterval(t, k$time, left.open = TRUE) + 1], identity = identity, rank = function(t) rank(fit$t1)[match(t, fit$t1)], log = log); gm <- mean(g(te)); I0 <- I1 <- I2 <- matrix(0, p, p); u <- numeric(p); S <- list(); ut <- z$ut
  for (h in seq_along(fit$prep)) { s <- fit$prep[[h]]; if (is.null(s)) next; q <- z$K[[h]]; gt <- g(s$tm) - gm; mk <- function(w) { J <- matrix(0, p, p); v <- colSums(w * q$S2); J[ut] <- v; J[ut[, 2:1, drop = FALSE]] <- v; J - crossprod(q$xb * sqrt(abs(w)) * sign(w), q$xb * sqrt(abs(w))) }; w <- gt[s$st]; I0 <- I0 + mk(rep(1, length(w))); I1 <- I1 + mk(w); I2 <- I2 + mk(w^2); xm <- rowsum(q$xb, factor(s$st, seq_along(s$tm))) / s$nd; r <- X[s$ev, , drop = FALSE] - xm[s$ti, , drop = FALSE]; u <- u + colSums(gt[s$ti] * r); S[[length(S) + 1]] <- cbind(s$tm[s$ti], r) }
  C <- I2 - I1 %*% .sinv(I0) %*% I1; I0i <- .sinv(I0); ts <- function(j) { A <- I2[j, j, drop = FALSE] - I1[j, , drop = FALSE] %*% I0i %*% I1[, j, drop = FALSE]; x <- sum(u[j] * solve(A, u[j])); c(x, length(j)) }; R <- lapply(seq_along(fit$labels), function(l) ts(which(fit$assign == l))); R <- c(R, list(ts(seq_len(p)))); T <- data.frame(Term = c(fit$labels, "GLOBAL"), Chi_squared = vapply(R, `[`, 0, 1), df = vapply(R, `[`, 0, 2)); T$p_value <- pchisq(T$Chi_squared, T$df, lower.tail = FALSE)
  S <- do.call(rbind, S); S <- S[order(S[, 1]), , drop = FALSE]; V <- fit$vcov_model; sc <- sweep(S[, -1, drop = FALSE] %*% V * nrow(S), 2, fit$coefficients, "+"); colnames(sc) <- colnames(X); .res("ob_ph", "Test of proportional hazards", list(`PH test` = T), paste0("Score tests; time scale: ", transform, "."), .hyp("ph", T$Term, T$p_value, T$Chi_squared, "chi", T$df), time = S[, 1], x = g(S[, 1]), scaled = sc, coefs = fit$coefficients, V = V, transform = transform) }

#' Predicted survival
#'
#' `predict_surv()` gives survival probabilities, cumulative hazards, hazards or quantiles from Cox, parametric and accelerated failure time
#' models. Covariates that are not given are set to their median or reference level.
#' @param fit A model from [fit_cox()], [fit_parametric()] or [fit_aft()].
#' @param newdata A data frame with covariate values, or a named list whose combinations are used.
#' @param times Time points; by default the event times (Cox) or a grid (parametric models).
#' @param type `"survival"`, `"cumhaz"`, `"hazard"` (parametric models) or `"quantile"`.
#' @param probs Quantiles for `type = "quantile"`; 0.5 is the median survival time.
#' @param conf.level Confidence level.
#' @return An `ob_table` in long format.
#' @details The variance of Cox predictions includes the uncertainty of the coefficients and of the baseline hazard (Aalen-Breslow type, log
#'   scale). For a stratified model give the stratum in `newdata`; for a frailty model the prediction is for a frailty of 1. Intervals of
#'   parametric models use the delta method.
#' @examples
#' cx <- fit_cox(Surv(time, status) ~ arm + age, trial)
#' predict_surv(cx, list(arm = c("Placebo", "High"), age = 60), times = c(12, 24))
#' predict_surv(fit_aft(Surv(time, status) ~ arm, trial), list(arm = c("Placebo", "High")), type = "quantile")
#' @export
predict_surv <- function(fit, newdata = list(), times = NULL, type = c("survival", "cumhaz", "hazard", "quantile"), probs = 0.5, conf.level = 0.95) {
  type <- match.arg(type); if (!inherits(fit, c("ob_cox", "ob_parametric"))) .stop("'fit' must come from fit_cox(), fit_parametric() or fit_aft()."); nd0 <- newdata; sn <- if (inherits(fit, "ob_cox")) fit$snames; nd <- .profile(fit, if (is.data.frame(newdata)) newdata else newdata[setdiff(names(newdata), sn)]); if (is.data.frame(newdata) && ncol(nd) == 0) nd <- newdata[0]; if (!nrow(nd) || !ncol(nd)) nd <- data.frame(.all = 1); if (inherits(fit, "ob_parametric")) return(.predict_par(fit, nd, times, type, probs, conf.level))
  if (length(fit$tvc)) .stop("Predictions are not available for models with 'tvc'; see plot_tvhr()."); if (type == "hazard") .stop("A Cox model does not give a smooth hazard."); sl <- names(fit$basehaz); if (length(sn)) { if (is.data.frame(newdata) && all(sn %in% names(newdata))) ss <- as.character(interaction(newdata[sn], sep = ", ")) else { pick <- if (length(sn) == 1 && !is.null(newdata[[sn]])) as.character(newdata[[sn]]) else sl; k <- nrow(nd); nd <- nd[rep(seq_len(k), length(pick)), , drop = FALSE]; ss <- rep(pick, each = k) }; if (!all(ss %in% sl)) .stop("Unknown stratum in 'newdata'.") } else ss <- rep("All", nrow(nd))
  X <- if (ncol(fit$X)) .newX(fit, nd)$X[, -1, drop = FALSE] else matrix(0, nrow(nd), 0); Xc <- sweep(X, 2, fit$centers); lp <- as.vector(Xc %*% fit$coefficients); q <- qnorm((1 + conf.level) / 2)
  o <- .rb(lapply(seq_len(nrow(nd)), function(i) { h <- match(ss[i], sl); s <- fit$prep[[h]]; K <- fit$K$K[[h]]; g <- factor(s$st, seq_along(s$tm)); H <- cumsum(as.vector(rowsum(1 / K$S0, g))); v0 <- cumsum(as.vector(rowsum(1 / K$S0^2, g))); r <- exp(lp[i]); A <- if (ncol(Xc)) { B <- apply(rowsum((matrix(Xc[i, ], length(s$st), ncol(Xc), byrow = TRUE) - K$xb) / K$S0, g), 2, cumsum); B <- matrix(B, ncol = ncol(Xc)); rowSums((B %*% fit$vcov_model) * B) } else 0; se <- r * sqrt(v0 + A); C <- r * H
    if (type == "quantile") { S <- exp(-C); lo <- exp(-C - q * se); up <- pmin(1, exp(-C + q * se)); return(cbind(nd[i, , drop = FALSE], .st(sn, ss[i]), data.frame(Quantile = probs, Time = vapply(probs, function(p) .km_q(s$tm, S, 1 - p), 0), Lower = vapply(probs, function(p) .km_q(s$tm, lo, 1 - p), 0), Upper = vapply(probs, function(p) .km_q(s$tm, up, 1 - p), 0)), row.names = NULL)) }
    t <- times %||% c(0, s$tm); j <- findInterval(t, s$tm) + 1; C <- c(0, C)[j]; se <- c(0, se)[j]; b <- t > max(fit$t1); if (any(b)) C[b] <- NA; e <- if (type == "survival") data.frame(Survival = exp(-C), Lower = exp(-C - q * se), Upper = pmin(1, exp(-C + q * se))) else data.frame(Cumhaz = C, Lower = pmax(0, C - q * se), Upper = C + q * se); cbind(nd[i, , drop = FALSE], .st(sn, ss[i]), Time = t, e, row.names = NULL) }))
  o$.all <- NULL; ob_table(o, c(survival = "Predicted survival", cumhaz = "Predicted cumulative hazard", quantile = "Predicted survival times")[[type]], if (anyNA(o)) "Empty cells: not reached or beyond the last observed time.") }
.st <- function(sn, s) if (length(sn)) setNames(data.frame(s), paste(sn, collapse = ", ")) else data.frame(row.names = 1)
#' Residuals of survival models
#'
#' @param fit A model from [fit_cox()], [fit_parametric()] or [fit_aft()].
#' @param type `"martingale"`, `"deviance"`, `"coxsnell"`, `"schoenfeld"`, `"score"` or `"dfbeta"`; the last three for Cox models.
#' @return A data frame with the row of the data, time, status and the residuals.
#' @examples
#' cx <- fit_cox(Surv(time, status) ~ arm + age, trial)
#' head(get_residuals(cx, "deviance"))
#' @export
get_residuals <- function(fit, type = c("martingale", "deviance", "coxsnell", "schoenfeld", "score", "dfbeta")) {
  type <- match.arg(type); cox <- inherits(fit, "ob_cox"); if (!cox && !inherits(fit, "ob_parametric")) .stop("'fit' must be a survival model. Use residuals() for other models."); if (cox && is.null(fit$resid)) .stop("Residuals are not available for models with 'tvc'."); if (!cox && type %in% c("schoenfeld", "score", "dfbeta")) .stop("These residuals exist for Cox models only.")
  M <- if (cox) fit$resid$mart else fit$d - fit$coxsnell; o <- data.frame(row = fit$rows, time = fit$t1, status = fit$d); if (type == "schoenfeld") { p <- test_ph(fit); s <- sweep(p$scaled, 2, fit$coefficients) %*% .sinv(p$V) / length(p$time); colnames(s) <- colnames(p$scaled); return(data.frame(time = p$time, s, check.names = FALSE)) }
  if (type %in% c("score", "dfbeta")) { R <- fit$resid$score; if (type == "dfbeta") R <- R %*% fit$vcov_model; colnames(R) <- names(fit$coefficients); return(data.frame(o, R, check.names = FALSE)) }; o$residual <- switch(type, martingale = M, coxsnell = fit$d - M, deviance = sign(M) * sqrt(-2 * (M + ifelse(fit$d == 1, log(pmax(fit$d - M, 1e-300)), 0)))); o }
