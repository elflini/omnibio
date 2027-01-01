# ---- normality and equal variances ----------------------------------------------------------------------------------------------
# Shapiro-Wilk W and p-value, algorithm AS R94 (Royston 1995), for complete samples.
.shapiro <- function(x) {
  x <- sort(x[is.finite(x)]); n <- length(x); if (n < 3 || n > 5000 || x[n] - x[1] < 1e-19) return(c(W = NA_real_, p = NA_real_)); poly <- function(cc, z) sum(cc * z^(seq_along(cc) - 1)); n2 <- n %/% 2
  if (n == 3) a <- sqrt(0.5) else { m <- qnorm((seq_len(n2) - 0.375) / (n + 0.25)); s2 <- 2 * sum(m^2); rs <- 1 / sqrt(n); a1 <- poly(c(0, .221157, -.147981, -2.07119, 4.434685, -2.706056), rs) - m[1] / sqrt(s2)
    if (n > 5) { a2 <- -m[2] / sqrt(s2) + poly(c(0, .042981, -.293762, -1.752461, 5.682633, -3.582633), rs); f <- sqrt((s2 - 2 * m[1]^2 - 2 * m[2]^2) / (1 - 2 * a1^2 - 2 * a2^2)); a <- c(a1, a2, -m[-(1:2)] / f) } else { f <- sqrt((s2 - 2 * m[1]^2) / (1 - 2 * a1^2)); a <- c(a1, -m[-1] / f) } }
  W <- min(sum(a * (rev(x)[seq_len(n2)] - x[seq_len(n2)]))^2 / sum((x - mean(x))^2), 1)
  if (n == 3) return(c(W = W, p = max(0, 6 / pi * (asin(sqrt(W)) - asin(sqrt(0.75)))))); y <- log(1 - W); l <- log(n)
  if (n <= 11) { g <- poly(c(-2.273, .459), n); if (y >= g) return(c(W = W, p = 1e-99)); y <- -log(g - y); m <- poly(c(.544, -.39978, .025054, -6.714e-4), n); s <- exp(poly(c(1.3822, -.77857, .062767, -.0020322), n)) }
  else { m <- poly(c(-1.5861, -.31082, -.083751, .0038915), l); s <- exp(poly(c(-.4803, -.082676, .0030302), l)) }
  c(W = W, p = pnorm(y, m, s, lower.tail = FALSE))
}
.norm_tab <- function(x, g) .rb(lapply(levels(g), function(k) { s <- .shapiro(x[g == k]); data.frame(Group = k, N = sum(g == k), W = s[[1]], p_value = s[[2]]) }))
.aov1 <- function(x, g) { n <- tabulate(g, nlevels(g)); m <- as.vector(rowsum(x, g)) / n; sb <- sum(n * (m - mean(x))^2); sw <- sum((x - m[as.integer(g)])^2); d1 <- length(n) - 1; d2 <- length(x) - length(n); f <- sb / d1 / (sw / d2); list(F = f, df1 = d1, df2 = d2, ssb = sb, ssw = sw, mse = sw / d2, p = pf(f, d1, d2, lower.tail = FALSE), n = n, m = m) }
.welch_f <- function(x, g, var.equal = FALSE) {
  if (var.equal) return(.aov1(x, g)); if (nlevels(g) == 2) { s <- split(x, g); a <- var(s[[1]]) / length(s[[1]]); b <- var(s[[2]]) / length(s[[2]]); f <- if (a + b > 0) (mean(s[[1]]) - mean(s[[2]]))^2 / (a + b) else NA; d <- (a + b)^2 / (a^2 / (length(s[[1]]) - 1) + b^2 / (length(s[[2]]) - 1)); return(list(F = f, df1 = 1, df2 = d, p = pf(f, 1, d, lower.tail = FALSE))) }
  n <- tabulate(g, nlevels(g)); m <- as.vector(rowsum(x, g)) / n; v <- vapply(split(x, g), var, 0); k <- length(n); w <- n / v; h <- sum((1 - w / sum(w))^2 / (n - 1)) / (k^2 - 1); f <- sum(w * (m - sum(w * m) / sum(w))^2) / ((k - 1) * (1 + 2 * (k - 2) * h))
  list(F = f, df1 = k - 1, df2 = 1 / (3 * h), p = pf(f, k - 1, 1 / (3 * h), lower.tail = FALSE)) }
