.cap <- function(x) .lab(x)
.ptx <- function(x, y, s, ...) text(x, y, s, col = .INK, xpd = NA, ...)
#' Plots of one variable
#'
#' @param data A data frame.
#' @param var Name of the variable.
#' @param kind For continuous variables `"histogram"`, `"density"`, `"hist_density"`, `"box"`, `"violin"`, `"strip"`, `"ecdf"`, `"freqpoly"` or `"qq"`; for categories
#'   `"bar"`, `"pareto"` (ordered by frequency), `"lollipop"`, `"pie"` or `"cumulative"`. By default `"histogram"` or `"bar"`.
#' @param bins Approximate number of bins.
#' @param missing Show missing values as a category?
#' @param xlab,title Axis label and title.
#' @return An `ob_plot`.
#' @examples
#' plot_dist(trial, "age")
#' plot_dist(trial, "crp", kind = "hist_density")
#' plot_dist(trial, "stage", kind = "bar")
#' @export
plot_dist <- function(data, var, kind = NULL, bins = 20, missing = FALSE, xlab = NULL, title = NULL) {
  data <- .df(data); .has(data, var); x <- data[[var]]; cont <- is.numeric(x); ks <- if (cont) c("histogram", "density", "hist_density", "box", "violin", "strip", "ecdf", "freqpoly", "qq") else c("bar", "pareto", "lollipop", "pie", "cumulative"); kind <- match.arg(kind %||% ks[1], ks); xl <- xlab %||% var; col <- ob_palette(1)
  if (cont) { x <- x[is.finite(x)]; if (!length(x)) .stop("There are no valid values."); if (kind %in% c("density", "hist_density", "violin") && (length(x) < 3 || sd(x) == 0)) .stop("Too little variation for a density."); br <- pretty(.spread(x), bins); br <- seq(br[1], br[length(br)], by = br[2] - br[1]); n <- tabulate(findInterval(x, br, rightmost.closed = TRUE), length(br) - 1); w <- br[2] - br[1]; mid <- br[-1] - w / 2
    return(.plot(function() switch(kind, histogram = { .canvas(range(br), c(0, max(n)), xl, "Frequency", title, pad = c(0.02, 0)); rect(br[-length(br)], 0, br[-1], n, col = col, border = "white", lwd = 1.4) }, freqpoly = { .canvas(range(br) + c(-w, w) / 2, c(0, max(n)), xl, "Frequency", title, pad = c(0.02, 0.03)); lines(c(br[1] - w / 2, mid, br[length(br)] + w / 2), c(0, n, 0), col = col, lwd = 2) },
      density = { k <- .kde(x); .canvas(range(k$x), c(0, max(k$y)), xl, "Density", title, pad = c(0.02, 0.03)); polygon(c(k$x[1], k$x, k$x[length(k$x)]), c(0, k$y, 0), col = .fade(col), border = NA); lines(k, col = col, lwd = 2) }, hist_density = { k <- .kde(x); d <- n / sum(n) / w; .canvas(range(br, k$x), c(0, max(d, k$y)), xl, "Density", title, pad = c(0.02, 0.03)); rect(br[-length(br)], 0, br[-1], d, col = .tint(col, 0.6), border = "white", lwd = 1.4); lines(k, col = .INK, lwd = 2) },
      box = { .canvas(.spread(x), c(0.4, 1.6), xl, "", title, yaxt = FALSE, vgrid = TRUE, left = 1); .box(x, 1, 0.3, col, TRUE) }, violin = { k <- .kde(x); .canvas(range(k$x), c(0.4, 1.6), xl, "", title, yaxt = FALSE, vgrid = TRUE, left = 1); h <- k$y / max(k$y) * 0.5; polygon(c(k$x, rev(k$x)), c(1 + h, rev(1 - h)), col = .tint(col, 0.75), border = col); .box(x, 1, 0.06, .INK, TRUE, FALSE) }, strip = { .canvas(.spread(x), c(0.4, 1.6), xl, "", title, yaxt = FALSE, vgrid = TRUE, left = 1); points(x, 1 + .jit(length(x), 0.35), pch = 16, col = .fade(col, 0.55), cex = 0.8) },
      ecdf = { s <- sort(x); .canvas(range(s), c(0, 1), xl, "Cumulative proportion", title); q <- .stepxy(c(s[1], s), c(0, seq_along(s) / length(s))); lines(q, col = col, lwd = 2) }, qq = .draw_qq(x, xl, title)), height = if (kind %in% c("box", "violin", "strip")) 2.8 else 4)) }
  f <- .cat_fac(x, missing); n <- tabulate(f, nlevels(f)); lv <- levels(f); if (length(lv) > 40) .stop("More than 40 categories."); if (kind %in% c("pareto", "cumulative")) { o <- order(-n); n <- n[o]; lv <- lv[o] }; p <- 100 * n / sum(n); lb <- sprintf("%d (%.1f%%)", n, p); K <- length(n)
  .plot(function() switch(kind, pie = { .setpar(); .canvas(c(-1.15, 1.15), c(-1.1, 1.1), "", "", title %||% var, leg = list(labels = paste0(lv, ": ", lb), cols = ob_palette(K), type = "fill"), xaxt = FALSE, yaxt = FALSE, grid = FALSE, left = 1, bottom = 1, asp = 1); rect(grconvertX(-0.02, "npc"), grconvertY(-0.02, "npc"), grconvertX(1.02, "npc"), grconvertY(0.02, "npc"), col = "white", border = NA, xpd = NA); a <- c(0, cumsum(n) / sum(n)) * 2 * pi; for (i in seq_len(K)) { t <- seq(a[i], a[i + 1], length.out = 100); polygon(c(0, sin(t)), c(0, cos(t)), col = ob_palette(K)[i], border = "white", lwd = 2) } },
    cumulative = { cp <- cumsum(p); .canvas(c(0.5, K + 0.5), c(0, 100), xl, "Cumulative %", title, xat = seq_len(K), xlabs = lv, pad = c(0, 0.04)); lines(seq_len(K), cp, col = col, lwd = 2); points(seq_len(K), cp, pch = 16, col = col, cex = 1.3); .ptx(seq_len(K), cp, sprintf("%.0f%%", cp), pos = 3, cex = 0.9) },
    { y <- rev(seq_len(K)); .canvas(c(0, max(n) * 1.25), c(0.5, K + 0.5), "Frequency", "", title %||% xl, yat = y, ylabs = lv, grid = FALSE, vgrid = TRUE, pad = c(0, 0)); if (kind == "lollipop") { segments(0, y, n, y, col = col, lwd = 2); points(n, y, pch = 16, col = col, cex = 1.6) } else rect(0, y - 0.32, n, y + 0.32, col = col, border = NA); .ptx(n, y, lb, pos = 4, cex = 0.92) }), height = if (kind == "pie") 4.2 else if (kind == "cumulative") 4 else 1.7 + 0.38 * K) }
