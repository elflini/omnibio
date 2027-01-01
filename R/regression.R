.ratio_name <- function(fam, link, offset = FALSE) if (link == "logit") "OR" else if (link == "log") switch(fam, binomial = "RR", poisson = , quasipoisson = , negbin = if (offset) "IRR" else "Count ratio", "Mean ratio") else NULL
.coef_tab <- function(b, se, df = Inf, level = 0.95, ratio = NULL, p = NULL) {
  q <- qt((1 + level) / 2, df); t <- b / se; o <- data.frame(Term = names(b), Estimate = as.vector(b), SE = as.vector(se), Lower = as.vector(b - q * se), Upper = as.vector(b + q * se)); o[[if (all(is.infinite(df))) "z" else "t"]] <- as.vector(t); if (any(is.finite(df)) && length(unique(df)) > 1) o$df <- as.vector(df); o$p_value <- if (is.null(p)) as.vector(2 * pt(-abs(t), df)) else as.vector(p)
  if (!is.null(ratio)) { o[[ratio]] <- exp(o$Estimate); o[[paste0(ratio, "_lower")]] <- exp(o$Lower); o[[paste0(ratio, "_upper")]] <- exp(o$Upper) }; o
}
.wrap_model <- function(d, f, call, level, class, fam, link, data_in, ...) {
  m <- c(list(call = call, formula = d$formula, terms = d$terms, xlevels = d$xlevels, contrasts = d$contrasts, X = d$X, y = as.numeric(d$y), assign = d$assign, labels = d$labels, data = d$data, rows = d$rows, n_input = d$n_input, offset = d$offset, coefficients = f$coef, vcov = f$V, Vu = f$Vu, df.residual = f$df, fitted = f$mu, eta = f$eta, w = f$w, h = f$h, sigma = sqrt(f$disp), disp = f$disp, dev = f$dev, theta = f$theta, theta_se = f$theta_se,
    loglik = f$ll, npar = f$npar, fam = fam, link = link, conf.level = level, tdf = if (.fams[[fam]]$disp) f$df else Inf, ratio = .ratio_name(fam, link, !is.null(d$offset)), pearson = f$pearson, yname = .deparse1(d$formula[[2]])), list(...)); m }
.left_out <- function(d) if (d$n_input > length(d$y)) paste(d$n_input - length(d$y), "rows with missing values were left out.")

