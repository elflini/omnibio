#' Comparison of nested models
#'
#' `compare_models()` compares two or more models fitted to the same observations, from small to large. Linear models and models with an
#' estimated dispersion use F tests, others likelihood ratio tests. `compare_poly()` fits polynomials of increasing degree. `compare_counts()`
#' fits Poisson, quasi-Poisson and negative binomial models to the same count outcome.
#' @param ... Models from [fit_lm()], [fit_glm()], [fit_logistic()], [fit_cox()], [fit_aft()], [fit_parametric()],
#'   [fit_lmm()] or [fit_glmm()].
#' @param formula For `compare_poly()` `y ~ x` with one continuous predictor; for `compare_counts()` the model formula.
#' @param data A data frame.
#' @param degree Largest degree.
#' @return A result with the tables `Models` and `Tests`.
#' @details All models must have the same outcome and the same observations; otherwise the function stops. A test is given only if the smaller
#'   model is nested in the larger one and both have the same family and link; other pairs can be compared by AIC. The F test uses the
#'   dispersion of the larger model of each pair. Cox models are compared by the partial likelihood, and their BIC counts events; the models
#'   need the same strata and method for ties. No test is given with cluster-robust standard errors. GEE and Fine-Gray models have no ordinary
#'   likelihood and are not accepted. For count models, AIC does not apply to the quasi-Poisson model.
#' @examples
#' compare_models(fit_lm(sbp1 ~ sbp0, trial), fit_lm(sbp1 ~ sbp0 + arm, trial))
#' compare_models(fit_cox(Surv(time, status) ~ arm, trial),
#'   fit_cox(Surv(time, status) ~ arm + stage, trial))
#' compare_poly(cost ~ age, trial)
#' compare_counts(visits ~ arm + smoker + offset(log(fu)), trial)
#' @export
compare_models <- function(...) {
  M <- list(...); if (length(M) == 1 && is.list(M[[1]]) && !inherits(M[[1]], "ob_model")) M <- M[[1]]; if (length(M) < 2 || !all(vapply(M, inherits, NA, "ob_model"))) .stop("Give at least two fitted models."); if (length(unique(vapply(M, function(m) class(m)[1], ""))) > 1) .stop("The models must be of the same kind.")
  if (inherits(M[[1]], "ob_gee")) .stop("GEE has no likelihood, so these models cannot be compared here. Use the Wald tests in $tables$Terms, and the QIC in $tables$Fit."); if (inherits(M[[1]], "ob_finegray")) .stop("The Fine-Gray model has no ordinary likelihood, so these models cannot be compared here. Use the Wald tests of the coefficients.")
  cox <- inherits(M[[1]], "ob_cox"); if (cox && length(unique(vapply(M, function(m) m$ties, ""))) > 1) .stop("Cox models with different methods for ties cannot be compared.")
  st <- vapply(M, function(m) .deparse1(levels(m$strata)), ""); if (length(unique(st)) > 1 || length(unique(vapply(M, function(m) m$dist %||% "", ""))) > 1) .stop("Models with different strata or distributions cannot be compared here. For distributions see compare_dists().")
  n <- vapply(M, nobs, 1); if (length(unique(n)) > 1) .stop("The models use different numbers of observations (", paste(n, collapse = ", "), "). Fit them to the same complete cases."); y1 <- function(m) c(m$t1 %||% m$y, m$d, m$t0, as.integer(m$strata)); if (!all(vapply(M[-1], function(m) isTRUE(all.equal(y1(M[[1]]), y1(m), check.attributes = FALSE)), NA))) .stop("The models have different outcomes or different observations. Fit them to the same outcome and the same complete cases."); fl <- vapply(M, function(m) paste(m$fam %||% "", m$link %||% ""), ""); reml <- vapply(M, function(m) isTRUE(m$REML), NA); if (any(reml)) M <- lapply(M, function(m) if (isTRUE(m$REML)) m$refit_ml() else m)
  M <- M[order(vapply(M, function(m) m$npar, 1))]; nm <- vapply(M, function(m) .deparse1(m$formula), ""); lab <- paste("Model", seq_along(M)); ll <- vapply(M, function(m) m$loglik, 0); k <- vapply(M, function(m) m$npar, 1); lin <- !is.null(M[[1]]$fam) && !is.null(M[[1]]$disp) && .fams[[M[[1]]$fam]]$disp && is.null(M[[1]]$random); T <- data.frame(Model = lab, Formula = nm, Parameters = k, LogLik = ll, AIC = -2 * ll + 2 * k, BIC = -2 * ll + log(if (cox) M[[1]]$events else n[1]) * k); if (lin) T$Deviance <- vapply(M, function(m) m$dev, 0)
  nest <- function(a, b) { A <- a$X; B <- cbind(1, b$X); r <- qr(B, tol = 1e-8); all(abs(qr.resid(r, A)) < 1e-6 * (1 + max(abs(A)))) && (is.null(a$random) || ncol(a$random) <= ncol(b$random)) && (is.null(a$tvc) || identical(a$tvc, b$tvc) && identical(body(a$tt), body(b$tt))) && identical(a$frailty$Cluster, b$frailty$Cluster) }; rob <- cox && any(vapply(M, function(m) !is.null(m$cluster), NA)); no <- vapply(seq_along(M)[-1], function(i) length(unique(fl[c(i - 1, i)])) > 1 || !nest(M[[i - 1]], M[[i]]), NA); vr <- any(vapply(M, function(m) if (is.null(m$random)) 0L else ncol(m$random), 0L) != (if (is.null(M[[1]]$random)) 0L else ncol(M[[1]]$random)))
  Z <- .rb(lapply(seq_along(M)[-1], function(i) { a <- M[[i - 1]]; b <- M[[i]]; q <- if (lin) a$df.residual - b$df.residual else b$npar - a$npar; if (q < 1 || no[i - 1] || rob) return(data.frame(Comparison = paste(lab[i - 1], "vs", lab[i]), Statistic = NA, df1 = NA, df2 = NA, p_value = NA)); if (lin) { s <- (a$dev - b$dev) / q / b$disp; data.frame(Comparison = paste(lab[i - 1], "vs", lab[i]), Statistic = s, df1 = q, df2 = b$df.residual, p_value = pf(s, q, b$df.residual, lower.tail = FALSE)) } else { s <- 2 * (b$loglik - a$loglik); data.frame(Comparison = paste(lab[i - 1], "vs", lab[i]), Statistic = s, df1 = q, df2 = NA, p_value = pchisq(s, q, lower.tail = FALSE)) } })); if (!lin) Z$df2 <- NULL
  .res("ob_compare", "Comparison of models", list(Models = T, Tests = ob_table(Z, if (lin) "F tests" else "Likelihood ratio tests")), c(if (rob) "No likelihood ratio test: the models have cluster-robust standard errors. Use the Wald tests in $tables$Terms.", if (any(no) && !rob) paste0("No test for ", paste(paste(lab[which(no)], "vs", lab[which(no) + 1]), collapse = ", "), ": the smaller model is not nested in the larger one, ", if (cox) "or the frailty or the time-varying effect differs (the table Frailty tests a frailty)" else "or the family or link differs", ". Compare the AIC instead."), if (vr) "The p-value for a random slope is conservative because the variance lies on the boundary of its range.", if (any(reml)) "Mixed models were refitted by maximum likelihood."), if (any(!is.na(Z$p_value))) .hyp("nested", Z$Comparison, Z$p_value, Z$Statistic, if (lin) "f" else "chi", Z$df1, if (lin) Z$df2 else NA)) }