.var_tab <- function(x, g) {
  z <- function(cen) .aov1(abs(x - ave(x, g, FUN = cen)), g); a <- z(median); b <- z(mean); n <- tabulate(g, nlevels(g)); v <- vapply(split(x, g), var, 0); k <- length(n); d <- sum(n) - k
  B <- if (all(v > 0)) (d * log(sum((n - 1) * v) / d) - sum((n - 1) * log(v))) / (1 + (sum(1 / (n - 1)) - 1 / d) / (3 * (k - 1))) else NA
  data.frame(Test = c("Brown-Forsythe (Levene, median)", "Levene (mean)", "Bartlett"), Statistic = c(a$F, b$F, B), df1 = k - 1, df2 = c(a$df2, b$df2, NA), p_value = c(a$p, b$p, pchisq(B, k - 1, lower.tail = FALSE)))
}
#' Tests of normality and of equal variances
#'
#' `test_normality()` applies the Shapiro-Wilk test, by group if a grouping variable is given. `test_variance()` gives the
#' Brown-Forsythe, Levene and Bartlett tests.
#' @param formula `outcome ~ group`; `test_normality()` also accepts `outcome ~ 1`. Expressions such as `log(crp)` or `cut(age, 3)` are allowed.
#' @param data A data frame.
#' @return A result with the test table; `plot()` draws the normal Q-Q plot (`test_normality()`) or box plots (`test_variance()`).
#' @references Royston P (1995). Remark AS R94. *Applied Statistics* 44, 547-551.
#' @examples
#' test_normality(crp ~ 1, trial)
#' test_normality(change ~ arm, trial)
#' test_variance(change ~ arm, trial)
#' @export
test_normality <- function(formula, data) {
  if (length(all.vars(formula[[3]]))) z <- .one_group(formula, data) else { y <- eval(formula[[2]], .df(data), environment(formula)); if (!is.numeric(y)) .stop("The outcome must be numeric."); y <- y[is.finite(y)]; z <- list(y = y, g = factor(rep("All", length(y))), yname = .deparse1(formula[[2]])) }
  t <- .norm_tab(z$y, z$g); .res("ob_normality", paste("Shapiro-Wilk normality test:", z$yname), list(Normality = t), "The test applies to 3 to 5000 observations. Judge the Q-Q plot as well: large samples reject for trivial departures.", .hyp("normality", t$Group, t$p_value), x = z$y, g = z$g, yname = z$yname)
}
#' @rdname test_normality
#' @export
test_variance <- function(formula, data) { z <- .one_group(formula, data); if (min(table(z$g)) < 2 || nlevels(z$g) < 2) .stop("Each group needs at least two observations.")
  t <- .var_tab(z$y, z$g); .res("ob_variance", paste("Tests of equal variances:", z$yname, "by", z$gname), list(Variance = t, Summary = .group_summary(z$y, z$g, name = z$gname)[c(1, 2, 4, 5)]), NULL, .hyp("variance", t$Test, t$p_value, t$Statistic, c("f", "f", "chi"), t$df1, t$df2), x = z$y, g = z$g, yname = z$yname, gname = z$gname) }