.draw_qq <- function(x, lab = "", title = NULL, col = ob_palette(1)) { x <- sort(x); q <- qnorm(ppoints(length(x))); b <- diff(quantile(x, c(.25, .75), names = FALSE)) / diff(qnorm(c(.25, .75))); a <- quantile(x, .25, names = FALSE) - b * qnorm(.25); .canvas(range(q), .spread(range(x)), "Normal quantiles", paste("Quantiles of", lab), title); abline(a, b, col = .AXIS, lwd = 1.4, lty = 2); points(q, x, pch = 16, cex = 0.75, col = .fade(col, 0.7)) }
#' Plots of two variables
#'
#' @param data A data frame.
#' @param x,y Names of the variables; for a continuous and a categorical variable their order does not matter.
#' @param kind Two continuous variables: `"trend"` (scatter plot with regression line and confidence band), `"scatter"`, `"smooth"` (LOWESS), `"bin2d"`, `"rank"`.
#'   Continuous and categorical: `"box"`, `"violin"`, `"jitter"`, `"mean_ci"`, `"mean_sd"`, `"density"`, `"ecdf"`, `"histogram"`. Two categorical variables: `"bar"`
#'   (grouped), `"stack"` (100%), `"stack_count"`, `"heat"`, `"heat_row"`, `"mosaic"`. The first one is the default.
#' @param conf.level Confidence level.
#' @param xlab,ylab,title Labels.
#' @return An `ob_plot`.
#' @examples
#' plot_bivariate(trial, "sbp0", "sbp1")
#' plot_bivariate(trial, "arm", "change", kind = "violin")
#' plot_bivariate(trial, "arm", "response", kind = "stack")
#' @export
plot_bivariate <- function(data, x, y, kind = NULL, conf.level = 0.95, xlab = NULL, ylab = NULL, title = NULL) {
  data <- .df(data); .has(data, c(x, y)); a <- data[[x]]; b <- data[[y]]; ca <- .is_cat(a); cb <- .is_cat(b); ok <- !is.na(a) & !is.na(b) & (ca | is.finite(suppressWarnings(as.numeric(a)))) & (cb | is.finite(suppressWarnings(as.numeric(b)))); a <- a[ok]; b <- b[ok]; if (!length(a)) .stop("There are no complete pairs.")
  if (!ca && !cb) { kind <- match.arg(kind %||% "trend", c("trend", "scatter", "smooth", "bin2d", "rank")); if (kind == "rank") { a <- rank(a); b <- rank(b) }; xl <- xlab %||% if (kind == "rank") paste("Rank of", x) else x; yl <- ylab %||% if (kind == "rank") paste("Rank of", y) else y; return(.plot(function() .draw_scatter(a, b, xl, yl, kind, conf.level, title))) }
  if (ca != cb) { g <- .fac(if (ca) a else b); v <- if (ca) b else a; kind <- match.arg(kind %||% "box", c("box", "violin", "jitter", "mean_ci", "mean_sd", "density", "ecdf", "histogram")); if (nlevels(g) > 20) .stop("More than 20 groups."); return(.plot(function() .draw_groups(v, g, kind, if (ca) xlab %||% x else ylab %||% y, if (ca) ylab %||% y else xlab %||% x, title, conf.level))) }
  kind <- match.arg(kind %||% "bar", c("bar", "stack", "stack_count", "heat", "heat_row", "mosaic")); a <- .fac(a); b <- .fac(b); m <- matrix(tabulate(as.integer(a) + (as.integer(b) - 1) * nlevels(a), nlevels(a) * nlevels(b)), nlevels(a), dimnames = list(levels(a), levels(b))); .plot(function() .draw_table(m, kind, xlab %||% x, ylab %||% y, title)) }
.draw_scatter <- function(a, b, xl, yl, kind = "trend", level = 0.95, title = NULL, sub = NULL) { col <- ob_palette(1); if (kind == "bin2d") { gx <- seq(min(a), max(a), length.out = 26); gy <- seq(min(b), max(b), length.out = 21); n <- table(factor(findInterval(a, gx, all.inside = TRUE), 1:25), factor(findInterval(b, gy, all.inside = TRUE), 1:20)); .canvas(range(a), range(b), xl, yl, title, sub %||% paste0("Darker cells: more observations (up to ", max(n), ")"), grid = FALSE); r <- colorRampPalette(c(.tint(col, 0.85), col, "#0b2c55"))(50); for (i in 1:25) for (j in 1:20) if (n[i, j]) rect(gx[i], gy[j], gx[i + 1], gy[j + 1], col = r[ceiling(50 * n[i, j] / max(n))], border = "white", lwd = 0.5); return(invisible()) }
  .canvas(.spread(a), .spread(b), xl, yl, title, sub); points(a, b, pch = 16, cex = 0.75, col = .fade(col, if (length(a) > 1000) 0.25 else 0.5)); if (kind == "smooth") lines(lowess(a, b), col = .PAL[2], lwd = 2.2); if (kind == "trend" && sd(a) > 0 && length(a) > 2) { f <- .ols(cbind(1, a), b); g <- seq(min(a), max(a), length.out = 100); X <- cbind(1, g); m <- as.vector(X %*% f$coef); s <- sqrt(rowSums((X %*% f$Vu) * X) * f$sse / (length(a) - 2)) * qt((1 + level) / 2, length(a) - 2); .band(g, m - s, m + s, .PAL[2], 0.22); lines(g, m, col = .PAL[2], lwd = 2.2) } }
