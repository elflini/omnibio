.adjust_methods <- c("holm", "tukey", "bonferroni", "sidak", "hochberg", "BH", "none")
#' Analysis of variance and covariance
#'
#' `fit_anova()` fits one-way and factorial designs, `fit_ancova()` a group comparison adjusted for continuous covariates. Tests of
#' factorial designs use Type III sums of squares. `fit_anova()` treats numeric variables with up to 20 distinct values as factors.
#'
#' For one factor the Welch test, which does not assume equal variances, is added. For two factors joined by `*` the interaction is tested; with
#' `+` the model contains main effects only. In `fit_ancova()` the covariates are centred at their mean and the table `Slopes` tests whether
#' the regression slopes differ between the groups; `slopes = "separate"` keeps the interaction in the model.
#' @param formula `outcome ~ factor`, `outcome ~ cut(x, 3)`, `outcome ~ A * B`, or for `fit_ancova()` `outcome ~ group + covariate`.
#' @param data A data frame.
#' @param conf.level Confidence level.
#' @param slopes `"common"` or `"separate"` regression slopes.
#' @return A fitted model with the tables `Summary`, `ANOVA`, `Effect size`, `Normality`, `Variance` and others. Continue with
#'   [tab_posthoc()], [tab_emmeans()], [test_simple()] and [plot_means()].
#' @examples
#' a <- fit_anova(change ~ arm, trial)
#' a
#' tab_posthoc(a, "arm", adjust = "tukey")
#' b <- fit_anova(change ~ arm * sex, trial)
#' b
#' plot_means(b)
#' fit_ancova(sbp1 ~ arm + sbp0, trial)
#' @export
fit_anova <- function(formula, data, conf.level = 0.95) {
  .need_level(conf.level); .check_formula(formula); .no_offset(formula); z <- .expand(formula, data); formula <- z$formula; data <- z$data; v <- all.vars(formula[[3]]); if (!length(v)) .stop("Give at least one factor."); .has(data, all.vars(formula)); for (k in v) if (!is.factor(data[[k]])) { if (is.numeric(data[[k]]) && length(unique(na.omit(data[[k]]))) > 20) .stop("'", k, "' has more than 20 distinct values. Use fit_ancova() or fit_lm() for continuous predictors."); data[[k]] <- factor(data[[k]]) }
  d <- .design(formula, data, "contr.sum"); if (!is.numeric(d$y)) .stop("The outcome must be numeric."); f <- .fit_family(d$X, as.numeric(d$y), "gaussian", "identity"); if (f$df < 1 || f$dev < 1e-12 * sum(d$y^2)) .stop("There is no residual variation."); m <- .wrap_model(d, f, match.call(), conf.level, "ob_anova", "gaussian", "identity"); g <- if (length(v) == 1) d$mf[[v]] else interaction(d$mf[v], sep = ":", lex.order = TRUE, drop = TRUE)
  if (length(v) == 1 && min(table(g)) < 2) .stop("Each group needs at least two observations."); ty <- .type3(m, d$labels); sst <- sum((m$y - mean(m$y))^2); n <- length(m$y); one <- length(v) == 1; nt <- if (one) .norm_tab(m$y, g) else NULL; rn <- .norm_tab(f$resid %||% (m$y - m$fitted), factor(rep("Residuals", n)))
  su <- if (one) list(Summary = .group_summary(m$y, g, conf.level, v)) else c(setNames(lapply(v, function(k) .group_summary(m$y, d$mf[[k]], conf.level, k)), paste("Summary:", v)), list(`Cell means` = .group_summary(m$y, g, conf.level, paste(v, collapse = ":"))))
  A <- rbind(ty[c("Source", "SS", "df", "MS", "F", "p_value")], data.frame(Source = c("Residual", if (one) "Total"), SS = c(f$dev, if (one) sst), df = c(f$df, if (one) n - 1), MS = c(m$disp, if (one) NA), F = NA, p_value = NA)); w <- if (one) .welch_f(m$y, g)
  es <- data.frame(Source = ty$Source, Eta2 = ty$SS / sst, Partial_eta2 = ty$SS / (ty$SS + f$dev), Omega2 = (ty$SS - ty$df * m$disp) / (sst + m$disp), Cohen_f = sqrt(ty$SS / f$dev)); if (!one) es <- es[c(1, 3, 5)]; cell <- min(table(g)) > 1; vt <- if (cell) .var_tab(m$y, g)
  tb <- c(su, list(ANOVA = ob_table(A, if (one) "ANOVA" else "ANOVA (Type III)"), Welch = if (one) data.frame(Test = "Welch ANOVA", F = w$F, df1 = w$df1, df2 = w$df2, p_value = w$p), `Effect size` = es, Fit = data.frame(N = n, R_squared = 1 - f$dev / sst, Residual_SD = m$sigma, AIC = -2 * f$ll + 2 * f$npar, BIC = -2 * f$ll + log(n) * f$npar), Normality = rbind(nt, rn), Variance = vt))
  hy <- rbind(.hyp(ifelse(grepl(":", ty$Source, fixed = TRUE), "aov_int", if (one) "aov_one" else "aov_main"), ty$Source, ty$p_value, ty$F, "f", ty$df, f$df), if (one) .hyp("aov_one", "Welch ANOVA", w$p, w$F, "f", w$df1, w$df2), .hyp("normality", rn$Group, rn$p_value), if (cell) .hyp("variance", vt$Test[1], vt$p_value[1], vt$Statistic[1], "f", vt$df1[1], vt$df2[1]))
  m$factors <- v; m$g <- g; .with(m, class = c("ob_anova", "ob_model"), title = paste("Analysis of variance:", m$yname, "by", paste(v, collapse = ", ")), tables = tb, notes = c(if (!one && any(ty$p_value[grepl(":", ty$Source)] < 0.05)) "The interaction is significant: interpret simple effects, see test_simple().", .left_out(d)), hyp = hy, show = setdiff(names(tb), c("Normality", "Variance", "Fit", if (!one) names(su)[seq_along(v)])), main = "ANOVA")
}
.type3 <- function(m, labels) .rb(lapply(seq_along(labels), function(k) { j <- m$assign == k; q <- sum(j); r <- .ols(m$X[, !j, drop = FALSE], m$y)$sse; s <- max(r - m$dev, 0); F <- s / q / m$disp; data.frame(Source = labels[k], SS = s, df = q, MS = s / q, F = F, df2 = m$df.residual, p_value = pf(F, q, m$df.residual, lower.tail = FALSE)) }))
#' @rdname fit_anova
#' @export
fit_ancova <- function(formula, data, slopes = c("common", "separate"), conf.level = 0.95) {
  slopes <- match.arg(slopes); .need_level(conf.level); .check_formula(formula); .no_offset(formula); data <- .df(data); .has(data, all.vars(formula)); v <- attr(terms(formula), "term.labels"); if (any(grepl(":", v, fixed = TRUE))) .stop("Give main effects only; use slopes = \"separate\" for the interaction."); fc <- v[vapply(.bt(v), function(k) k %in% names(data) && .is_cat(data[[k]]), NA)]; cv <- setdiff(v, fc); fc <- .bt(fc)
  if (!length(fc) || !length(cv)) .stop("Give at least one factor and one continuous covariate, e.g. post ~ group + baseline."); g <- fc[1]; ok <- complete.cases(data[all.vars(formula)]); dc <- data[ok, , drop = FALSE]; mns <- list(); cn <- character()
  for (k in cv) { z <- eval(str2lang(k), dc, environment(formula)); if (!is.numeric(z)) .stop("'", k, "' must be numeric."); mns[[k]] <- mean(z); nm <- paste0(make.names(k), "_c"); dc[[nm]] <- z - mean(z); cn <- c(cn, nm) }
  mk <- function(rhs) { f <- reformulate(rhs, formula[[2]]); environment(f) <- environment(formula); f }; base <- c(.bq(fc), cn); full <- c(base, paste0(.bq(g), ":", cn)); ft <- function(r) { d <- .design(mk(r), dc, "contr.sum"); .wrap_model(d, .fit_family(d$X, as.numeric(d$y), "gaussian", "identity"), NULL, conf.level, "", "gaussian", "identity") }; m0 <- ft(base); m1 <- ft(full)
  q <- m0$df.residual - m1$df.residual; Fs <- (m0$dev - m1$dev) / q / m1$disp; sl <- data.frame(Term = paste0(g, " x ", paste(cv, collapse = " + ")), F = Fs, df1 = q, df2 = m1$df.residual, p_value = pf(Fs, q, m1$df.residual, lower.tail = FALSE)); m <- if (slopes == "common") m0 else m1; ty <- .type3(m, m$labels); nice <- function(s) { for (i in seq_along(cn)) s <- gsub(cn[i], cv[i], s, fixed = TRUE); .bt(s) }; ty$Source <- nice(ty$Source); m$call <- match.call(); G <- m$data[[g]]; G <- .fac(G); res <- m$y - m$fitted
  A <- rbind(ty[c("Source", "SS", "df", "MS", "F", "p_value")], data.frame(Source = "Residual", SS = m$dev, df = m$df.residual, MS = m$disp, F = NA, p_value = NA)); m$group <- g; m$covariates <- cv; m$centers <- mns; m$cnames <- cn; em <- .emm(m, g, conf.level = conf.level); vt <- .var_tab(res, G); nt <- .norm_tab(res, factor(rep("Residuals", length(res))))
  tr <- .wrap_model(.design(mk(if (slopes == "common") base else full), dc), .fit_family(.design(mk(if (slopes == "common") base else full), dc)$X, m$y, "gaussian", "identity"), NULL, conf.level, "", "gaussian", "identity"); co <- .coef_tab(tr$coefficients, sqrt(diag(tr$vcov)), tr$tdf, conf.level); co$Term <- nice(co$Term)
  tb <- list(`Observed means` = .group_summary(m$y, G, conf.level, g)[1:7], ANOVA = ob_table(A, "ANCOVA (Type III)"), `Adjusted means` = em$table, Slopes = ob_table(sl, "Homogeneity of slopes"), Coefficients = co, `Effect size` = data.frame(Source = ty$Source, Partial_eta2 = ty$SS / (ty$SS + m$dev)), Normality = nt, Variance = vt)
  .with(m, class = c("ob_ancova", "ob_anova", "ob_model"), title = paste("Analysis of covariance:", .deparse1(formula[[2]]), "by", g), tables = tb, notes = c(paste0("Adjusted means at the mean of the covariates (", paste(cv, "=", vapply(mns, function(z) .num(z, 2), ""), collapse = ", "), ")."), if (sl$p_value < 0.05 && slopes == "common") "The slopes differ between groups (p < 0.05); consider slopes = \"separate\".", if (sum(!ok)) paste(sum(!ok), "rows with missing values were left out.")), hyp = rbind(.hyp(ifelse(ty$Source %in% fc, "ancova_group", "coef"), ty$Source, ty$p_value, ty$F, "f", ty$df, m$df.residual), .hyp("slopes", sl$Term, sl$p_value, sl$F, "f", sl$df1, sl$df2), .hyp("normality", "Residuals", nt$p_value), .hyp("variance", vt$Test[1], vt$p_value[1], vt$Statistic[1], "f", vt$df1[1], vt$df2[1])), show = setdiff(names(tb), c("Normality", "Variance", "Coefficients", "Effect size")), main = "ANOVA", factors = fc)
}