# ---- t tests --------------------------------------------------------------------------------------------------------------------
.tp <- function(t, df, alt) switch(alt, two.sided = 2 * pt(-abs(t), df), less = pt(t, df), greater = pt(t, df, lower.tail = FALSE))
.tci <- function(est, se, df, level, alt) switch(alt, two.sided = est + c(-1, 1) * qt((1 + level) / 2, df) * se, less = c(-Inf, est + qt(level, df) * se), greater = c(est - qt(level, df) * se, Inf))
# Confidence limits of a standardised mean difference by inverting the noncentral t distribution.
.nct_ci <- function(t, df, k, level) { a <- (1 - level) / 2; f <- function(p) { g <- function(nc) suppressWarnings(pt(t, df, nc)) - p; w <- 6 + abs(t) * 0.5; tryCatch(uniroot(g, t + c(-1, 1) * w, extendInt = "downX", tol = 1e-8)$root, error = function(e) NA_real_) }; if (abs(t) > 37) return(c(NA, NA)); c(f(1 - a), f(a)) * k }
.two <- function(z) { if (nlevels(z$g) != 2) .stop("The grouping variable has ", nlevels(z$g), " levels. Pick two with groups = c(\"A\", \"B\")."); if (min(table(z$g)) < 2) .stop("Each group needs at least two observations."); s <- split(z$y, z$g); list(a = s[[1]], b = s[[2]]) }
.paired <- function(paired, data) { if (!is.character(paired) || length(paired) != 2) .stop("'paired' must name two columns, e.g. c(\"after\", \"before\")."); data <- .df(data); .has(data, paired); a <- data[[paired[1]]]; b <- data[[paired[2]]]; if (!is.numeric(a) || !is.numeric(b)) .stop("Paired measurements must be numeric."); ok <- is.finite(a) & is.finite(b); if (sum(ok) < 2) .stop("At least two complete pairs are needed."); list(a = a[ok], b = b[ok], dropped = sum(!ok)) }
#' t tests
#'
#' One-sample, two-sample and paired t tests with effect sizes and checks of the assumptions.
#'
#' For two groups the Welch and the pooled (Student) test are shown, each with its own confidence interval of the difference; [plot_rejection()]
#' draws the Welch test unless told otherwise. Differences are first group minus second group.
#' @param formula `outcome ~ group` for two groups or `outcome ~ 1` for one sample. Omitted if `paired` is given.
#' @param data A data frame.
#' @param paired Names of two columns; tests the mean of first minus second.
#' @param groups The two groups to compare, in the order first minus second. Needed if the variable has more than two levels; otherwise the
#'   order of the levels is used.
#' @param mu Mean, or difference of means, under the null hypothesis.
#' @param alternative `"two.sided"`, `"less"` or `"greater"`.
#' @param conf.level Confidence level.
#' @return A result with the following tables:
#'
#' * `Summary`: sample size, missing values, mean, standard deviation and quantiles of each group. Paired tests have `Pairs` instead in the
#'   printed output, with one row per measurement; `Summary` then describes the differences.
#' * `Test`: t, degrees of freedom and p-value.
#' * `Mean` (one sample): the sample mean with its confidence interval, the reference value `Null` and the difference between the two.
#' * `Difference` (two groups and paired): the difference of the means with its confidence interval.
#' * `Effect size`: Cohen's d and Hedges' g.
#' * `Normality`, and for two groups `Variance`: checks of the assumptions; see `summary()`.
#' @details
#' * With a one-sided alternative the confidence interval of the mean or difference is one-sided as well. The interval of the effect size is
#'   always two-sided.
#' * For two groups Cohen's d is the observed difference divided by the pooled standard deviation, whatever `mu` is. For one sample and for
#'   pairs it is the distance from `mu` divided by the standard deviation of the values or of the differences.
#' * Rows with missing values are left out; their number is shown below the result.
#' @seealso [test_wilcoxon()], [fit_anova()], [plot_rejection()], [interpret()]
#' @examples
#' test_t(change ~ arm, trial, groups = c("High", "Placebo"))
#' test_t(sbp0 ~ 1, trial, mu = 145)
#' test_t(data = trial, paired = c("sbp1", "sbp0"))
#' @export
test_t <- function(formula = NULL, data, paired = NULL, groups = NULL, mu = 0, alternative = c("two.sided", "less", "greater"), conf.level = 0.95) {
  alternative <- match.arg(alternative); .need_level(conf.level); q <- paste0(.pct(conf.level), " CI")
  one <- function(x, lab, name, key) { n <- length(x); if (n < 2 || sd(x) == 0) .stop("The data are constant or have fewer than two values."); se <- sd(x) / sqrt(n); t <- (mean(x) - mu) / se; ci <- .tci(mean(x), se, n - 1, conf.level, alternative); d <- (mean(x) - mu) / sd(x); dc <- .nct_ci(t, n - 1, 1 / sqrt(n), conf.level); g <- factor(rep(lab, n)); p <- .tp(t, n - 1, alternative)
    list(tab = list(Summary = .group_summary(x, g, conf.level), Test = data.frame(Test = name, t = t, df = n - 1, p_value = p), Difference = data.frame(Contrast = lab, Estimate = mean(x), SE = se, Lower = ci[1], Upper = ci[2], Null = mu),
      `Effect size` = data.frame(Measure = c("Cohen d", "Hedges g"), Estimate = d * c(1, .hedges(n - 1)), Lower = dc[1] * c(1, .hedges(n - 1)), Upper = dc[2] * c(1, .hedges(n - 1))), Normality = .norm_tab(x, g)), hyp = rbind(.hyp(key, name, p, t, "t", n - 1), .hyp("normality", lab, .shapiro(x)[[2]])), x = x, g = g) }
  sh <- c("Summary", "Test", "Difference", "Effect size")
  if (!is.null(paired)) { z <- .paired(paired, data); lab <- paste(paired, collapse = " - "); o <- one(z$a - z$b, lab, "Paired t test", "t_paired"); o$tab$Pairs <- .rb(list(cbind(Variable = paired[1], .num_summary(z$a, conf.level)), cbind(Variable = paired[2], .num_summary(z$b, conf.level)))); o$tab <- o$tab[c("Pairs", names(o$tab)[-6])]
    return(.res(c("ob_t", "ob_groups"), paste("Paired t test:", lab), o$tab, if (z$dropped) paste(z$dropped, "incomplete pairs were left out."), o$hyp, c("Pairs", sh[-1]), x = o$x, g = o$g, yname = lab, gname = NULL, conf.level = conf.level, alternative = alternative, main = "Test", mu = mu)) }
  if (is.null(formula)) .stop("Give a formula, or two column names in 'paired'."); .check_formula(formula)
  if (!length(all.vars(formula[[3]]))) { x <- eval(formula[[2]], .df(data), environment(formula)); if (!is.numeric(x)) .stop("The outcome must be numeric."); nm <- .deparse1(formula[[2]]); m <- sum(!is.finite(x)); o <- one(x[is.finite(x)], nm, "One-sample t test", "t_one"); e <- o$tab$Difference
    o$tab$Difference <- data.frame(Variable = nm, Mean = e$Estimate, SE = e$SE, Lower = e$Lower, Upper = e$Upper, Null = mu, Difference = e$Estimate - mu); names(o$tab)[3] <- sh[3] <- "Mean"
    return(.res(c("ob_t", "ob_groups"), paste("One-sample t test:", nm), o$tab, if (m) paste(m, "missing values were left out."), o$hyp, sh, x = o$x, g = o$g, yname = nm, gname = NULL, conf.level = conf.level, alternative = alternative, main = "Test", mu = mu)) }
  z <- .one_group(formula, data, groups); s <- .two(z); a <- s$a; b <- s$b; na <- length(a); nb <- length(b); va <- var(a) / na; vb <- var(b) / nb; if (va + vb == 0) .stop("The data are constant."); d <- mean(a) - mean(b); dfp <- na + nb - 2; sp <- sqrt((var(a) * (na - 1) + var(b) * (nb - 1)) / dfp); sep <- sp * sqrt(1 / na + 1 / nb)
  dfw <- (va + vb)^2 / (va^2 / (na - 1) + vb^2 / (nb - 1)); sew <- sqrt(va + vb); tw <- (d - mu) / sew; tp <- (d - mu) / sep; cw <- .tci(d, sew, dfw, conf.level, alternative); cp <- .tci(d, sep, dfp, conf.level, alternative); k <- sqrt(1 / na + 1 / nb); J <- .hedges(dfp); dc <- .nct_ci(d / sep, dfp, k, conf.level); lab <- paste(levels(z$g), collapse = " - "); vt <- .var_tab(z$y, z$g); nt <- .norm_tab(z$y, z$g)
  T <- data.frame(Test = c("Welch t test", "Student t test (pooled)"), t = c(tw, tp), df = c(dfw, dfp), p_value = c(.tp(tw, dfw, alternative), .tp(tp, dfp, alternative)))
  .res(c("ob_t", "ob_groups"), paste("Two-sample t test:", z$yname, "by", z$gname), list(Summary = .group_summary(z$y, z$g, conf.level, z$gname), Test = T, Difference = data.frame(Contrast = lab, Method = c("Welch", "Pooled"), Estimate = d, SE = c(sew, sep), Lower = c(cw[1], cp[1]), Upper = c(cw[2], cp[2]), Null = mu),
    `Effect size` = data.frame(Measure = c("Cohen d", "Hedges g"), Estimate = d / sp * c(1, J), Lower = dc[1] * c(1, J), Upper = dc[2] * c(1, J)), Normality = nt, Variance = vt), if (z$dropped) paste(z$dropped, "rows were left out (missing values or groups not compared)."),
    rbind(.hyp("t_two", T$Test, T$p_value, T$t, "t", T$df), .hyp("normality", nt$Group, nt$p_value), .hyp("variance", vt$Test[1], vt$p_value[1], vt$Statistic[1], "f", vt$df1[1], vt$df2[1])), sh, x = z$y, g = z$g, yname = z$yname, gname = z$gname, conf.level = conf.level, alternative = alternative, main = "Test", mu = mu)
}
.hedges <- function(df) exp(lgamma(df / 2) - log(sqrt(df / 2)) - lgamma((df - 1) / 2))