.draw_groups <- function(v, g, kind = "box", gl = "", vl = "", title = NULL, level = 0.95, sub = NULL) {
  K <- nlevels(g); cl <- ob_palette(K); s <- split(v, g)
  if (kind %in% c("density", "ecdf", "histogram")) { L <- .leg(levels(g), cl, if (kind == "histogram") "fill" else "line"); if (kind == "density") { D <- lapply(s, function(z) if (length(z) > 2 && sd(z) > 0) .kde(z)); .canvas(range(unlist(lapply(D, `[[`, "x"))), c(0, max(unlist(lapply(D, `[[`, "y")))), vl, "Density", title, sub, L, legend.title = gl); for (i in seq_len(K)) if (!is.null(D[[i]])) { polygon(c(min(D[[i]]$x), D[[i]]$x, max(D[[i]]$x)), c(0, D[[i]]$y, 0), col = .fade(cl[i], 0.1), border = NA); lines(D[[i]], col = cl[i], lwd = 2) } } else if (kind == "ecdf") { .canvas(range(v), c(0, 1), vl, "Cumulative proportion", title, sub, L, legend.title = gl); for (i in seq_len(K)) { z <- sort(s[[i]]); lines(.stepxy(c(min(v), z, max(v)), c(0, seq_along(z) / length(z), 1)), col = cl[i], lwd = 2) } } else { br <- pretty(.spread(v), 20); N <- vapply(s, function(z) tabulate(findInterval(z, br, rightmost.closed = TRUE), length(br) - 1), numeric(length(br) - 1)); .canvas(range(br), c(0, max(N)), vl, "Frequency", title, sub, L, legend.title = gl, pad = c(0.02, 0)); for (i in seq_len(K)) rect(br[-length(br)], 0, br[-1], N[, i], col = .fade(cl[i], 0.4), border = "white") }; return(invisible()) }
  ci <- lapply(s, function(z) { h <- if (length(z) > 1) if (kind == "mean_ci") qt((1 + level) / 2, length(z) - 1) * sd(z) / sqrt(length(z)) else sd(z) else NA; c(mean(z), mean(z) - h, mean(z) + h) }); yl <- if (kind %in% c("mean_ci", "mean_sd")) range(unlist(ci), na.rm = TRUE) else .spread(v); if (kind == "violin") { D <- lapply(s, function(z) if (length(z) > 2 && sd(z) > 0) .kde(z)); yl <- range(yl, unlist(lapply(D, `[[`, "x"))) }; if (is.null(sub)) sub <- switch(kind, mean_ci = paste0("Mean and ", .pct(level), " confidence interval"), mean_sd = "Mean and standard deviation")
  .canvas(c(0.5, K + 0.5), yl, gl, vl, title, sub, xat = seq_len(K), xlabs = levels(g), pad = c(0, 0.04)); for (i in seq_len(K)) { z <- s[[i]]; if (!length(z)) next; switch(kind, box = .box(z, i, 0.27, cl[i]), jitter = { points(i + .jit(length(z), 0.2), z, pch = 16, cex = 0.7, col = .fade(cl[i], 0.55)); segments(i - 0.28, mean(z), i + 0.28, mean(z), col = .INK, lwd = 2) }, violin = { if (!is.null(D[[i]])) { h <- D[[i]]$y / max(D[[i]]$y) * 0.38; polygon(c(i + h, rev(i - h)), c(D[[i]]$x, rev(D[[i]]$x)), col = .tint(cl[i], 0.75), border = cl[i]) }; .box(z, i, 0.05, .INK, out = FALSE) }, { segments(i, ci[[i]][2], i, ci[[i]][3], col = cl[i], lwd = 2.2); points(i, ci[[i]][1], pch = 16, cex = 1.6, col = cl[i]) }) } }
.draw_table <- function(m, kind = "bar", xl = "", yl = "", title = NULL) {
  R <- nrow(m); C <- ncol(m); cl <- ob_palette(C); P <- m / pmax(rowSums(m), 1); L <- .leg(colnames(m), cl, "fill")
  if (kind == "bar") { w <- 0.8 / C; .canvas(c(0.5, R + 0.5), c(0, max(m) * 1.08), xl, "Frequency", title, NULL, L, seq_len(R), rownames(m), pad = c(0, 0), legend.title = yl); for (j in seq_len(C)) { x <- seq_len(R) - 0.4 + (j - 0.5) * w; rect(x - w * 0.46, 0, x + w * 0.46, m[, j], col = cl[j], border = NA); if (R * C <= 24) .ptx(x, m[, j], m[, j], pos = 3, offset = 0.25, cex = 0.85) } }
  else if (kind %in% c("stack", "stack_count")) { Z <- if (kind == "stack") 100 * P else m; .canvas(c(0.5, R + 0.5), c(0, if (kind == "stack") 100 else max(rowSums(m))), xl, if (kind == "stack") "Percent" else "Frequency", title, NULL, L, seq_len(R), rownames(m), pad = c(0, 0), legend.title = yl); for (i in seq_len(R)) { y <- c(0, cumsum(Z[i, ])); rect(i - 0.32, y[-(C + 1)], i + 0.32, y[-1], col = cl, border = "white", lwd = 1.5); lab <- if (kind == "stack") sprintf("%.0f%%", Z[i, ]) else m[i, ]; big <- Z[i, ] > 0.06 * max(rowSums(Z)); text(rep(i, C)[big], (y[-1] - Z[i, ] / 2)[big], lab[big], col = .on(cl[big]), cex = 0.9) } }
  else if (kind == "mosaic") { w <- rowSums(m) / sum(m); r <- cumsum(w); l <- c(0, r[-R]); .canvas(c(0, 1), c(0, 1), xl, "Proportion within group", title, "Width of a column: share of the group", L, (l + r) / 2, rownames(m), pad = c(0, 0), legend.title = yl, grid = FALSE); for (i in seq_len(R)) { y <- c(0, cumsum(P[i, ])); rect(l[i], y[-(C + 1)], r[i], y[-1], col = cl, border = "white", lwd = 2.5) } }
  else { V <- if (kind == "heat") m else 100 * P; r <- colorRampPalette(c(.tint(.opt$palette[1], 0.95), .tint(.opt$palette[1], 0.35)))(100); .canvas(c(0.5, C + 0.5), c(0.5, R + 0.5), yl, xl, title, if (kind == "heat") "Counts" else "Counts and row percentages", NULL, seq_len(C), colnames(m), rev(seq_len(R)), rownames(m), grid = FALSE, pad = c(0, 0)); for (i in seq_len(R)) for (j in seq_len(C)) { k <- r[max(1, ceiling(100 * V[i, j] / max(V)))]; y <- R + 1 - i; rect(j - 0.49, y - 0.49, j + 0.49, y + 0.49, col = k, border = NA); text(j, y, if (kind == "heat") m[i, j] else sprintf("%d (%.0f%%)", m[i, j], 100 * P[i, j]), col = .on(k)) } } }