#' Regression models
#'
#' `fit_lm()` fits a linear regression, `fit_logistic()` a logistic regression and `fit_glm()` a generalized linear model.
#'
#' Factors use reference (treatment) coding with the first level as reference; use `relevel()` to change it. Interactions, `I(x^2)`,
#' `log(x)` and `offset(log(exposure))` can be used in the formula. Model selection criteria follow the definitions used by R.
#'
#' Families and links of `fit_glm()`: `"gaussian"` (identity), `"binomial"` (logit, probit, cloglog, log, identity), `"poisson"` and
#' `"quasipoisson"` (log, identity, sqrt), `"negbin"` (log; the size parameter theta is estimated by maximum likelihood), `"Gamma"` (log,
#' inverse, identity), `"inverse.gaussian"` (log, 1/mu^2, inverse, identity). The first link is the default.
#' @param formula A model formula.
#' @param data A data frame. Rows with missing values are left out.
#' @param conf.level Confidence level.
#' @param event Value of the outcome that is modelled; by default the second level.
#' @param family,link Distribution and link function, see Details.
#' @return A fitted model with result tables (`Coefficients`, `Fit`, `Overall test`, `Terms`). Use [tab_model()] and [plot_forest()] for the
#'   estimates, [plot_effect()] and [tab_predict()] for predictions, [plot_residuals()], [test_assumptions()] and [tab_influence()] for
#'   diagnostics and [tab_emmeans()] and [tab_posthoc()] for adjusted means. `coef()`, `vcov()`, `predict()`, `residuals()`, `logLik()`,
#'   `AIC()` and `BIC()` work as usual.
#' @references Venables WN, Ripley BD (2002). *Modern Applied Statistics with S*. Springer.
#' @examples
#' m <- fit_lm(sbp1 ~ arm + sbp0 + age + sex, trial)
#' m
#' tab_model(m)
#' fit_logistic(response ~ arm + age + stage, trial, event = "Yes")
#' fit_glm(visits ~ arm + smoker + offset(log(fu)), trial, family = "negbin")
#' fit_glm(cost ~ arm + stage, trial, family = "Gamma")
#' @name regression
NULL
#' @rdname regression
#' @export
fit_lm <- function(formula, data, conf.level = 0.95) {
  .need_level(conf.level); d <- .design(formula, data); if (!is.numeric(d$y) || is.matrix(d$y)) .stop("The outcome must be numeric. Use fit_logistic() for a two-valued outcome."); if (nrow(d$X) <= ncol(d$X)) .stop("Too few observations for this model.")
  f <- .fit_family(d$X, as.numeric(d$y), "gaussian", "identity", d$offset); m <- .wrap_model(d, f, match.call(), conf.level, "ob_lm", "gaussian", "identity")
  y <- m$y; n <- length(y); int <- "(Intercept)" %in% colnames(d$X); sse <- f$dev; sst <- if (int) sum((y - mean(y))^2) else sum(y^2); p1 <- ncol(d$X) - int; msr <- (sst - sse) / max(p1, 1); mse <- sse / f$df; Fv <- if (p1) msr / mse else NA; pv <- if (p1) pf(Fv, p1, f$df, lower.tail = FALSE) else NA
  m$sst <- sst; m$r2 <- 1 - sse / sst; tb <- list(Coefficients = .coef_tab(m$coefficients, sqrt(diag(m$vcov)), m$tdf, conf.level),
    Fit = data.frame(N = n, R_squared = m$r2, Adjusted_R_squared = 1 - (sse / f$df) / (sst / (n - int)), Residual_SE = m$sigma, LogLik = m$loglik, AIC = -2 * m$loglik + 2 * m$npar, BIC = -2 * m$loglik + log(n) * m$npar),
    ANOVA = if (p1) data.frame(Source = c("Regression", "Residual", "Total"), SS = c(sst - sse, sse, sst), df = c(p1, f$df, p1 + f$df), MS = c(msr, mse, NA), F = c(Fv, NA, NA), p_value = c(pv, NA, NA)), Terms = .drop_terms(m))
  .finish(m, tb, c("ob_lm", "ob_model"), paste("Linear regression:", m$yname), .left_out(d), if (p1) .hyp("reg_all", "Overall F test", pv, Fv, "f", p1, f$df))
}
.finish <- function(m, tb, cls, title, notes, hyp) {
  m$refit1 <- local({ X <- m$X; y <- m$y; o <- m$offset; m0 <- m; lv <- m$conf.level; function(t) { k <- match(t, m0$labels); j <- m0$assign %in% c(0, k); f <- suppressWarnings(.fit_family(X[, j, drop = FALSE], y, m0$fam, m0$link, o)); z <- m0; z$X <- X[, j, drop = FALSE]; z$labels <- t; z$assign <- ifelse(m0$assign[j] == 0, 0, 1); z$xlevels <- z$xlevels[intersect(names(z$xlevels), .bt(t))]
    z$title <- t; z$tables <- list(Coefficients = .coef_tab(f$coef, sqrt(diag(f$V)), if (.fams[[m0$fam]]$disp) f$df else Inf, lv, m0$ratio)); class(z) <- "ob_model"; z } })
  co <- tb$Coefficients; k <- co$Term != "(Intercept)"; ty <- !is.null(tb$Terms) && nrow(tb$Terms); sk <- if ("z" %in% names(co)) "z" else "t"
  h <- rbind(hyp, .hyp("coef", co$Term[k], co$p_value[k], co[[sk]][k], sk, if (sk == "t") m$tdf else NA), if (ty) .hyp("term", tb$Terms$Term, tb$Terms$p_value, tb$Terms$Statistic, if (is.null(tb$Terms$df2)) "chi" else "f", tb$Terms$df, if (is.null(tb$Terms$df2)) NA else tb$Terms$df2))
  .with(m, class = cls, title = title, tables = tb, notes = notes, hyp = h, show = setdiff(names(tb), if (length(m$labels) < 2) "Terms"))
}
# Test of each term given the others; terms contained in an interaction or a higher power are not tested on their own.
.protected <- function(m) { tl <- m$labels; fc <- strsplit(tl, ":", fixed = TRUE); pw <- vapply(seq_along(tl), function(i) any(vapply(seq_along(tl)[-i], function(j) all(fc[[i]] %in% fc[[j]]) && length(fc[[j]]) > length(fc[[i]]), NA)), NA)
  po <- function(s) { g <- regmatches(s, regexec("^I\\((.+)\\^ ?([0-9]+)\\)$", s))[[1]]; if (length(g)) c(g[2], g[3]) else c(s, 1) }; P <- lapply(tl, po); pw | vapply(P, function(a) any(vapply(P, function(b) a[1] == b[1] && as.numeric(b[2]) > as.numeric(a[2]), NA)), NA) }