# ---- estimated marginal means -----------------------------------------------------------------------------------------------------------
# Linear functions of the coefficients that give equally weighted means over a reference grid.
.emm_L <- function(fit, specs, by = NULL, at = list()) {
  xl <- fit$xlevels; all <- c(specs, by); bad <- setdiff(all, names(xl)); if (length(bad)) .stop("Not a factor of the model: ", paste(bad, collapse = ", "), "."); tt <- delete.response(fit$terms); av <- all.vars(tt); nv <- setdiff(av, names(xl)); bad <- setdiff(names(at), av); if (length(bad)) .stop("Not in the model: ", paste(bad, collapse = ", "))
  gr <- c(xl[intersect(names(xl), av)], lapply(setNames(nv, nv), function(k) at[[k]] %||% { z <- fit$data[[k]]; if (.is_cat(z)) levels(factor(z)) else mean(z, na.rm = TRUE) })); for (k in intersect(names(at), names(xl))) gr[[k]] <- as.character(at[[k]])
  G <- do.call(expand.grid, c(gr, list(stringsAsFactors = FALSE, KEEP.OUT.ATTRS = FALSE))); offv <- if (!is.null(fit$offset)) setdiff(all.vars(tt), all.vars(reformulate(if (length(fit$labels)) fit$labels else "1"))); for (k in offv) if (is.null(at[[k]])) G[[k]] <- 1
  z <- .newX(fit, G); key <- do.call(paste, c(G[all], sep = "\r")); u <- unique(key); L <- rowsum(z$X, factor(key, u)) / as.vector(table(factor(key, u))); lv <- G[match(u, key), all, drop = FALSE]; rownames(L) <- NULL; o <- if (is.null(z$offset)) rep(0, nrow(L)) else tapply(z$offset, factor(key, u), mean); list(L = L, lv = lv, off = as.vector(o)) }