.on <- function(col) { v <- col2rgb(col) / 255; v <- ifelse(v <= .04045, v / 12.92, ((v + .055) / 1.055)^2.4); ifelse(as.vector(c(.2126, .7152, .0722) %*% v) > 0.3, .INK, "white") }

#' Rejection region of a test
#'
#' Draws the distribution of the test statistic under the null hypothesis, the rejection region and the observed value. For
#' one-sided t tests the region lies in one tail.
#' @param x A result of a test or model.
#' @param which Number or label of the test, see `interpret(x)$Test`.
#' @param alpha Significance level.
#' @return An `ob_plot`.
#' @examples
#' plot_rejection(test_t(change ~ arm, trial, groups = c("High", "Placebo")))
#' plot_rejection(test_chisq(response ~ arm, trial))
#' @export
plot_rejection <- function(x, which = NULL, alpha = 0.05) {
  if (!inherits(x, "ob_result") || is.null(x$hyp)) .stop("There is no test in this object."); h <- x$hyp; ok <- !is.na(h$kind) & is.finite(h$stat); if (!any(ok)) .stop("The test statistic has no reference distribution to draw."); if (is.null(which)) i <- base::which(ok)[1] else { i <- if (is.numeric(which)) which else match(which, h$label); if (is.na(i) || !i %in% seq_len(nrow(h))) .stop("Tests: ", paste(h$label, collapse = ", ")); if (!ok[i]) .stop("This test has no reference distribution to draw.") }; h <- h[i, ]; k <- h$kind; s <- h$stat; alt <- if (h$key %in% c("t_one", "t_paired", "t_two")) x$alternative %||% "two.sided" else "two.sided"; two <- k %in% c("t", "z")
  d <- switch(k, t = function(q) dt(q, h$df1), z = dnorm, f = function(q) df(q, h$df1, h$df2), chi = function(q) dchisq(q, h$df1)); cr <- switch(k, t = qt(1 - alpha / 2, h$df1), z = qnorm(1 - alpha / 2), f = qf(1 - alpha, h$df1, h$df2), chi = qchisq(1 - alpha, h$df1)); if (alt != "two.sided") cr <- qt(1 - alpha, h$df1) * if (alt == "less") -1 else 1 else if (two) cr <- c(-cr, cr); lim <- if (two) c(-1, 1) * max(4, abs(s) * 1.08, max(abs(cr)) * 1.4) else c(0, max(cr * 1.8, s * 1.08)); g <- seq(lim[1], lim[2], length.out = 1200); y <- d(g); y[!is.finite(y)] <- NA; top <- min(max(y, na.rm = TRUE), if (two) Inf else 3 * d(max(cr / 4, 0.05))); y[y > top * 1.02] <- NA; nm <- switch(k, t = paste0("t (df = ", .auto(h$df1, 1), ")"), z = "z", f = paste0("F (df = ", .auto(h$df1, 1), ", ", .auto(h$df2, 1), ")"), chi = paste0("Chi-squared (df = ", .auto(h$df1, 1), ")"))
  .plot(function() { .canvas(lim, c(0, top * 1.1), nm, "Density", h$label, paste0("Observed ", .num(s, 2), "; critical ", if (two && alt == "two.sided") "\u00b1" else "", .num(max(cr), 2), "; ", .ptext(h$p)), pad = c(0, 0.04), grid = FALSE); re <- .PAL[2]; for (z in if (alt == "less") list(g <= cr) else if (two && alt == "two.sided") list(g <= cr[1], g >= cr[2]) else list(g >= cr)) { q <- g[z]; if (length(q) > 1) polygon(c(q[1], q, q[length(q)]), c(0, ifelse(is.na(y[z]), 0, y[z]), 0), col = .fade(re, 0.55), border = NA) }; lines(g, y, col = .INK, lwd = 1.6); abline(v = s, col = .PAL[1], lwd = 2.4); segments(cr, 0, cr, top * 0.35, col = re, lty = 2, lwd = 1.4); .ptx(s, top * 1.08, "observed", pos = if (s > mean(lim)) 2 else 4, cex = 0.9) }, height = 3.8) }
#' Interaction plot of adjusted means
#'
#' @param fit A model with factors: ANOVA, ANCOVA, linear, generalized linear, mixed or GEE.
#' @param x Factor on the horizontal axis.
#' @param by Factor shown by colour.
#' @param conf.level Confidence level.
#' @param xlab,ylab,title Labels.
#' @return An `ob_plot`.
#' @examples
#' plot_means(fit_anova(change ~ arm * sex, trial))
#' plot_means(fit_lmm(score ~ arm * visit + (1 | id), trial_long), "visit", by = "arm")
#' @export
plot_means <- function(fit, x = NULL, by = NULL, conf.level = 0.95, xlab = NULL, ylab = NULL, title = NULL) {
  .need_class(fit, "ob_model", "a fit_*() function"); fs <- names(fit$xlevels); if (!length(fs)) .stop("The model has no factors."); if (is.null(x)) { x <- fs[1]; if (is.null(by) && length(fs) > 1 && any(vapply(strsplit(fit$labels, ":", fixed = TRUE), function(z) all(fs[1:2] %in% z), NA) | inherits(fit, "ob_anova"))) by <- fs[2] }; e <- as.data.frame(.emm(fit, x, by, conf.level = conf.level)$table); rs <- !is.null(e$Response); v <- if (rs) e[c("Response", "Response_lower", "Response_upper")] else e[c("Estimate", "Lower", "Upper")]; lx <- fit$xlevels[[x]]; lb <- if (is.null(by)) "All" else fit$xlevels[[by]]; K <- length(lb); cl <- ob_palette(K); px <- match(e[[x]], lx); g <- if (is.null(by)) rep(1, nrow(e)) else match(e[[by]], lb); of <- (g - (K + 1) / 2) * min(0.12, 0.4 / K); yl <- ylab %||% if (rs) paste(if (fit$fam == "binomial") "Probability:" else "Mean:", fit$yname) else fit$yname
  .plot(function() { .canvas(c(0.6, length(lx) + 0.4), range(v), xlab %||% x, yl, title, paste0("Adjusted means and ", .pct(conf.level), " confidence intervals"), .leg(lb, cl), seq_along(lx), lx, legend.title = by); for (k in seq_len(K)) { i <- g == k; lines(px[i] + of[i], v[i, 1], col = cl[k], lwd = 2); segments(px[i] + of[i], v[i, 2], px[i] + of[i], v[i, 3], col = cl[k], lwd = 1.8); points(px[i] + of[i], v[i, 1], pch = 21, bg = cl[k], col = "white", cex = 1.5, lwd = 1.2) } }) }