#' @rdname compare_models
#' @export
compare_poly <- function(formula, data, degree = 3) {
  .check_formula(formula); z <- .expand(formula, data); formula <- z$formula; data <- z$data; v <- all.vars(formula[[3]]); if (length(v) != 1) .stop("Give one continuous predictor."); data <- data[complete.cases(data[all.vars(formula)]), , drop = FALSE]; if (length(unique(data[[v]])) <= degree) .stop("Too few distinct values of ", v, ".")
  M <- lapply(seq_len(degree), function(k) { f <- reformulate(c(.bq(v), if (k > 1) paste0("I(", .bq(v), "^", 2:k, ")")), formula[[2]]); environment(f) <- environment(formula); fit_lm(f, data) }); r <- compare_models(M); r$title <- paste("Polynomial regression:", .deparse1(formula[[2]]), "on", v); r$tables$Models$Model <- paste("Degree", seq_len(degree)); r$tables$Models$Adjusted_R_squared <- vapply(M, function(m) m$tables$Fit$Adjusted_R_squared, 0); r$tables$Tests$Comparison <- paste("Degree", seq_len(degree - 1), "vs", 2:degree); r$hyp$label <- r$tables$Tests$Comparison; r$notes <- NULL; r$fits <- M; r$xname <- v; class(r) <- c("ob_poly", class(r)); r }