.drop_terms <- function(m) {
  if (!length(m$labels)) return(NULL); pr <- .protected(m); disp <- .fams[[m$fam]]$disp
  o <- .rb(lapply(seq_along(m$labels), function(k) { j <- m$assign == k; q <- sum(j); if (pr[k]) return(NULL); X0 <- m$X[, !j, drop = FALSE]
    if (m$fam == "gaussian") { r <- if (ncol(X0)) .ols(X0, m$y - (m$offset %||% 0))$sse else sum(m$y^2); s <- (r - m$dev) / q / m$disp; return(data.frame(Term = m$labels[k], Test = "F", df = q, df2 = m$df.residual, SS = r - m$dev, Statistic = s, p_value = pf(s, q, m$df.residual, lower.tail = FALSE), Partial_eta2 = (r - m$dev) / r)) }
    if (!ncol(X0)) return(NULL); f0 <- suppressWarnings(.fit_family(X0, m$y, m$fam, m$link, m$offset))
    if (disp) { s <- (f0$dev - m$dev) / q / m$disp; data.frame(Term = m$labels[k], Test = "F", df = q, df2 = m$df.residual, Statistic = s, p_value = pf(s, q, m$df.residual, lower.tail = FALSE)) }
    else { s <- max(0, 2 * (m$loglik - f0$ll)); data.frame(Term = m$labels[k], Test = "LR", df = q, Statistic = s, p_value = pchisq(s, q, lower.tail = FALSE)) } }))
  if (is.null(o)) return(NULL); ob_table(o, "Tests of terms", if (any(pr)) paste0("Not tested because they are part of a higher-order term: ", paste(m$labels[pr], collapse = ", "), "."))
}
#' @rdname regression
#' @export
fit_logistic <- function(formula, data, event = NULL, conf.level = 0.95) { m <- fit_glm(formula, data, "binomial", "logit", event, conf.level); m$call <- match.call(); m$title <- sub("^Binomial regression \\(logit link\\)", "Logistic regression", m$title); m }
#' @rdname regression
#' @export
fit_glm <- function(formula, data, family = c("gaussian", "binomial", "poisson", "quasipoisson", "negbin", "Gamma", "inverse.gaussian"), link = NULL, event = NULL, conf.level = 0.95) {
  family <- match.arg(family); .need_level(conf.level); link <- link %||% .fams[[family]]$links[1]; if (!link %in% .fams[[family]]$links) .stop("Links for ", family, ": ", paste(.fams[[family]]$links, collapse = ", "), "."); d <- .design(formula, data); ev <- NULL
  if (family == "binomial") { y <- .binary(d$y, event, .deparse1(formula[[2]])); ev <- attr(y, "event"); d$y <- as.numeric(y) } else { if (!is.numeric(d$y)) .stop("The outcome must be numeric for this family."); d$y <- as.numeric(d$y); if (family %in% c("poisson", "quasipoisson", "negbin") && (any(d$y < 0) || any(d$y != floor(d$y)))) .stop("The outcome must be a non-negative count."); if (family %in% c("Gamma", "inverse.gaussian") && any(d$y <= 0)) .stop("The outcome must be strictly positive for this family.") }
  if (nrow(d$X) <= ncol(d$X)) .stop("Too few observations for this model."); f <- .fit_family(d$X, d$y, family, link, d$offset); m <- .wrap_model(d, f, match.call(), conf.level, "ob_glm", family, link, event = ev); n <- length(d$y)
  sep <- family == "binomial" && (max(abs(f$eta)) > 25 || any(sqrt(diag(f$V)) > 100)); if (sep) .warn("Fitted probabilities of 0 or 1 occurred: the data are (nearly) separated and the estimates are unreliable.")
  f0 <- suppressWarnings(if ("(Intercept)" %in% colnames(d$X) && ncol(d$X) > 1) .fit_family(d$X[, "(Intercept)", drop = FALSE], d$y, family, link, d$offset) else NULL); q <- ncol(d$X) - 1; ov <- NULL; hy <- NULL
  if (!is.null(f0)) { if (.fams[[family]]$disp) { s <- (f0$dev - f$dev) / q / f$disp; p <- pf(s, q, f$df, lower.tail = FALSE); ov <- data.frame(Test = "F (all terms)", Statistic = s, df = q, df2 = f$df, p_value = p); hy <- .hyp("reg_all", "Overall F test", p, s, "f", q, f$df) } else { s <- 2 * (f$ll - f0$ll); p <- pchisq(s, q, lower.tail = FALSE); ov <- data.frame(Test = "Likelihood ratio (all terms)", Statistic = s, df = q, p_value = p); hy <- .hyp("reg_all", "Likelihood ratio test", p, s, "chi", q) }; m$null <- f0 }
  ft <- data.frame(N = n); if (family == "binomial") ft$Events <- sum(d$y); ft$Deviance <- f$dev; if (!is.null(f0)) ft$Null_deviance <- f0$dev; ft$Residual_df <- f$df; ft$Pearson_dispersion <- f$pearson / f$df; if (family == "negbin") ft$Theta <- f$theta; ft$LogLik <- f$ll; ft$AIC <- -2 * f$ll + 2 * f$npar; ft$BIC <- -2 * f$ll + log(n) * f$npar
  if (family == "binomial") { if (!is.null(f0)) { ft$McFadden_R2 <- 1 - f$ll / f0$ll; ft$Nagelkerke_R2 <- (1 - exp(2 / n * (f0$ll - f$ll))) / (1 - exp(2 / n * f0$ll)) }; ft$AUC <- .auc(f$mu, d$y)[[1]]; ft$Brier <- mean((d$y - f$mu)^2) }
  .finish(m, list(Coefficients = .coef_tab(m$coefficients, sqrt(diag(m$vcov)), m$tdf, conf.level, m$ratio), Fit = ft, `Overall test` = ov, Terms = .drop_terms(m)), c("ob_glm", if (family == "binomial") "ob_roc", "ob_model"), paste0(.famlab[[family]], " regression (", link, " link): ", m$yname), c(if (!is.null(ev)) paste0("Modelled event: ", ev, "."), if (!is.null(m$ratio) && any(grepl(":", m$labels, fixed = TRUE))) "Ratios of terms in an interaction apply at the reference level or zero of the other variable.", if (family == "quasipoisson") "A quasi-likelihood has no log-likelihood, AIC or BIC.", if (sep) "The data are (nearly) separated; estimates are unreliable.", .left_out(d)), hy)
}