#' Forest plot
#'
#' Draws estimates and confidence intervals of a model, of [fit_risk()], or of the pairwise comparisons of [tab_posthoc()], with the numbers in a column.
#' @param x A fitted model, a pooled model, or a table with the columns `Estimate`, `Lower` and `Upper` (or a ratio with its limits).
#' @param labels Named vector of labels for the variables or, for comparisons, the contrasts.
#' @param measure For [fit_risk()]: `"RR"`, `"OR"` or `"RD"`.
#' @param digits Decimal places.
#' @param xlim Range of the axis; longer intervals end in an arrow.
#' @param favours Two texts below the axis, for example `c("Favours treatment", "Favours control")`.
#' @param xlab,title Labels.
#' @return An `ob_plot`.
#' @examples
#' cx <- fit_cox(Surv(time, status) ~ arm + age + stage, trial)
#' plot_forest(cx, labels = c(arm = "Treatment", age = "Age (years)", stage = "Stage"))
#' plot_forest(tab_posthoc(fit_anova(change ~ arm, trial), "arm", adjust = "tukey"))
#' @export
plot_forest <- function(x, labels = NULL, measure = c("RR", "OR", "RD"), digits = 2, xlim = NULL, favours = NULL, xlab = NULL, title = NULL) {
  lev <- if (inherits(x, "ob_result")) x$conf.level else attr(x, "conf.level"); cih <- if (is.null(lev)) " (CI)" else paste0(" (", .pct(lev), " CI)"); if (inherits(x, "ob_risk")) { measure <- match.arg(measure); t <- as.data.frame(x$tables$Effects); t <- t[t$Measure == measure, ]; D <- data.frame(lab = .lab(t$Contrast, labels), est = t$Estimate, lo = t$Lower, hi = t$Upper, p = t$p_value, ref = FALSE, head = FALSE); nm <- measure; lg <- measure != "RD" }
  else if (inherits(x, c("ob_model", "ob_pool"))) { t <- as.data.frame(tab_model(x, labels)); nm <- if ("Estimate" %in% names(t)[3]) "Estimate" else names(t)[3]; lg <- nm != "Estimate"; D <- list(); for (v in unique(t$Variable)) { z <- t[t$Variable == v, ]; L <- .lab(v, labels); if (nrow(z) == 1) D[[length(D) + 1]] <- data.frame(lab = trimws(paste(L, z$Level)), est = z[[3]], lo = z$Lower, hi = z$Upper, p = z$p_value, ref = FALSE, head = FALSE) else { D[[length(D) + 1]] <- data.frame(lab = L, est = NA, lo = NA, hi = NA, p = NA, ref = FALSE, head = TRUE); D[[length(D) + 1]] <- data.frame(lab = paste0("   ", z$Level), est = z[[3]], lo = z$Lower, hi = z$Upper, p = z$p_value, ref = z$Reference, head = FALSE) } }; D <- do.call(rbind, D); nm <- gsub(".", " ", nm, fixed = TRUE) }
  else if (is.data.frame(x)) { t <- as.data.frame(x); r <- grep("_lower$", names(t), value = TRUE); if (length(r)) { nm <- sub("_lower$", "", r[1]); e <- t[[nm]]; lo <- t[[r[1]]]; hi <- t[[paste0(nm, "_upper")]]; lg <- TRUE } else { if (!all(c("Estimate", "Lower", "Upper") %in% names(t))) .stop("The table needs the columns Estimate, Lower and Upper."); nm <- "Estimate"; e <- t$Estimate; lo <- t$Lower; hi <- t$Upper; lg <- FALSE }; ch <- names(t)[vapply(t, function(z) is.character(z) || is.factor(z), NA)]; D <- data.frame(lab = .lab(if (length(ch)) do.call(paste, c(lapply(t[ch], as.character), sep = ": ")) else rownames(t), labels), est = e, lo = lo, hi = hi, p = t$p_adjusted %||% t$p_value %||% NA, ref = FALSE, head = FALSE) } else .stop("'x' must be a fitted model or a table with estimates.")
  n <- nrow(D); nul <- if (lg) 1 else 0; ok <- is.finite(D$lo) & is.finite(D$hi) & (!lg | D$lo > 0); r <- range(c(D$lo[ok], D$hi[ok], nul)); if (is.null(xlim)) { xlim <- if (lg) exp(range(log(r)) + c(-1, 1) * 0.04 * diff(range(log(r)))) else r + c(-1, 1) * 0.04 * diff(r); if (lg) xlim <- pmin(pmax(xlim, 1 / 50), 50) }; tx <- ifelse(D$ref, "Reference", ifelse(D$head, "", .ci(D$est, D$lo, D$hi, digits))); pv <- ifelse(D$head | D$ref, "", .pval(D$p)); col <- ob_palette(1)
  .plot(function() { ww <- function(s) max(nchar(s, "width")) * 0.082 * par("ps") / 11; lw <- ww(c(D$lab, "Variable")) + 0.2; rw <- ww(c(tx, paste0(nm, cih))) + 0.3; pw <- 0.65; ml <- .csi(); .canvas(xlim, c(0.4, n + 0.6), xlab %||% (if (lg) paste(nm, "(log scale)") else nm), "", title, NULL, NULL, log = if (lg) "x" else "", yaxt = FALSE, grid = FALSE, left = lw / ml, right = (rw + pw) / ml, bottom = if (is.null(favours)) 3.5 else 4.7, pad = c(0, 0), top = 1.1); y <- rev(seq_len(n)); X <- function(z) grconvertX(z, "inches"); x0 <- grconvertX(0, "npc", "inches"); x1 <- grconvertX(1, "npc", "inches"); st <- seq(1, n, 2); rect(X(x0 - lw + 0.05), y[st] - 0.5, X(x1 + rw + pw - 0.05), y[st] + 0.5, col = "#f5f6f8", border = NA, xpd = NA)
    segments(nul, 0.4, nul, n + 0.5, col = .AXIS, lwd = 1.2, lty = 2); lo <- pmax(D$lo, xlim[1]); hi <- pmin(D$hi, xlim[2]); vis <- ok & D$hi >= xlim[1] & D$lo <= xlim[2]; segments(lo[vis], y[vis], hi[vis], y[vis], col = col, lwd = 2); a <- vis & D$lo < xlim[1]; if (any(a)) suppressWarnings(arrows(hi[a], y[a], rep(xlim[1], sum(a)), y[a], length = 0.07, col = col, lwd = 2)); a <- vis & D$hi > xlim[2]; if (any(a)) suppressWarnings(arrows(lo[a], y[a], rep(xlim[2], sum(a)), y[a], length = 0.07, col = col, lwd = 2)); i <- !is.na(D$est) & !D$ref & D$est >= xlim[1] & D$est <= xlim[2]; points(D$est[i], y[i], pch = 15, col = col, cex = 1.25); points(rep(nul, sum(D$ref)), y[D$ref], pch = 22, bg = "white", col = col, cex = 1.1)
    text(X(x0 - lw + 0.1), y, D$lab, adj = c(0, 0.5), font = ifelse(D$head, 2, 1), col = .INK, xpd = NA, cex = 0.95); text(X(x1 + 0.12), y, tx, adj = c(0, 0.5), col = ifelse(D$ref, .INK2, .INK), xpd = NA, cex = 0.95); text(X(x1 + rw + pw - 0.12), y, pv, adj = c(1, 0.5), col = .INK, xpd = NA, cex = 0.95); yy <- grconvertY(grconvertY(1, "npc", "inches") + 0.6 * ml, "inches"); text(X(x1 + 0.12), yy, paste0(nm, cih), adj = c(0, 0.5), font = 2, xpd = NA, cex = 0.92, col = .INK); text(X(x1 + rw + pw - 0.12), yy, "p", adj = c(1, 0.5), font = 2, xpd = NA, cex = 0.92, col = .INK)
    if (!is.null(favours)) { mtext(favours[1], 1, 3.3, at = if (lg) sqrt(xlim[1] * nul) else (xlim[1] + nul) / 2, cex = 0.9, col = .INK2); mtext(favours[2], 1, 3.3, at = if (lg) sqrt(xlim[2] * nul) else (xlim[2] + nul) / 2, cex = 0.9, col = .INK2) } }, 8, 1.5 + 0.31 * n + (!is.null(title)) * 0.25 + (!is.null(favours)) * 0.2) }