# ---- Wilcoxon tests ---------------------------------------------------------------------------------------------------------------
#' Wilcoxon tests
#'
#' Rank-sum (Mann-Whitney) test for two groups and signed-rank test for one sample or pairs, with the Hodges-Lehmann estimate and its
#' confidence interval.
#'
#' Exact p-values are used for fewer than 50 observations per group without ties; otherwise the normal approximation with correction
#' for ties and continuity. Differences of zero do not enter the signed-rank test but are kept for the estimate and its interval, whereas
#' `stats::wilcox.test()` also drops them there.
#' @inheritParams test_t
#' @param mu Location, or shift between the groups, under the null hypothesis.
#' @param exact Force (`TRUE`) or avoid (`FALSE`) the exact distribution; `NULL` decides by sample size and ties.
#' @return A result with the tables `Summary`, `Ranks`, `Test` and `Estimate`.
#' @examples
#' test_wilcoxon(crp ~ sex, trial)
#' test_wilcoxon(data = trial, paired = c("sbp1", "sbp0"))
#' @export
test_wilcoxon <- function(formula = NULL, data, paired = NULL, groups = NULL, mu = 0, exact = NULL, conf.level = 0.95) {
  .need_level(conf.level); al <- 1 - conf.level; two <- FALSE
  if (!is.null(paired)) { z <- .paired(paired, data); x <- z$a - z$b; nm <- paste(paired, collapse = " - "); ti <- paste("Wilcoxon signed-rank test:", nm); dr <- z$dropped }
  else { if (is.null(formula)) .stop("Give a formula, or two column names in 'paired'."); .check_formula(formula); if (length(all.vars(formula[[3]]))) { two <- TRUE; z <- .one_group(formula, data, groups); s <- .two(z); dr <- z$dropped; ti <- paste("Wilcoxon rank-sum test:", z$yname, "by", z$gname) } else { x <- eval(formula[[2]], .df(data), environment(formula)); if (!is.numeric(x)) .stop("The outcome must be numeric."); dr <- sum(!is.finite(x)); x <- x[is.finite(x)]; nm <- .deparse1(formula[[2]]); ti <- paste("Wilcoxon signed-rank test:", nm) } }
  if (two) { a <- s$a; b <- s$b; na <- length(a); nb <- length(b); r <- rank(c(a - mu, b)); W <- sum(r[seq_len(na)]) - na * (na + 1) / 2; ties <- anyDuplicated(r) > 0; ex <- if (is.null(exact)) na < 50 && nb < 50 && !ties else exact && !ties; D <- sort(outer(a, b, "-")); N <- na + nb
    if (ex) { p <- min(2 * if (W > na * nb / 2) pwilcox(W - 1, na, nb, lower.tail = FALSE) else pwilcox(W, na, nb), 1); q <- max(qwilcox(al / 2, na, nb), 1); est <- median(D); ci <- c(D[q], D[na * nb - q + 1]); st <- NA; me <- "exact" }
    else { zf <- function(m, corr = TRUE) { r <- rank(c(a - m, b)); w <- sum(r[seq_len(na)]) - na * (na + 1) / 2 - na * nb / 2; t <- tabulate(match(r, unique(r))); (w - if (corr) sign(w) * 0.5 else 0) / sqrt(na * nb / 12 * (N + 1 - sum(t^3 - t) / (N * (N - 1)))) }; st <- zf(mu); p <- 2 * pnorm(-abs(st)); h <- .hl(zf, min(a) - max(b), max(a) - min(b), al); est <- h[1]; ci <- h[-1]; me <- "normal approximation" }
    rk <- data.frame(Group = levels(z$g), N = c(na, nb), Rank_sum = c(sum(r[seq_len(na)]), sum(r[-seq_len(na)])), Mean_rank = c(mean(r[seq_len(na)]), mean(r[-seq_len(na)]))); eff <- data.frame(Measure = c("Shift (Hodges-Lehmann)", "P(first > second) + half ties"), Estimate = c(est, mean(D > 0) + mean(D == 0) / 2), Lower = c(ci[1], NA), Upper = c(ci[2], NA))
    return(.res(c("ob_wilcoxon", "ob_groups"), ti, list(Summary = .group_summary(z$y, z$g, conf.level, z$gname)[c(1, 2, 9, 10, 11, 13, 14)], Ranks = rk, Test = data.frame(Test = "Rank-sum", W = W, z = st, p_value = p, Method = me), Estimate = eff), c(if (dr) paste(dr, "rows were left out (missing values or groups not compared)."), if (isTRUE(exact) && !ex) "Exact p-values are not available with ties; the normal approximation was used.", "The shift is a difference of medians only if both distributions have the same shape."), .hyp("w_two", "Rank-sum test", p, st, if (is.na(st)) NA else "z"), x = z$y, g = z$g, yname = z$yname, gname = z$gname, conf.level = conf.level, main = "Test", mu = mu)) }
  if (length(x) < 2) .stop("At least two observations are needed."); zero <- sum(x == mu); y <- x[x != mu] - mu; n <- length(y); if (!n) .stop("All differences are zero."); r <- rank(abs(y)); V <- sum(r[y > 0]); ties <- anyDuplicated(r) > 0; ex <- if (is.null(exact)) n < 50 && !ties && !zero else exact && !ties && !zero
  if (ex) { p <- min(2 * if (V > n * (n + 1) / 4) psignrank(V - 1, n, lower.tail = FALSE) else psignrank(V, n), 1); w <- outer(x, x, "+") / 2; D <- sort(w[!lower.tri(w)]); q <- max(qsignrank(al / 2, n), 1); est <- median(D); ci <- c(D[q], D[n * (n + 1) / 2 - q + 1]); st <- NA; me <- "exact" }
  else { zf <- function(m, corr = TRUE) { d <- x - m; d <- d[d != 0]; k <- length(d); r <- rank(abs(d)); w <- sum(r[d > 0]) - k * (k + 1) / 4; t <- tabulate(match(r, unique(r))); (w - if (corr) sign(w) * 0.5 else 0) / sqrt(k * (k + 1) * (2 * k + 1) / 24 - sum(t^3 - t) / 48) }; st <- zf(mu); p <- 2 * pnorm(-abs(st)); h <- .hl(zf, min(x), max(x), al); est <- h[1]; ci <- h[-1]; me <- "normal approximation" }
  .res(c("ob_wilcoxon", "ob_groups"), ti, list(Summary = .group_summary(x, factor(rep(nm, length(x))), conf.level)[c(1, 2, 9, 10, 11, 13, 14)], Ranks = data.frame(Sign = c("Positive", "Negative", "Zero"), N = c(sum(y > 0), sum(y < 0), zero), Rank_sum = c(V, sum(r[y < 0]), NA)), Test = data.frame(Test = "Signed-rank", V = V, z = st, p_value = p, Method = me), Estimate = data.frame(Measure = "Pseudomedian (Hodges-Lehmann)", Estimate = est, Lower = ci[1], Upper = ci[2])),
    c(if (dr) paste(dr, "incomplete observations were left out."), if (isTRUE(exact) && !ex) "Exact p-values are not available with ties or zero differences; the normal approximation was used.", "The signed-rank test assumes a symmetric distribution of the differences."), .hyp("w_one", "Signed-rank test", p, st, if (is.na(st)) NA else "z"), x = x, g = factor(rep(nm, length(x))), yname = nm, gname = NULL, conf.level = conf.level, main = "Test", mu = mu)
}
# Estimate and limits where the standardised rank statistic crosses 0 and +/- z.
.hl <- function(zf, lo, hi, al) { r <- function(q, corr) { f <- function(m) zf(m, corr) - q; a <- f(lo); b <- f(hi); if (!is.finite(a) || !is.finite(b)) { e <- (hi - lo) * 1e-9; lo <- lo + e; hi <- hi - e; a <- f(lo); b <- f(hi) }; if (is.na(a) || is.na(b)) return(NA); if (a <= 0) return(lo); if (b >= 0) return(hi); uniroot(f, c(lo, hi), f.lower = a, f.upper = b, tol = 1e-8)$root }; z <- qnorm(1 - al / 2); c(r(0, FALSE), r(z, TRUE), r(-z, TRUE)) }

