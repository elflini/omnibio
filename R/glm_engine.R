# ---- families -----------------------------------------------------------------------------------------------------------------------
.links <- list(
  identity = list(f = identity, inv = identity, d = function(e) rep(1, length(e))), log = list(f = log, inv = exp, d = exp),
  logit = list(f = qlogis, inv = plogis, d = dlogis), probit = list(f = qnorm, inv = pnorm, d = dnorm),
  cloglog = list(f = function(m) log(-log1p(-m)), inv = function(e) pmin(pmax(-expm1(-exp(e)), 1e-15), 1 - 1e-15), d = function(e) exp(e - exp(e))),
  inverse = list(f = function(m) 1 / m, inv = function(e) 1 / e, d = function(e) -1 / e^2), `1/mu^2` = list(f = function(m) 1 / m^2, inv = function(e) 1 / sqrt(e), d = function(e) -0.5 * e^-1.5),
  sqrt = list(f = sqrt, inv = function(e) e^2, d = function(e) 2 * e))
.xlogy <- function(x, y) ifelse(x == 0, 0, x * log(y))
.fams <- list(
  gaussian = list(links = "identity", v = function(m, th) rep(1, length(m)), dev = function(y, m, th) (y - m)^2, disp = TRUE),
  binomial = list(links = c("logit", "probit", "cloglog", "log", "identity"), v = function(m, th) m * (1 - m), dev = function(y, m, th) 2 * (.xlogy(y, y / m) + .xlogy(1 - y, (1 - y) / (1 - m))), disp = FALSE),
  poisson = list(links = c("log", "identity", "sqrt"), v = function(m, th) m, dev = function(y, m, th) 2 * (.xlogy(y, y / m) - (y - m)), disp = FALSE),
  quasipoisson = list(links = c("log", "identity", "sqrt"), v = function(m, th) m, dev = function(y, m, th) 2 * (.xlogy(y, y / m) - (y - m)), disp = TRUE),
  negbin = list(links = "log", v = function(m, th) m + m^2 / th, dev = function(y, m, th) 2 * (.xlogy(y, y / m) - (y + th) * log((y + th) / (m + th))), disp = FALSE),
  Gamma = list(links = c("log", "inverse", "identity"), v = function(m, th) m^2, dev = function(y, m, th) 2 * ((y - m) / m - log(y / m)), disp = TRUE),
  inverse.gaussian = list(links = c("log", "1/mu^2", "inverse", "identity"), v = function(m, th) m^3, dev = function(y, m, th) (y - m)^2 / (y * m^2), disp = TRUE))