#' Predicted effect of a covariate
#'
#' Predicted mean, probability, rate or odds over the range of one covariate with the others fixed at their median or reference level.
#' @param fit A regression, mixed or GEE model.
#' @param x Covariate on the horizontal axis; by default the first one.
#' @param by Optional second covariate shown by colour: the levels of a factor or the quartiles of a continuous variable.
#' @param at Named list of values for the other covariates.
#' @param interval `"confidence"` or `"prediction"` (linear regression).
#' @param points Show the observations (linear regression)?
#' @param conf.level Confidence level.
#' @param xlab,ylab,title Labels.
#' @return An `ob_plot`.
#' @examples
#' m <- fit_logistic(response ~ arm + age + stage, trial, event = "Yes")
#' plot_effect(m, "age", by = "arm")
#' plot_effect(fit_lm(sbp1 ~ sbp0 + arm, trial), "sbp0", points = TRUE)
#' @export
plot_effect <- function(fit, x = NULL, by = NULL, at = list(), interval = c("confidence", "prediction"), points = FALSE, conf.level = 0.95, xlab = NULL, ylab = NULL, title = NULL) {
  interval <- match.arg(interval); .need_class(fit, "ob_model", "a regression function"); if (is.null(fit$link) || inherits(fit, "ob_anova")) .stop("Use plot_means() for ANOVA models and plot_surv() for survival models."); av <- all.vars(delete.response(fit$terms)); x <- x %||% av[1]; bad <- setdiff(c(x, by), av); if (length(bad)) .stop("Not in the model: ", paste(bad, collapse = ", ")); cx <- x %in% names(fit$xlevels); z <- fit$data[[x]]; gr <- if (cx) fit$xlevels[[x]] else seq(min(z, na.rm = TRUE), max(z, na.rm = TRUE), length.out = 100); a <- at; a[[x]] <- gr; if (!is.null(by) && is.null(a[[by]])) a[[by]] <- if (by %in% names(fit$xlevels)) fit$xlevels[[by]] else signif(unique(quantile(fit$data[[by]], c(.25, .5, .75), na.rm = TRUE, names = FALSE)), 3)
  P <- as.data.frame(tab_predict(fit, a, interval, conf.level)); lb <- if (is.null(by)) "All" else unique(as.character(P[[by]])); g <- if (is.null(by)) rep(1, nrow(P)) else match(as.character(P[[by]]), lb); K <- length(lb); cl <- ob_palette(K); pt <- points && fit$fam == "gaussian" && !cx; yl <- ylab %||% switch(fit$fam, binomial = paste0("Predicted probability", if (!is.null(fit[["event"]])) paste0(" (", fit$yname, " = ", fit[["event"]], ")")), gaussian = fit$yname, paste("Predicted mean:", fit$yname)); R <- range(P$Lower, P$Upper, P$Fit, if (pt) fit$y, na.rm = TRUE)
  .plot(function() { if (cx) { pv <- match(P[[x]], gr); of <- (g - (K + 1) / 2) * min(0.15, 0.5 / K); .canvas(c(0.5, length(gr) + 0.5), R, xlab %||% x, yl, title, NULL, .leg(lb, cl, "point"), seq_along(gr), gr, legend.title = by); segments(pv + of, P$Lower, pv + of, P$Upper, col = cl[g], lwd = 2); graphics::points(pv + of, P$Fit, pch = 16, cex = 1.4, col = cl[g]) } else { .canvas(range(gr), R, xlab %||% x, yl, title, NULL, .leg(lb, cl), legend.title = by); if (pt) graphics::points(z, fit$y, pch = 16, cex = 0.65, col = .fade(if (!is.null(by) && by %in% names(fit$xlevels)) cl[match(as.character(fit$data[[by]]), lb)] else .INK2, 0.35)); for (k in seq_len(K)) { i <- g == k; .band(P[[x]][i], P$Lower[i], P$Upper[i], cl[k]); lines(P[[x]][i], P$Fit[i], col = cl[k], lwd = 2.2) } } }) }