#' @rdname compare_models
#' @export
compare_counts <- function(formula, data) {
  M <- lapply(c("poisson", "quasipoisson", "negbin"), function(f) fit_glm(formula, data, f)); nm <- c("Poisson", "Quasi-Poisson", "Negative binomial"); T <- .rb(lapply(1:3, function(i) { m <- M[[i]]; data.frame(Model = nm[i], N = nobs(m), Pearson_dispersion = m$pearson / m$df.residual, Theta = if (i == 3) m$theta else NA, LogLik = m$loglik, AIC = -2 * m$loglik + 2 * m$npar, BIC = -2 * m$loglik + log(nobs(m)) * m$npar) }))
  co <- .rb(lapply(1:3, function(i) { t <- as.data.frame(M[[i]]$tables$Coefficients); t <- t[t$Term != "(Intercept)", ]; data.frame(Model = nm[i], Term = t$Term, Ratio = t[[M[[i]]$ratio]], SE_log = t$SE, Lower = t[[paste0(M[[i]]$ratio, "_lower")]], Upper = t[[paste0(M[[i]]$ratio, "_upper")]], p_value = t$p_value) })); lr <- 2 * (M[[3]]$loglik - M[[1]]$loglik)
  p <- if (lr > 0) pchisq(lr, 1, lower.tail = FALSE) / 2 else 1; .res("ob_compare", paste("Count models:", M[[1]]$yname), list(Models = T, Tests = data.frame(Comparison = "Negative binomial vs Poisson", LR = max(lr, 0), p_value = p), Coefficients = co), "The likelihood ratio test of theta uses half the chi-squared p-value because the Poisson model lies on the boundary.", .hyp("overdisp", "Negative binomial vs Poisson", p), fits = setNames(M, nm)) }
#' Checks of a regression model
#'
#' `test_assumptions()` tests the residuals of a linear model: normality (Shapiro-Wilk), first-order autocorrelation in the order of
#' the rows (Durbin-Watson) and constant variance (Cook-Weisberg score test and the studentised Breusch-Pagan test). `test_overdispersion()`
#' checks a Poisson model, `test_fit()` the calibration of a logistic model (Hosmer-Lemeshow). `tab_vif()` gives variance inflation factors
#' and `tab_influence()` leverage, standardised residuals and Cook's distance.
#' @param fit A fitted regression model.
#' @param n Number of observations to list, ordered by Cook's distance; `Inf` for all.
#' @param groups Number of risk groups.
#' @return A result or an `ob_table`.
#' @details The Durbin-Watson test is two-sided. Its p-value is exact (Imhof's method) up to 200 observations and uses a normal approximation
#'   above. Generalised variance inflation factors follow Fox and Monette (1992); compare `GVIF^(1/(2df))` between terms.
#'   The Hosmer-Lemeshow test forms groups at the quantiles of the predicted probability and has two degrees of freedom less than groups.
#'   `tab_influence()` marks observations whose Cook's distance exceeds 4 / residual degrees of freedom.
#' @references Imhof JP (1961). *Biometrika* 48, 419-426. Cook RD, Weisberg S (1983). *Biometrika* 70, 1-10. Fox J, Monette G (1992). *JASA*
#'   87, 178-183. Cameron AC, Trivedi PK (1990). *Journal of Econometrics* 46, 347-364.
#' @examples
#' m <- fit_lm(sbp1 ~ arm + sbp0 + age, trial)
#' test_assumptions(m)
#' tab_vif(m)
#' tab_influence(m, 5)
#' test_overdispersion(fit_glm(visits ~ arm + offset(log(fu)), trial, "poisson"))
#' test_fit(fit_logistic(response ~ arm + age + stage, trial))
#' @export
test_assumptions <- function(fit) {
  if (!inherits(fit, "ob_model") || (fit$fam %||% "") != "gaussian" || !is.null(fit$random)) .stop("'fit' must come from fit_lm(), fit_anova() or fit_ancova()."); e <- fit$y - fit$fitted; n <- length(e); X <- fit$X; s <- .shapiro(e); dw <- sum(diff(e)^2) / sum(e^2); p <- .dw_p(dw, X)
  u <- e^2 / mean(e^2); f <- fit$fitted; bp <- function(Z, stud) { r <- .ols(cbind(`(Intercept)` = 1, Z), u); ss <- sum((u - mean(u))^2) - r$sse; if (stud) n * ss / sum((u - mean(u))^2) else ss / 2 }; cf <- sd(f) > 1e-10 * max(abs(f)); c1 <- if (cf) bp(cbind(f), FALSE) else NA; Z <- X[, colnames(X) != "(Intercept)", drop = FALSE]; k <- ncol(Z); c2 <- if (k) bp(Z, TRUE) else NA
  T <- data.frame(Test = c("Shapiro-Wilk", "Durbin-Watson", "Score test of constant variance", "Breusch-Pagan (studentised)"), Assumption = c("Normal residuals", "No autocorrelation", "Constant variance", "Constant variance"), Statistic = c(s[[1]], dw, c1, c2), df = c(NA, NA, 1, k), p_value = c(s[[2]], p, pchisq(c1, 1, lower.tail = FALSE), pchisq(c2, max(k, 1), lower.tail = FALSE)))
  .res("ob_assumptions", "Checks of the linear model", list(Assumptions = T), "Look at plot_residuals() as well. The Durbin-Watson test is meaningful only if the rows are in time order.", .hyp(c("normality", "autocor", "homosced", "homosced"), T$Test, T$p_value, c(NA, NA, c1, c2), c(NA, NA, "chi", "chi"), c(NA, NA, 1, k)), fit = fit) }