.famlab <- c(gaussian = "Gaussian", binomial = "Binomial", poisson = "Poisson", quasipoisson = "Quasi-Poisson", negbin = "Negative binomial", Gamma = "Gamma", inverse.gaussian = "Inverse Gaussian")
.ols <- function(X, y) { q <- qr(X, tol = 1e-9); b <- qr.coef(q, y); Q <- qr.Q(q); r <- y - as.vector(X %*% b); R <- qr.R(q); V <- chol2inv(R); i <- order(q$pivot); V <- V[i, i, drop = FALSE]; dimnames(V) <- list(colnames(X), colnames(X)); list(coef = setNames(as.vector(b), colnames(X)), Vu = V, resid = r, sse = sum(r^2), h = rowSums(Q^2), rank = q$rank) }
# Iteratively reweighted least squares with step halving.
.irls <- function(X, y, fam, link, offset = NULL, theta = NULL, start = NULL, tol = 1e-10, maxit = 100) {
  F <- .fams[[fam]]; L <- .links[[link]]; o <- offset %||% rep(0, length(y)); ok <- function(m) all(is.finite(m)) && (fam == "gaussian" || all(m > 0)) && (fam != "binomial" || all(m < 1))
  if (is.null(start)) { m <- switch(fam, gaussian = y, binomial = (y + 0.5) / 2, poisson = , quasipoisson = y + 0.1, negbin = y + (y == 0) / 6, pmax(y, 1e-8)); e <- L$f(m) } else { e <- as.vector(X %*% start) + o; m <- L$inv(e) }
  b <- start; dv <- sum(F$dev(y, m, theta)); conv <- FALSE
  for (it in seq_len(maxit)) { g <- L$d(e); w <- g^2 / F$v(m, theta); z <- e - o + (y - m) / g; k <- is.finite(z) & w > 0; s <- sqrt(w); qrx <- qr(X[k, , drop = FALSE] * s[k], tol = 1e-11); nb <- qr.coef(qrx, z[k] * s[k]); if (anyNA(nb)) .stop("The model cannot be estimated: the design became singular (separation or empty cells).")
    h <- 0; repeat { e1 <- as.vector(X %*% nb) + o; m1 <- L$inv(e1); d1 <- if (ok(m1)) sum(F$dev(y, m1, theta)) else NA; if (is.finite(d1) && (is.null(b) || d1 <= dv + 1e-6 * (abs(dv) + 1))) break; if (is.null(b)) { b <- if (link %in% c("inverse", "1/mu^2", "identity", "log", "sqrt")) c(L$f(mean(y)), rep(0, ncol(X) - 1)) else rep(0, ncol(X)) }; nb <- (nb + b) / 2; h <- h + 1; if (h > 40) .stop("The fitting algorithm failed; try another link function.") }
    done <- abs(d1 - dv) / (abs(d1) + 0.1) < tol; b <- nb; e <- e1; m <- m1; dv <- d1; if (done) { conv <- TRUE; break } }
  g <- L$d(e); w <- g^2 / F$v(m, theta); q <- qr(X * sqrt(w), tol = 1e-11); V <- chol2inv(qr.R(q))[order(q$pivot), order(q$pivot), drop = FALSE]; nm <- colnames(X); dimnames(V) <- list(nm, nm)
  list(coef = setNames(as.vector(b), nm), Vu = V, eta = e, mu = m, w = w, dev = dv, h = rowSums(qr.Q(q)^2), conv = conv, iter = it)
}
.nb_ll <- function(y, m, th) sum(lgamma(y + th) - lgamma(th) - lgamma(y + 1) + th * log(th) + .xlogy(y, m) - (th + y) * log(th + m))
.nb_theta <- function(y, m) { f <- function(l) -.nb_ll(y, m, exp(l)); o <- optimize(f, c(-6, 14), tol = 1e-10); th <- exp(o$minimum); for (i in 1:50) { s <- sum(digamma(th + y) - digamma(th) + log(th) + 1 - log(th + m) - (y + th) / (m + th)); I <- sum(-trigamma(th + y) + trigamma(th) - 1 / th + 2 / (m + th) - (y + th) / (m + th)^2); if (!is.finite(I) || I <= 0) break; d <- s / I; if (th + d <= 0) break; th <- th + d; if (abs(d) < 1e-10 * th) break }
  I <- sum(-trigamma(th + y) + trigamma(th) - 1 / th + 2 / (m + th) - (y + th) / (m + th)^2); c(theta = th, se = if (I > 0) sqrt(1 / I) else NA) }
.fit_family <- function(X, y, fam, link, offset = NULL, theta = NULL) {
  n <- length(y); if (fam == "gaussian" && link == "identity") { f <- .ols(X, y - (offset %||% 0)); m <- y - f$resid; f <- list(coef = f$coef, Vu = f$Vu, eta = m, mu = m, w = rep(1, n), dev = f$sse, h = f$h, conv = TRUE, iter = 1) }
  else if (fam == "negbin" && is.null(theta)) { f <- .irls(X, y, "poisson", link, offset); th <- .nb_theta(y, f$mu); for (i in 1:60) { f <- .irls(X, y, fam, link, offset, th[1], f$coef); t2 <- .nb_theta(y, f$mu); d <- abs(log(t2[1] / th[1])); th <- t2; if (d < 1e-9) break }; f <- .irls(X, y, fam, link, offset, th[1], f$coef); f$theta <- th[[1]]; f$theta_se <- th[[2]]; if (th[1] > 1e5) .warn("There is no overdispersion: theta tends to infinity and the model equals Poisson regression.") }
  else { f <- .irls(X, y, fam, link, offset, theta); f$theta <- theta }
  if (!f$conv) .warn("The fitting algorithm did not converge."); p <- ncol(X); f$df <- n - p; F <- .fams[[fam]]; f$pearson <- sum((y - f$mu)^2 / F$v(f$mu, f$theta)); f$disp <- if (F$disp) f$pearson / f$df else 1; f$V <- f$Vu * f$disp
  f$ll <- switch(fam, gaussian = -n / 2 * (log(2 * pi * f$dev / n) + 1), binomial = sum(.xlogy(y, f$mu) + .xlogy(1 - y, 1 - f$mu)), poisson = sum(dpois(y, f$mu, log = TRUE)), quasipoisson = NA_real_, negbin = .nb_ll(y, f$mu, f$theta), Gamma = { d <- f$dev / n; sum(dgamma(y, 1 / d, scale = f$mu * d, log = TRUE)) }, inverse.gaussian = -0.5 * (n * (log(f$dev / n * 2 * pi) + 1) + 3 * sum(log(y))))
  f$npar <- p + (fam %in% c("gaussian", "Gamma", "inverse.gaussian", "negbin")); f$fam <- fam; f$link <- link; f
}