#' Diagnostic plots of a model
#'
#' Residuals against fitted values, normal Q-Q plot, scale-location plot and Cook's distance. For survival models martingale and Cox-Snell residuals are shown, for mixed
#' models the residuals and the random effects.
#' @param fit A fitted model.
#' @param which Panels to draw, 1 to 4.
#' @return An `ob_plot`.
#' @examples
#' plot_residuals(fit_lm(sbp1 ~ arm + sbp0 + age, trial))
#' @export
plot_residuals <- function(fit, which = NULL) {
  .need_class(fit, "ob_model", "a fit_*() function"); col <- ob_palette(1); sc <- function(a, b, xl, yl, ti, zero = TRUE, sm = TRUE) .plot(function() { .canvas(.spread(a), .spread(b), xl, yl, ti); if (zero) abline(h = 0, col = .AXIS, lty = 2); points(a, b, pch = 16, cex = 0.65, col = .fade(col, 0.55)); if (sm && length(unique(a)) > 5) lines(lowess(a, b), col = .PAL[2], lwd = 2) })
  if (inherits(fit, c("ob_cox", "ob_parametric"))) { r <- get_residuals(fit, "coxsnell"); k <- .km(rep(-Inf, nrow(r)), pmax(r$residual, 0), fit$d); lp <- if (inherits(fit, "ob_cox")) as.vector(fit$X %*% fit$coefficients) else as.vector(fit$X %*% fit$coefficients[seq_len(ncol(fit$X))]); m <- get_residuals(fit, "martingale")$residual; d <- get_residuals(fit, "deviance")$residual; L <- list(.plot(function() { u <- max(k$time[k$n.event > 0]); .canvas(c(0, u), c(0, max(k$cumhaz, u)), "Cox-Snell residual", "Cumulative hazard", "Cox-Snell residuals"); abline(0, 1, col = .AXIS, lty = 2); lines(.stepxy(c(0, k$time), c(0, k$cumhaz)), col = col, lwd = 2) }), if (length(unique(lp)) > 1) sc(lp, m, "Linear predictor", "Martingale residual", "Martingale residuals"), if (length(unique(lp)) > 1) sc(lp, d, "Linear predictor", "Deviance residual", "Deviance residuals"), sc(fit$t1, d, "Time", "Deviance residual", "Deviance residuals over time")); L <- Filter(Negate(is.null), L) }
  else if (!is.null(fit$random)) { r <- residuals.ob_model(fit, "pearson"); if (fit$fam == "gaussian") r <- r / fit$sigma; L <- list(sc(fit$fitted, r, "Fitted value", "Pearson residual", "Residuals vs fitted"), .plot(function() .draw_qq(r, "residuals", "Residuals")), .plot(function() .draw_qq(fit$random[, 1], "random intercepts", "Random intercepts"))); if (ncol(fit$random) > 1) L <- c(L, list(.plot(function() .draw_qq(fit$random[, 2], "random slopes", "Random slopes")))) }
  else if (inherits(fit, "ob_gee")) { r <- residuals.ob_model(fit, "pearson"); L <- list(sc(fit$fitted, r, "Fitted value", "Pearson residual", "Residuals vs fitted")) }
  else { r <- if (fit$fam == "gaussian") fit$y - fit$fitted else residuals.ob_model(fit, "deviance"); s <- residuals.ob_model(fit, "standardized"); ck <- residuals.ob_model(fit, "pearson")^2 * fit[["h"]] / (fit$disp * (1 - fit[["h"]])^2 * ncol(fit$X)); ck[!is.finite(ck) | 1 - fit[["h"]] < 1e-10] <- 0; cut <- 4 / fit$df.residual; L <- list(sc(fit$fitted, r, "Fitted value", if (fit$fam == "gaussian") "Residual" else "Deviance residual", "Residuals vs fitted"), .plot(function() .draw_qq(s, "standardised residuals", "Normal Q-Q")), sc(fit$fitted, sqrt(abs(s)), "Fitted value", "sqrt |standardised residual|", "Scale-location", FALSE), .plot(function() { n <- length(ck); .canvas(c(1, n), c(0, max(ck, cut)), "Observation", "Cook's distance", "Influence", paste0("Dashed: 4 / df = ", .num(cut, 3)), pad = c(0.02, 0)); segments(seq_len(n), 0, seq_len(n), ck, col = col, lwd = 1.4); abline(h = cut, col = .PAL[2], lty = 2); i <- head(order(-ck), 3); i <- i[ck[i] > cut]; if (length(i)) .ptx(i, ck[i], fit$rows[i], pos = 3, offset = 0.2, cex = 0.8) })) }
  if (!is.null(which)) { if (!all(which %in% seq_along(L))) .stop("'which' must be between 1 and ", length(L), "."); L <- L[which] }; if (length(L) == 1) L[[1]] else plot_grid(L, ncol = 2) }