.dw_p <- function(d, X) {
  n <- nrow(X); A <- diag(2, n); A[1, 1] <- A[n, n] <- 1; A[abs(row(A) - col(A)) == 1] <- -1; Q <- qr.Q(qr(X))
  if (n <= 200) { M <- diag(n) - tcrossprod(Q); l <- eigen(M %*% A %*% M, symmetric = TRUE, only.values = TRUE)$values; l <- l[seq_len(n - ncol(X))] - d; f <- function(u) vapply(u, function(z) sin(sum(atan(l * z)) / 2) / (z * exp(sum(log1p(l^2 * z^2)) / 4)), 0); l <- l / max(abs(l)); I <- tryCatch(integrate(f, 0, Inf, subdivisions = 2000, rel.tol = 1e-9)$value, error = function(e) NA); if (is.finite(I)) { p <- min(max(0.5 - I / pi, 0), 1); return(2 * min(p, 1 - p)) } }
  AX <- rbind(X[1, ] - X[2, ], 2 * X[2:(n - 1), , drop = FALSE] - X[1:(n - 2), , drop = FALSE] - X[3:n, , drop = FALSE], X[n, ] - X[n - 1, ]); XI <- .sinv(crossprod(X)); B <- crossprod(X, AX) %*% XI; P <- 2 * (n - 1) - sum(diag(B)); q <- 2 * (3 * n - 4) - 2 * sum(diag(crossprod(AX) %*% XI)) + sum(B * t(B)); r <- n - ncol(X); m <- P / r; v <- 2 / (r * (r + 2)) * (q - P * m); 2 * pnorm(-abs((d - m) / sqrt(v))) }
#' @rdname test_assumptions
#' @export
test_overdispersion <- function(fit) {
  if (!inherits(fit, "ob_glm") || !fit$fam %in% c("poisson", "quasipoisson")) .stop("'fit' must be a Poisson model."); m <- fit$fitted; y <- fit$y; x <- fit$pearson; z <- ((y - m)^2 - y) / m; b <- sum(z * m) / sum(m^2); s2 <- sum((z - b * m)^2) / (length(y) - 1); t2 <- b / sqrt(s2 / sum(m^2)); a1 <- mean(z); t1 <- a1 / (sd(z) / sqrt(length(z)))
  T <- data.frame(Test = c("Pearson chi-squared", "Cameron-Trivedi, NB1", "Cameron-Trivedi, NB2"), Alternative = c("Lack of fit", "Var = mu + a mu", "Var = mu + a mu^2"), Estimate = c(x / fit$df.residual, a1, b), Statistic = c(x, t1, t2), df = c(fit$df.residual, length(y) - 1, length(y) - 1), p_value = c(pchisq(x, fit$df.residual, lower.tail = FALSE), pnorm(c(t1, t2), lower.tail = FALSE)))
  .res("ob_overdisp", "Tests of overdispersion", list(Overdispersion = T), "Estimate: Pearson dispersion (1 if the Poisson model holds) and the coefficient a (0 if it holds). One-sided tests.", .hyp("overdisp", T$Test, T$p_value, T$Statistic, c("chi", NA, NA), T$df)) }