# ---- methods --------------------------------------------------------------------------------------------------------------------------
#' Methods for fitted models
#'
#' Standard R functions for the models of this package.
#' @param object,formula,x A fitted model.
#' @param newdata Data frame with covariate values; by default the data of the fit.
#' @param type For `predict()`: `"response"` or `"link"`. For `residuals()`: `"response"`, `"pearson"`, `"deviance"` or `"standardized"`.
#' @param interval `"none"`, `"confidence"` (for the mean) or `"prediction"` (for a new observation, linear regression only).
#' @param conf.level,level Confidence level.
#' @param parm Coefficients to show; all by default.
#' @param ... Ignored.
#' @return Numeric vectors, matrices or, with an interval, a data frame.
#' @examples
#' m <- fit_lm(sbp1 ~ sbp0 + arm, trial)
#' coef(m)
#' predict(m, data.frame(sbp0 = 150, arm = c("Placebo", "High")), interval = "prediction")
#' c(AIC(m), BIC(m))
#' @name model_methods
NULL
#' @rdname model_methods
#' @export
coef.ob_model <- function(object, ...) object$coefficients
#' @rdname model_methods
#' @export
vcov.ob_model <- function(object, ...) object$vcov
#' @rdname model_methods
#' @export
nobs.ob_model <- function(object, ...) object$nobs %||% length(object$y)
#' @rdname model_methods
#' @export
logLik.ob_model <- function(object, ...) structure(object$loglik, df = object$npar, nobs = if (inherits(object, "ob_cox")) object$events else object$nobs %||% length(object$y), class = "logLik")
#' @rdname model_methods
#' @export
fitted.ob_model <- function(object, ...) object$fitted
#' @rdname model_methods
#' @export
formula.ob_model <- function(x, ...) x$formula
#' @rdname model_methods
#' @export
confint.ob_model <- function(object, parm, level = 0.95, ...) { b <- object$coefficients; s <- sqrt(diag(object$vcov)); q <- qt((1 + level) / 2, object$tdf %||% Inf); o <- cbind(Lower = b - q * s, Upper = b + q * s); if (missing(parm)) o else o[parm, , drop = FALSE] }
#' @rdname model_methods
#' @export
residuals.ob_model <- function(object, type = c("response", "pearson", "deviance", "standardized"), ...) {
  type <- match.arg(type); if (is.null(object$fam) || (is.null(object[["h"]]) && type %in% c("deviance", "standardized"))) .stop("Use get_residuals() for this model."); y <- object$y; m <- object$fitted; F <- .fams[[object$fam]]; r <- y - m
  switch(type, response = r, pearson = r / sqrt(F$v(m, object$theta)), deviance = sign(r) * sqrt(pmax(F$dev(y, m, object$theta), 0)), standardized = (if (object$fam == "gaussian") r else sign(r) * sqrt(pmax(F$dev(y, m, object$theta), 0))) / sqrt(object$disp * pmax(1 - object[["h"]], 1e-12))) }