.df_L <- function(fit, L) if (!is.null(fit$satt)) vapply(seq_len(nrow(L)), function(i) fit$satt(L[i, ]), 0) else rep(fit$tdf %||% Inf, nrow(L))
.emm <- function(fit, specs, by = NULL, at = list(), conf.level = 0.95) {
  e <- .emm_L(fit, specs, by, at); est <- as.vector(e$L %*% fit$coefficients) + e$off; se <- sqrt(rowSums((e$L %*% fit$vcov) * e$L)); df <- .df_L(fit, e$L); q <- qt((1 + conf.level) / 2, df) * se; o <- cbind(e$lv, Estimate = est, SE = se, df = df, Lower = est - q, Upper = est + q); if (all(is.infinite(df))) o$df <- NULL
  lk <- fit$link %||% "identity"; if (lk != "identity") { inv <- .links[[lk]]$inv; r <- cbind(inv(o$Lower), inv(o$Upper)); o$Response <- inv(est); o$Response_lower <- pmin(r[, 1], r[, 2]); o$Response_upper <- pmax(r[, 1], r[, 2]) }; list(table = ob_table(o, "Estimated marginal means"), e = e, est = est) }
#' Estimated marginal means and multiple comparisons
#'
#' `tab_emmeans()` gives model-based means for the levels of a factor, `tab_posthoc()` all pairwise differences between them and
#' `test_simple()` the overall test of one factor within each level of another. They accept ANOVA, ANCOVA, linear, logistic, generalized
#' linear, mixed and GEE models.
#'
#' Other factors are averaged with equal weights and continuous covariates are set to their mean, or to the values in `at`. For models with a
#' logit or log link differences are reported on the link scale together with the ratio. Confidence intervals of `tab_posthoc()` are not
#' adjusted unless `adjust` is `"tukey"`, `"bonferroni"` or `"sidak"`. `method = "welch"` compares observed group means of a one-way design
#' without assuming equal variances; with `adjust = "tukey"` this is the Games-Howell procedure.
#' @param fit A fitted model.
#' @param specs Name of the factor whose means are wanted (several names give their combinations).
#' @param by Factor within whose levels the means are compared.
#' @param at Named list of values for covariates or factor levels.
#' @param adjust `"holm"`, `"tukey"`, `"bonferroni"`, `"sidak"`, `"hochberg"`, `"BH"` or `"none"`; applied within each level of `by`.
#' @param method `"pooled"` uses the model variance; see Details for `"welch"`.
#' @param conf.level Confidence level.
#' @return An `ob_table`; `test_simple()` returns a result.
#' @references Searle SR, Speed FM, Milliken GA (1980). *The American Statistician* 34, 216-221. Games PA, Howell JF (1976). *Journal of
#'   Educational Statistics* 1, 113-125.
#' @examples
#' b <- fit_anova(change ~ arm * sex, trial)
#' tab_emmeans(b, "arm")
#' tab_posthoc(b, "arm", by = "sex", adjust = "tukey")
#' test_simple(b, "arm", by = "sex")
#' m <- fit_logistic(response ~ arm + age, trial, event = "Yes")
#' tab_posthoc(m, "arm")
#' @export
tab_emmeans <- function(fit, specs, by = NULL, at = list(), conf.level = 0.95) { .need_class(fit, "ob_model", "a fit_*() function"); if (is.null(fit$X) || is.null(fit$xlevels)) .stop("Not available for this model."); .emm(fit, .vars(specs), .vars(by), at, conf.level)$table }
#' @rdname tab_emmeans
#' @export
tab_posthoc <- function(fit, specs, by = NULL, at = list(), adjust = .adjust_methods, method = c("pooled", "welch"), conf.level = 0.95) {
  .need_class(fit, "ob_model", "a fit_*() function"); adjust <- match.arg(adjust); method <- match.arg(method); specs <- .vars(specs); by <- .vars(by); if (is.null(fit$xlevels)) .stop("Not available for this model.")
  if (method == "welch") { if (length(by) || length(fit$labels) != 1 || !inherits(fit, "ob_anova")) .stop("method = \"welch\" is available for one-way ANOVA."); g <- fit$g; s <- split(fit$y, g); lv <- levels(g)
    o <- .rb(combn(length(s), 2, function(i) { a <- s[[i[1]]]; b <- s[[i[2]]]; v <- c(var(a) / length(a), var(b) / length(b)); data.frame(Contrast = paste(lv[i], collapse = " - "), Estimate = mean(a) - mean(b), SE = sqrt(sum(v)), df = sum(v)^2 / (v[1]^2 / (length(a) - 1) + v[2]^2 / (length(b) - 1))) }, simplify = FALSE)); return(.pair_table(o, adjust, conf.level, length(s), NULL, "Welch variances")) }
  e <- .emm_L(fit, specs, by, at); lab <- do.call(paste, c(e$lv[specs], sep = " ")); bk <- if (length(by)) do.call(paste, c(e$lv[by], sep = " ")) else rep("", length(lab)); ra <- if ((fit$link %||% "") %in% c("logit", "log")) fit$ratio %||% "Ratio"
  .pair_join(lapply(unique(bk), function(k) { ix <- which(bk == k); if (length(ix) < 2) .stop("At least two levels are needed."); P <- combn(ix, 2); L <- e$L[P[1, ], , drop = FALSE] - e$L[P[2, ], , drop = FALSE]; o <- data.frame(Contrast = paste(lab[P[1, ]], "-", lab[P[2, ]]), Estimate = as.vector(L %*% fit$coefficients) + e$off[P[1, ]] - e$off[P[2, ]], SE = sqrt(rowSums((L %*% fit$vcov) * L)), df = .df_L(fit, L)); if (length(by)) o <- cbind(setNames(data.frame(k), paste(by, collapse = " ")), o); .pair_table(o, adjust, conf.level, length(ix), ra) }))
}
.pair_join <- function(l) { o <- l[[1]]; if (length(l) > 1) { a <- attributes(o); o <- structure(ob_table(do.call(rbind, lapply(l, as.data.frame)), a$title, a$notes), conf.level = a$conf.level) }; o }
.pair_table <- function(o, adjust, level, k, ratio = NULL, extra = NULL) {
  t <- o$Estimate / o$SE; n <- nrow(o); p <- 2 * pt(-abs(t), o$df); pa <- switch(adjust, tukey = ptukey(abs(t) * sqrt(2), k, o$df, lower.tail = FALSE), sidak = 1 - (1 - p)^n, none = p, p.adjust(p, adjust)); a <- 1 - level; q <- switch(adjust, tukey = qtukey(level, k, o$df) / sqrt(2), bonferroni = qt(1 - a / (2 * n), o$df), sidak = qt((1 + level^(1 / n)) / 2, o$df), qt(1 - a / 2, o$df))
  o$Lower <- o$Estimate - q * o$SE; o$Upper <- o$Estimate + q * o$SE; o[[if (all(is.infinite(o$df))) "z" else "t"]] <- t; if (all(is.infinite(o$df))) o$df <- NULL; if (!is.null(ratio)) { o[[ratio]] <- exp(o$Estimate); o[[paste0(ratio, "_lower")]] <- exp(o$Lower); o[[paste0(ratio, "_upper")]] <- exp(o$Upper) }; o$p_value <- p; o$p_adjusted <- pa
  structure(ob_table(o, "Pairwise comparisons", paste0("p_adjusted: ", adjust, if (adjust %in% c("tukey", "bonferroni", "sidak")) "; the intervals are adjusted too" else "; the intervals are not adjusted", if (!is.null(extra)) paste0(". ", extra), ".")), conf.level = level) }