#' @rdname test_assumptions
#' @export
test_fit <- function(fit, groups = 10) {
  if (!inherits(fit, "ob_glm") || fit$fam != "binomial") .stop("'fit' must be a logistic model."); C <- .calib(fit$fitted, fit$y, groups); g <- nrow(C); if (g < 3) .stop("Too few distinct risk groups."); X <- sum((C$Observed_events - C$Expected_events)^2 / (C$Expected_events * (1 - C$Expected_events / C$N))); p <- pchisq(X, g - 2, lower.tail = FALSE)
  .res("ob_hl", "Hosmer-Lemeshow test", list(Test = data.frame(Test = "Hosmer-Lemeshow", Statistic = X, df = g - 2, p_value = p), Groups = C), "The result depends on the number of groups; plot_calibration() is more informative.", .hyp("gof", "Hosmer-Lemeshow", p, X, "chi", g - 2)) }
.calib <- function(p, y, groups) { b <- unique(quantile(p, seq(0, 1, length.out = groups + 1), names = FALSE)); if (length(b) < 3) .stop("Too few distinct predicted probabilities."); g <- cut(p, b, include.lowest = TRUE, labels = FALSE); n <- tabulate(g, length(b) - 1); o <- as.vector(rowsum(y, factor(g, seq_len(length(b) - 1)))); e <- as.vector(rowsum(p, factor(g, seq_len(length(b) - 1)))); ci <- .exact_ci(o, n); data.frame(Group = seq_along(n), N = n, Predicted = e / n, Observed = o / n, Lower = ci[, 1], Upper = ci[, 2], Observed_events = o, Expected_events = e) }
#' @rdname test_assumptions
#' @export
tab_vif <- function(fit) {
  .need_class(fit, "ob_model", "a regression function"); X <- fit$X; a <- fit$assign; k <- colnames(X) != "(Intercept)"; if (length(unique(a[k])) < 2) .stop("At least two terms are needed."); R <- if (!is.null(fit$fam)) { V <- fit$vcov[k, k, drop = FALSE]; V / tcrossprod(sqrt(diag(V))) } else { V <- fit$vcov; V / tcrossprod(sqrt(diag(V))) }; a <- a[k]; D <- det(R)
  o <- .rb(lapply(unique(a), function(j) { i <- a == j; g <- det(R[i, i, drop = FALSE]) * det(R[!i, !i, drop = FALSE]) / D; data.frame(Term = fit$labels[j], GVIF = g, df = sum(i), Adjusted = g^(1 / (2 * sum(i)))) })); ob_table(o, "Variance inflation factors", "GVIF equals the ordinary VIF for terms with one degree of freedom. Adjusted: GVIF^(1/(2 df)).") }
#' @rdname test_assumptions
#' @export
tab_influence <- function(fit, n = 10) {
  if (!inherits(fit, "ob_model") || is.null(fit[["h"]]) || is.null(fit$fam)) .stop("'fit' must come from fit_lm(), fit_glm() or fit_logistic()."); pr <- residuals(fit, "pearson"); h <- fit[["h"]]; p <- ncol(fit$X); ck <- ifelse(1 - h < 1e-10, NaN, pr^2 * h / (fit$disp * (1 - h)^2 * p)); o <- data.frame(Row = fit$rows, Observed = fit$y, Fitted = fit$fitted, Residual = fit$y - fit$fitted, Standardized = residuals(fit, "standardized"), Leverage = h, Cook = ck); o$Flag <- ifelse(!is.na(ck) & ck > 4 / fit$df.residual, "*", ""); o <- o[order(-ck), ]; if (is.finite(n)) o <- head(o, n); ob_table(o, "Influential observations", "Row: row of the data. *: Cook's distance above 4 / residual df.") }