# ---- Kruskal-Wallis ---------------------------------------------------------------------------------------------------------------
.kw <- function(x, g) { r <- rank(x); n <- length(r); k <- tabulate(g, nlevels(g)); s <- as.vector(rowsum(r, g)); t <- tabulate(match(r, unique(r))); T <- 1 - sum(t^3 - t) / (n^3 - n); H <- (12 * sum(s^2 / k) / (n * (n + 1)) - 3 * (n + 1)) / T; list(H = H, df = length(k) - 1, p = pchisq(H, length(k) - 1, lower.tail = FALSE), n = k, s = s, v = n * (n + 1) / 12 - sum(t^3 - t) / (12 * (n - 1))) }
#' Kruskal-Wallis test with Dunn comparisons
#'
#' @param formula `outcome ~ group`.
#' @param data A data frame.
#' @param adjust Adjustment for multiple comparisons, a method of [stats::p.adjust()].
#' @return A result with the tables `Summary`, `Ranks`, `Test` and `Posthoc` (Dunn's test).
#' @examples
#' test_kruskal(crp ~ stage, trial)
#' @export
test_kruskal <- function(formula, data, adjust = "holm") {
  adjust <- match.arg(adjust, stats::p.adjust.methods); z <- .one_group(formula, data); if (nlevels(z$g) < 2) .stop("At least two groups are needed."); k <- .kw(z$y, z$g); if (k$v <= 0) .stop("All observations are tied."); m <- k$s / k$n; lv <- levels(z$g); N <- length(z$y)
  po <- .rb(combn(length(lv), 2, function(i) { d <- (m[i[1]] - m[i[2]]) / sqrt(k$v * sum(1 / k$n[i])); data.frame(A = lv[i[1]], B = lv[i[2]], Mean_rank_difference = m[i[1]] - m[i[2]], z = d, p_value = 2 * pnorm(-abs(d))) }, simplify = FALSE)); po$p_adjusted <- p.adjust(po$p_value, adjust)
  .res(c("ob_kruskal", "ob_groups"), paste("Kruskal-Wallis test:", z$yname, "by", z$gname), list(Summary = .group_summary(z$y, z$g, name = z$gname)[c(1, 2, 9, 10, 11, 13, 14)], Ranks = data.frame(Group = lv, N = k$n, Rank_sum = k$s, Mean_rank = m), Test = data.frame(Test = "Kruskal-Wallis", H = k$H, df = k$df, p_value = k$p, Epsilon_squared = k$H / (N - 1)), Posthoc = ob_table(po, "Dunn pairwise comparisons", paste0("p_adjusted: ", adjust, "."))),
    if (z$dropped) paste(z$dropped, "rows with missing values were left out."), rbind(.hyp("kruskal", "Kruskal-Wallis test", k$p, k$H, "chi", k$df), .hyp("rank_pair", paste(po$A, "vs", po$B), po$p_adjusted)), x = z$y, g = z$g, yname = z$yname, gname = z$gname, conf.level = 0.95, main = "Test")
}