#' @rdname tab_emmeans
#' @param separate For linear designs: fit each stratum on its own, with its own residual variance?
#' @export
test_simple <- function(fit, specs, by, separate = FALSE, adjust = "holm", at = list()) {
  .need_class(fit, "ob_model", "a fit_*() function"); adjust <- match.arg(adjust, setdiff(.adjust_methods, c("tukey", "sidak"))); specs <- .vars(specs); by <- .vars(by); if (length(specs) != 1 || length(by) != 1 || specs == by) .stop("Give one factor in 'specs' and another one in 'by'.")
  if (separate) { if ((fit$fam %||% "") != "gaussian") .stop("separate = TRUE is available for linear models."); b <- .fac(fit$data[[by]]); g <- .fac(fit$data[[specs]]); o <- .rb(lapply(levels(b), function(k) { i <- b == k; h <- droplevels(g[i]); if (nlevels(h) < 2 || min(table(h)) < 2) .stop("Too few observations in ", by, " = ", k, "."); a <- .aov1(fit$y[i], h); data.frame(Stratum = k, N = sum(i), F = a$F, df1 = a$df1, df2 = a$df2, p_value = a$p) })) }
  else { e <- .emm_L(fit, specs, by, at); o <- .rb(lapply(unique(e$lv[[by]]), function(k) { L <- e$L[e$lv[[by]] == k, , drop = FALSE]; L <- sweep(L[-1, , drop = FALSE], 2, L[1, ]); w <- .wald_L(fit, L); data.frame(Stratum = k, F = w$F, df1 = w$df1, df2 = w$df2, p_value = w$p) })) }
  o$p_adjusted <- p.adjust(o$p_value, adjust); names(o)[1] <- by; .res("ob_simple", paste("Simple effects of", specs, "within", by), list(`Simple effects` = ob_table(o, paste("Effect of", specs, "at each level of", by), paste0("p_adjusted: ", adjust, ". ", if (separate) "Each stratum has its own residual variance." else "Based on the variance of the fitted model."))), "A significant effect in one stratum only does not prove an interaction; look at the interaction test.", .hyp("aov_main", paste0(specs, " | ", by, " = ", o[[1]]), o$p_adjusted, o$F, "f", o$df1, o$df2)) }
# Wald F (or chi-squared / q) test of L b = 0.
.wald_L <- function(fit, L) { L <- as.matrix(L); if (!is.null(fit$satt_F)) return(fit$satt_F(L)); b <- L %*% fit$coefficients; V <- L %*% fit$vcov %*% t(L); q <- qr(V)$rank; F <- as.vector(crossprod(b, .sinv(V, "The contrast") %*% b)) / q; d <- fit$tdf %||% Inf; list(F = F, df1 = q, df2 = d, p = pf(F, q, d, lower.tail = FALSE)) }