#' Table of model estimates
#'
#' `tab_model()` formats the coefficients of any fitted model, with one row per factor level and the reference category. `tab_unimulti()` puts the
#' estimates of single-predictor models next to those of the full model, using the same observations.
#' @param fit A fitted model.
#' @param labels Named vector of variable labels.
#' @param digits Decimal places.
#' @param exponentiate Show ratios instead of coefficients? By default for models with a ratio measure.
#' @param intercept Show the intercept?
#' @return An `ob_table`; `as.data.frame()` gives the numbers.
#' @examples
#' m <- fit_logistic(response ~ arm + age + stage, trial, event = "Yes")
#' tab_model(m, labels = c(arm = "Treatment", age = "Age (years)", stage = "Stage"))
#' tab_unimulti(m)
#' @export
tab_model <- function(fit, labels = NULL, digits = 2, exponentiate = NULL, intercept = FALSE) {
  if (inherits(fit, "ob_pool")) { m <- fit$first; m$tables$Coefficients <- fit$tables$Coefficients; m$conf.level <- fit$conf.level; fit <- m }
  .need_class(fit, "ob_model", "a fit_*() function"); if (!length(fit$labels) && !intercept) .stop("The model has no covariates."); co <- as.data.frame(fit$tables$Coefficients); ra <- fit$ratio; ex <- exponentiate %||% !is.null(ra); nm <- if (ex) ra %||% "exp(b)" else "Estimate"; w <- .model_rows(fit, co); g <- if (ex) exp else identity
  if (intercept && "(Intercept)" %in% co$Term) { i <- which(co$Term == "(Intercept)"); w <- rbind(data.frame(variable = "(Intercept)", level = "", ref = FALSE, est = co$Estimate[i], lo = co$Lower[i], hi = co$Upper[i], p = co$p_value[i]), w) }
  num <- data.frame(Variable = w$variable, Level = w$level, Estimate = ifelse(w$ref, if (ex) 1 else 0, g(w$est)), Lower = g(w$lo), Upper = g(w$hi), p_value = w$p, Reference = w$ref); names(num)[3] <- if (ex) make.names(nm) else "Estimate"; first <- !duplicated(w$variable)
  ds <- data.frame(Variable = ifelse(first, .lab(w$variable, labels), ""), Level = w$level, x = ifelse(w$ref, "Reference", .ci(num[[3]], num$Lower, num$Upper, digits)), p = .pval(w$p), check.names = FALSE); names(ds)[3:4] <- c(paste0(nm, " (", .pct(fit$conf.level), " CI)"), "p value"); if (all(ds$Level == "")) ds$Level <- NULL
  ob_table(num, fit$title, .abbr(nm), ds) }
.abbr <- function(n) { a <- c(OR = "OR, odds ratio.", RR = "RR, risk ratio.", IRR = "IRR, incidence rate ratio.", HR = "HR, hazard ratio.", SHR = "SHR, subdistribution hazard ratio.", TR = "TR, time ratio."); if (n %in% names(a)) a[[n]] }
.model_rows <- function(fit, co) { r <- .term_rows(fit); if (is.null(r)) return(NULL); nm <- colnames(fit$X)[r$coef]; i <- match(nm, co$Term); data.frame(variable = .bt(r$variable), level = r$level, ref = r$ref, est = co$Estimate[i], lo = co$Lower[i], hi = co$Upper[i], p = co$p_value[i]) }
#' @rdname tab_model
#' @export
tab_unimulti <- function(fit, labels = NULL, digits = 2) {
  if (!inherits(fit, c("ob_lm", "ob_glm", "ob_cox", "ob_aft"))) .stop("'fit' must come from fit_lm(), fit_logistic(), fit_glm(), fit_cox() or fit_aft()."); tl <- fit$labels[!grepl(":", fit$labels, fixed = TRUE)]; if (length(tl) < length(fit$labels)) .stop("Models with interactions are not supported."); if (is.null(fit$refit1)) .stop("Not available for Cox models with 'cluster', 'frailty' or 'tvc'."); a <- tab_model(fit, labels, digits); an <- as.data.frame(a); u <- .rb(lapply(tl, function(t) as.data.frame(tab_model(fit$refit1(t), labels, digits))))
  key <- c(3:6); num <- data.frame(an[1:2], uni = u[key], multi = an[key], Reference = an$Reference); names(num) <- c("Variable", "Level", paste0("uni_", c("est", "lower", "upper", "p")), paste0("multi_", c("est", "lower", "upper", "p")), "Reference"); f <- function(z) ifelse(z$Reference, "Reference", .ci(z[[3]], z$Lower, z$Upper, digits)); first <- !duplicated(an$Variable); nm <- sub("Estimate", "b", names(an)[3]); q <- paste0(" ", nm, " (", .pct(fit$conf.level), " CI)")
  ds <- data.frame(ifelse(first, .lab(an$Variable, labels), ""), an$Level, f(u), .pval(u$p_value), f(an), .pval(an$p_value)); names(ds) <- c("Variable", "Level", paste0("Crude", q), "p", paste0("Adjusted", q), "p "); ob_table(num, paste("Crude and adjusted estimates:", fit$yname), c("All models use the same complete observations.", .abbr(nm)), ds) }