#' @rdname model_methods
#' @export
predict.ob_model <- function(object, newdata = NULL, type = c("response", "link"), interval = c("none", "confidence", "prediction"), conf.level = 0.95, ...) {
  type <- match.arg(type); interval <- match.arg(interval); if (is.null(object$link)) .stop("Use predict_surv() for this model."); if (is.null(newdata)) { X <- object$X; o <- object$offset } else { z <- .newX(object, newdata); X <- z$X; o <- z$offset }
  e <- as.vector(X %*% object$coefficients) + (o %||% 0); inv <- if (type == "response") .links[[object$link]]$inv else identity; if (interval == "none") return(inv(e)); if (interval == "prediction" && !inherits(object, c("ob_lm", "ob_anova"))) .stop("Prediction intervals are available for linear regression only.")
  s2 <- rowSums((X %*% object$vcov) * X); if (interval == "prediction") s2 <- s2 + object$disp; q <- qt((1 + conf.level) / 2, object$tdf %||% Inf) * sqrt(s2); a <- inv(e - q); b <- inv(e + q); if (object$link %in% c("inverse", "1/mu^2")) { bad <- e - q <= 0; a[bad] <- NA; b[bad] <- NA }; data.frame(Fit = inv(e), Lower = pmin(a, b), Upper = pmax(a, b)) }