#' ROC curve, calibration and classification plots
#'
#' `plot_roc()` draws one or more ROC curves with the AUC, `plot_calibration()` observed against predicted probabilities by risk group and `plot_confusion()` the
#' confusion matrix.
#' @param ... Results of [fit_diagnostic()] or logistic models; argument names become labels.
#' @param fit A logistic model.
#' @param x A result of [fit_diagnostic()] or [tab_classification()].
#' @param groups Number of risk groups.
#' @param title Title.
#' @return An `ob_plot`.
#' @examples
#' a <- fit_logistic(disease ~ marker, trial)
#' b <- fit_logistic(disease ~ marker + age + sex, trial)
#' plot_roc(Marker = a, "Marker, age, sex" = b)
#' plot_calibration(b)
#' plot_confusion(tab_classification(b))
#' @export
plot_roc <- function(..., title = NULL) {
  L <- list(...); if (length(L) == 1 && is.list(L[[1]]) && !inherits(L[[1]], "ob_result")) L <- L[[1]]; if (!length(L) || !all(vapply(L, inherits, NA, "ob_roc"))) .stop("Give results of fit_diagnostic() or logistic models."); R <- lapply(L, function(z) if (inherits(z, "ob_diagnostic")) list(r = z$roc, a = z$auc, c = c(1 - z$cells[["tn"]] / (z$cells[["tn"]] + z$cells[["fp"]]), z$cells[["tp"]] / (z$cells[["tp"]] + z$cells[["fn"]]))) else list(r = .roc(z$fitted, z$y), a = .auc(z$fitted, z$y, z$conf.level))); K <- length(L); cl <- ob_palette(K); nm <- names(L) %||% rep("", K); lab <- paste0(ifelse(nzchar(nm), paste0(nm, ": "), if (K > 1) paste0("Model ", seq_len(K), ": ") else ""), "AUC ", vapply(R, function(z) .ci(z$a[[1]], z$a[[3]], z$a[[4]], 3), ""))
  .plot(function() { .canvas(c(0, 1), c(0, 1), "1 - Specificity", "Sensitivity", title, if (K == 1) lab, if (K > 1) list(labels = lab, cols = cl, type = "line"), vgrid = TRUE, asp = NA); segments(0, 0, 1, 1, col = .AXIS, lty = 2); for (k in seq_len(K)) { lines(R[[k]]$r$FPR, R[[k]]$r$TPR, col = cl[k], lwd = 2.4); if (!is.null(R[[k]]$c)) points(R[[k]]$c[1], R[[k]]$c[2], pch = 21, bg = cl[k], col = "white", cex = 1.6, lwd = 1.4) } }, 5, 5 + (K > 1) * 0.3 * K) }
#' @rdname plot_roc
#' @export
plot_calibration <- function(fit, groups = 10, title = NULL) { if (!inherits(fit, "ob_glm") || fit$fam != "binomial") .stop("'fit' must be a logistic model."); C <- .calib(fit$fitted, fit$y, groups); m <- max(C$Upper, C$Predicted) * 1.02; m <- min(1, m); col <- ob_palette(1); l <- lowess(fit$fitted, fit$y, iter = 0); .plot(function() { .canvas(c(0, m), c(0, m), "Predicted probability", "Observed proportion", title, "Points: risk groups with exact 95% intervals; line: smoothed", vgrid = TRUE); abline(0, 1, col = .AXIS, lty = 2); lines(l$x, pmin(pmax(l$y, 0), 1), col = .PAL[2], lwd = 2); segments(C$Predicted, C$Lower, C$Predicted, pmin(C$Upper, m), col = col, lwd = 1.6); points(C$Predicted, C$Observed, pch = 16, col = col, cex = 1.3) }, 5, 5) }
#' @rdname plot_roc
#' @export
plot_confusion <- function(x, title = NULL) { if (!inherits(x, "ob_result") || is.null(x$cells)) .stop("'x' must come from fit_diagnostic() or tab_classification()."); c <- x$cells; N <- sum(c); .plot(function() { .canvas(c(0.5, 2.5), c(0.5, 2.5), "Reference", "Prediction", title, NULL, NULL, 1:2, c("Positive", "Negative"), 2:1, c("Positive", "Negative"), grid = FALSE, pad = c(0, 0)); g <- list(c(1, 2, "tp", "True positive"), c(2, 2, "fp", "False positive"), c(1, 1, "fn", "False negative"), c(2, 1, "tn", "True negative")); for (z in g) { x0 <- as.numeric(z[1]); y0 <- as.numeric(z[2]); good <- z[3] %in% c("tp", "tn"); rect(x0 - 0.49, y0 - 0.49, x0 + 0.49, y0 + 0.49, col = if (good) .tint(.PAL[1], 0.72) else .tint(.PAL[2], 0.72), border = NA); .ptx(x0, y0 + 0.08, c[[z[3]]], cex = 1.7, font = 2); .ptx(x0, y0 - 0.17, sprintf("%s (%.1f%%)", z[4], 100 * c[[z[3]]] / N), cex = 0.9) } }, 5, 4) }
#' Risk ratio and odds ratio for the same data
#'
#' Teaching figure: how the risk ratio and the odds ratio change with the event risk of the first group, and how wide their confidence intervals are for the given
#' sample sizes.
#' @param p0 Event risk of the reference group.
#' @param p1 Event risk of the first group to be marked.
#' @param n1,n0 Sample sizes of the first and the reference group.
#' @param conf.level Confidence level.
#' @return An `ob_plot`.
#' @examples
#' plot_rr_or(p0 = 0.2, p1 = 0.4, n1 = 100, n0 = 100)
#' @export
plot_rr_or <- function(p0 = 0.2, p1 = 0.4, n1 = 100, n0 = 100, conf.level = 0.95) { if (any(c(p0, p1) <= 0 | c(p0, p1) >= 1) || any(c(n1, n0) < 1)) .stop("Risks must lie between 0 and 1 and sample sizes must be positive."); q <- qnorm((1 + conf.level) / 2); f <- function(p) list(rr = p / p0, or = p / (1 - p) / (p0 / (1 - p0)), sr = sqrt((1 - p) / (n1 * p) + (1 - p0) / (n0 * p0)), so = sqrt(1 / (n1 * p * (1 - p)) + 1 / (n0 * p0 * (1 - p0)))); g <- seq(0.02, 0.95, 0.005); z <- f(g); m <- f(p1); yl <- c(0.05, 60); .plot(function() { cl <- ob_palette(2); .canvas(c(0, 1), yl, "Event risk in the first group", "Ratio (log scale)", NULL, paste0("Reference risk ", p0, "; at ", p1, ": RR ", .num(m$rr), ", OR ", .num(m$or)), list(labels = c("Risk ratio", "Odds ratio"), cols = cl, type = "line"), log = "y"); .cl <- function(v) pmin(pmax(v, yl[1]), yl[2]); .band(g, .cl(z$rr * exp(-q * z$sr)), .cl(z$rr * exp(q * z$sr)), cl[1]); .band(g, .cl(z$or * exp(-q * z$so)), .cl(z$or * exp(q * z$so)), cl[2]); abline(h = 1, col = .AXIS, lty = 2); segments(p1, yl[1], p1, yl[2], col = .AXIS, lty = 3); lines(g, z$rr, col = cl[1], lwd = 2.3); lines(g, z$or, col = cl[2], lwd = 2.3); points(c(p1, p1), c(m$rr, m$or), pch = 21, bg = cl, col = "white", cex = 1.6) }) }