#' Classification performance of a logistic model
#'
#' @param fit A logistic model from [fit_logistic()].
#' @param cutoff Predicted probability from which an observation is classified as an event.
#' @return A result with the confusion matrix and the accuracy measures.
#' @details The measures are computed on the data used for fitting and are therefore optimistic.
#' @examples
#' m <- fit_logistic(response ~ arm + age + stage, trial, event = "Yes")
#' tab_classification(m, cutoff = 0.4)
#' @export
tab_classification <- function(fit, cutoff = 0.5) { if (!inherits(fit, "ob_glm") || fit$fam != "binomial") .stop("'fit' must be a logistic model."); if (cutoff < 0 || cutoff > 1) .stop("'cutoff' must be between 0 and 1."); C <- .confusion(fit$y, fit$fitted >= cutoff, fit$conf.level); A <- .auc(fit$fitted, fit$y, fit$conf.level); .res("ob_class", paste("Classification at a cut-off of", cutoff), list(`Confusion matrix` = C$table, Metrics = rbind(C$metrics, data.frame(Metric = "AUC", Estimate = A[[1]], Lower = A[[3]], Upper = A[[4]]))), "Apparent performance in the data used for fitting.", cells = C$cells, main = "Metrics") }
#' Predictions for chosen covariate values
#'
#' Predicted means, probabilities or rates with confidence intervals. Covariates that are not given are set to their median (variables with
#' two values to the lower one) or, for factors, to the reference level. A variable that occurs only in the offset is set to 1.
#' @param fit A fitted regression model.
#' @param at Named list with values of some covariates; all combinations are used. A data frame gives the rows directly.
#' @param interval `"confidence"` or, for linear regression, `"prediction"`.
#' @param conf.level Confidence level.
#' @return An `ob_table`.
#' @examples
#' m <- fit_logistic(response ~ arm + age + stage, trial, event = "Yes")
#' tab_predict(m, at = list(arm = c("Placebo", "High"), age = c(50, 70)))
#' @export
tab_predict <- function(fit, at = list(), interval = c("confidence", "prediction"), conf.level = 0.95) { interval <- match.arg(interval); .need_class(fit, "ob_model", "a regression function"); nd <- .profile(fit, at); p <- predict(fit, nd, interval = interval, conf.level = conf.level); ob_table(cbind(nd, p), paste("Predicted", if ((fit$fam %||% "") == "binomial") "probabilities" else "values"), if (!is.null(fit$offset)) "Exposure in the offset is 1 unless given in 'at'.") }
.profile <- function(fit, at = list()) {
  av <- all.vars(delete.response(fit$terms)); bad <- setdiff(names(at), av); if (length(bad)) .stop("Not in the model: ", paste(bad, collapse = ", ")); ofv <- if (!is.null(fit$offset)) setdiff(av, unlist(lapply(fit$labels, function(l) all.vars(str2lang(l)))))
  df <- function(k) { z <- fit$data[[k]]; if (k %in% ofv) 1 else if (.is_cat(z)) fit$xlevels[[k]][1] %||% levels(factor(z))[1] else if (length(unique(na.omit(z))) == 2) min(z, na.rm = TRUE) else median(z, na.rm = TRUE) }
  if (is.data.frame(at)) { for (k in setdiff(av, names(at))) at[[k]] <- df(k); return(at[av]) }; g <- lapply(setNames(av, av), function(k) { v <- at[[k]] %||% df(k); if (is.factor(v)) as.character(v) else v }); do.call(expand.grid, c(g, list(stringsAsFactors = FALSE, KEEP.OUT.ATTRS = FALSE))) }