# ---- correlation ------------------------------------------------------------------------------------------------------------------
#' Pearson and Spearman correlation
#'
#' @param formula `~ x + y` or `y ~ x`; transformations such as `log(x)` are applied.
#' @param data A data frame.
#' @param conf.level Confidence level of the Fisher z intervals.
#' @return A result with the table `Correlation`; `plot()` draws the scatter plot with the regression line.
#' @details The Spearman p-value uses the t approximation and its interval the Fisher z transformation with the standard error of
#'   Bonett and Wright (2000).
#' @references Bonett DG, Wright TA (2000). *Psychometrika* 65, 23-28.
#' @examples
#' test_cor(sbp1 ~ sbp0, trial)
#' @export
test_cor <- function(formula, data, conf.level = 0.95) {
  .need_level(conf.level); .check_formula(formula, FALSE); z <- .expand(formula, data, TRUE); formula <- z$formula; data <- z$data; v <- rev(all.vars(formula)); if (length(formula) == 2) v <- rev(v); if (length(v) != 2) .stop("Give exactly two variables."); .has(data, v); x <- data[[v[1]]]; y <- data[[v[2]]]; if (!is.numeric(x) || !is.numeric(y)) .stop("Both variables must be numeric."); ok <- is.finite(x) & is.finite(y); x <- x[ok]; y <- y[ok]; n <- length(x)
  if (n < 4 || sd(x) == 0 || sd(y) == 0) .stop("At least four complete, varying pairs are needed."); r <- c(cor(x, y), cor(rank(x), rank(y))); t <- r * sqrt((n - 2) / (1 - r^2)); p <- 2 * pt(-abs(t), n - 2); se <- c(1 / sqrt(n - 3), sqrt((1 + r[2]^2 / 2) / (n - 3))); q <- qnorm((1 + conf.level) / 2)
  T <- data.frame(Method = c("Pearson", "Spearman"), Estimate = r, Lower = tanh(atanh(r) - q * se), Upper = tanh(atanh(r) + q * se), t = t, df = n - 2, p_value = p)
  .res("ob_cor", paste("Correlation:", v[1], "and", v[2]), list(Correlation = T, Summary = data.frame(N = n, Left_out = sum(!ok), Covariance = cov(x, y))), "Correlation measures association and does not imply causation.", .hyp(c("pearson", "spearman"), T$Method, p, t, "t", n - 2), x = x, y = y, xname = v[1], yname = v[2], conf.level = conf.level)
}
