.PAL <- c("#257de0", "#f47230", "#00b894", "#f2a600", "#ee7fac", "#008a17", "#6a4ce2", "#ec4647")
.opt <- new.env(parent = emptyenv()); .opt$palette <- .PAL; .opt$family <- ""; .opt$base_size <- 11; .opt$grid <- TRUE
.INK <- "#191919"; .INK2 <- "#5c5c5c"; .GRID <- "#e9e9e9"; .AXIS <- "#8a8a8a"; .BLUE <- "#257de0"
#' Figure settings and colours
#'
#' `ob_theme()` changes the default look of all figures for the session; called without arguments it returns the current settings.
#' `ob_palette()` returns the categorical colours in fixed order.
#' @param base_size Base font size in points.
#' @param family Font family, for example `"Malgun Gothic"` or `"AppleGothic"` for Korean labels.
#' @param palette A vector of colours or one of `"omni"`, `"okabe_ito"`, `"sky"`, `"sage"`, `"warm"`, `"gray"`.
#' @param grid Draw horizontal grid lines?
#' @param n Number of colours.
#' @return `ob_theme()` returns the previous settings invisibly; `ob_palette()` a character vector.
#' @examples
#' ob_palette(3)
#' old <- ob_theme(palette = "okabe_ito")
#' plot_dist(trial, "arm")
#' do.call(ob_theme, old)
#' @export
ob_theme <- function(base_size = NULL, family = NULL, palette = NULL, grid = NULL) {
  old <- as.list(.opt); if (is.null(base_size) && is.null(family) && is.null(palette) && is.null(grid)) return(old)
  if (!is.null(palette) && length(palette) == 1 && palette %in% names(.palettes)) palette <- .palettes[[palette]]
  if (!is.null(palette)) { col2rgb(palette); .opt$palette <- palette }; if (!is.null(base_size)) .opt$base_size <- base_size; if (!is.null(family)) .opt$family <- family; if (!is.null(grid)) .opt$grid <- grid; invisible(old)
}
.palettes <- list(omni = .PAL, okabe_ito = c("#0072B2", "#E69F00", "#009E73", "#CC79A7", "#56B4E9", "#D55E00", "#F0E442", "#000000"), sky = c("#3182BD", "#74C5C2", "#6BAED6", "#536FA3", "#9ECAE1", "#3F8792", "#8C9BC5", "#B9DCEB"),
  sage = c("#86A789", "#D7BA83", "#789EAA", "#C4A4AE", "#B7C99C", "#9A88B5", "#D6A28C", "#78928B"), warm = c("#E5AA95", "#E9CA91", "#C1B3D4", "#B4C8AD", "#E8B7C3", "#B7C5D2", "#D6B29B", "#C7AFCA"), gray = c("#333333", "#8C8C8C", "#B8B8B8", "#5E5E5E", "#A2A2A2", "#D6D6D6", "#474747", "#767676"))
#' @rdname ob_theme
#' @export
ob_palette <- function(n = 8) { p <- .opt$palette; if (n <= length(p)) p[seq_len(n)] else colorRampPalette(p)(n) }
.fade <- function(col, a = 0.2) adjustcolor(col, alpha.f = a)
.tint <- function(col, w = 0.8) { x <- col2rgb(col); rgb(t(x * (1 - w) + 255 * w), maxColorValue = 255) }

#' Figures
#'
#' `plot_*()` functions return an `ob_plot`. Printing draws it with base graphics; [save_figure()] writes it to a file.
#' `plot_grid()` arranges several figures on one page.
#' @param x,... Figures. `plot_grid()` also accepts a list of figures.
#' @param ncol Number of columns.
#' @param width,height Size of the page in inches used by [save_figure()].
#' @return An `ob_plot`.
#' @examples
#' p1 <- plot_dist(trial, "age")
#' p2 <- plot_dist(trial, "arm")
#' plot_grid(p1, p2)
#' @name ob_plot
NULL
.plot <- function(draw, width = 6.5, height = 4.5) structure(list(draw = draw, width = width, height = height), class = "ob_plot")
#' @rdname ob_plot
#' @export
print.ob_plot <- function(x, ...) { op <- par(no.readonly = TRUE); on.exit({ layout(1); suppressWarnings(par(op)) }); .setpar(); x$draw(); invisible(x) }
#' @rdname ob_plot
#' @export
plot.ob_plot <- function(x, ...) print(x)
.setpar <- function() par(family = .opt$family, ps = .opt$base_size, cex = 1, las = 1, tcl = -0.25, mgp = c(2.2, 0.45, 0), col.axis = .INK2, col.lab = .INK, fg = .AXIS, xpd = FALSE, lend = 1)
#' @rdname ob_plot
#' @export
plot_grid <- function(..., ncol = NULL, width = NULL, height = NULL) {
  p <- list(...); p <- unlist(lapply(p, function(z) if (inherits(z, "ob_plot")) list(z) else z), recursive = FALSE); if (!length(p) || !all(vapply(p, inherits, NA, "ob_plot"))) .stop("Only figures of this package can be arranged.")
  n <- length(p); nc <- ncol %||% ceiling(sqrt(n)); nr <- ceiling(n / nc)
  .plot(function() { layout(matrix(c(seq_len(n), rep(0, nr * nc - n)), nr, byrow = TRUE)); for (z in p) { .setpar(); z$draw() } }, width %||% min(4.4 * nc, 12), height %||% min(3.6 * nr, 14))
}

# Drawing surface: title, subtitle and legend above the panel, thin axes, recessive grid.
# leg = list(labels, cols, type) with type "line", "fill" or "point".
.canvas <- function(xlim, ylim, xlab = "", ylab = "", title = NULL, subtitle = NULL, leg = NULL, xat = NULL, xlabs = NULL, yat = NULL, ylabs = NULL, xaxt = TRUE, yaxt = TRUE,
                    grid = .opt$grid, vgrid = FALSE, log = "", left = NULL, right = 0.8, bottom = NULL, pad = c(0.02, 0.03), legend.title = NULL, asp = NA, top = 0) {
  lh <- .csi(); fw <- par("fin")[1]; rows <- if (is.null(leg)) list() else { w <- nchar(leg$labels, "width") * 0.075 * par("ps") / 11 + 0.42; off <- if (is.null(legend.title)) 0 else nchar(legend.title, "width") * 0.08 + 0.15
    r <- integer(length(w)); k <- 1; cur <- off; for (i in seq_along(w)) { if (cur + w[i] > fw - 0.9 && cur > off) { k <- k + 1; cur <- 0 }; r[i] <- k; cur <- cur + w[i] }; split(seq_along(w), r) }
  yl <- if (yaxt) { a <- yat %||% pretty(ylim, 5); ylabs %||% if (is.numeric(a)) format(a, trim = TRUE) else a } else ""
  mL <- left %||% (1.1 + 0.52 * max(nchar(yl, "width")) + if (nzchar(ylab)) 1.4 else 0); if (is.null(left) && nzchar(ylab)) mL <- max(mL, 3.4)
  mT <- top + 0.7 + (!is.null(title)) * 1.4 + (!is.null(subtitle)) * 1.2 + 1.25 * length(rows) + (length(rows) > 0) * 0.2; par(mar = c(bottom %||% (if (nzchar(xlab)) 3.5 else 2.2), mL, mT, right)); plot.new()
  ex <- function(l, p) if (length(p) == 1) l + c(-1, 1) * p * diff(l) else l
  if (!grepl("x", log)) xlim <- ex(xlim, pad[1]); if (!grepl("y", log)) ylim <- ex(ylim, pad[2]); plot.window(xlim, ylim, log = log, xaxs = "i", yaxs = "i", asp = asp); u <- par("usr")
  ya <- yat %||% if (grepl("y", log)) .logticks(ylim) else pretty(ylim, 5); xa <- xat %||% if (grepl("x", log)) .logticks(xlim) else pretty(xlim, 6); inx <- function(a, l) a >= min(l) - 1e-9 * diff(range(l)) & a <= max(l) + 1e-9 * diff(range(l)); ky <- inx(ya, ylim); kx <- inx(xa, xlim)
  if (grid && yaxt) abline(h = ya[ky], col = .GRID, lwd = 0.8); if (vgrid) abline(v = xa[kx], col = .GRID, lwd = 0.8)
  if (xaxt) axis(1, xa[kx], if (is.null(xlabs)) format(xa[kx], trim = TRUE, drop0trailing = TRUE) else xlabs[kx], lwd = 0, lwd.ticks = 0.8, col.ticks = .AXIS, gap.axis = 0.15)
  if (yaxt) axis(2, ya[ky], if (is.null(ylabs)) format(ya[ky], trim = TRUE) else ylabs[ky], lwd = 0, lwd.ticks = if (is.null(ylabs)) 0.8 else 0, col.ticks = .AXIS, gap.axis = 0)
  segments(grconvertX(0, "npc"), grconvertY(0, "npc"), grconvertX(1, "npc"), grconvertY(0, "npc"), col = .AXIS, xpd = NA, lwd = 0.9)
  if (nzchar(xlab)) mtext(xlab, 1, 2.1, col = .INK); if (nzchar(ylab)) mtext(ylab, 2, mL - 1.2, las = 0, col = .INK)
  top <- mT - 0.2; x0 <- grconvertX(0, "npc", "inches"); y1 <- grconvertY(1, "npc", "inches"); ln <- function(k) y1 + k * lh
  tx <- function(s, line, font = 1, col = .INK, cex = 1) text(grconvertX(x0, "inches"), grconvertY(ln(line), "inches"), s, adj = c(0, 0.5), font = font, col = col, cex = cex, xpd = NA)
  if (!is.null(title)) { top <- top - 0.75; tx(title, top, 2, cex = 1.08); top <- top - 0.6 }; if (!is.null(subtitle)) { top <- top - 0.5; tx(subtitle, top, col = .INK2, cex = 0.95); top <- top - 0.6 }
  for (r in seq_along(rows)) { top <- top - 0.6; x <- x0; if (r == 1 && !is.null(legend.title)) { tx(legend.title, top, col = .INK2, cex = 0.95); x <- x + strwidth(legend.title, "inches", cex = 0.95) + 0.12 }
    for (i in rows[[r]]) { yy <- grconvertY(ln(top), "inches"); X <- function(z) grconvertX(z, "inches")
      switch(leg$type, line = segments(X(x), yy, X(x + 0.22), yy, col = leg$cols[i], lwd = 2.4, lty = (leg$lty %||% rep(1, 99))[i], xpd = NA), fill = rect(X(x + 0.05), grconvertY(ln(top) - 0.06, "inches"), X(x + 0.18), grconvertY(ln(top) + 0.06, "inches"), col = leg$cols[i], border = NA, xpd = NA),
        point = points(X(x + 0.11), yy, pch = (leg$pch %||% rep(16, 99))[i], col = leg$cols[i], cex = 1.1, xpd = NA)); text(X(x + 0.28), yy, leg$labels[i], adj = c(0, 0.5), col = .INK, cex = 0.95, xpd = NA); x <- x + 0.28 + strwidth(leg$labels[i], "inches", cex = 0.95) + 0.18 }; top <- top - 0.65 }
  invisible(u)
}
.csi <- function() par("ps") * par("cex") * 1.2 / 72   # height of a margin line in inches, valid before the first plot.new()
.logticks <- function(l) { l <- range(l); a <- c(outer(c(1, 2, 5), 10^(floor(log10(l[1])) : ceiling(log10(l[2]))))); a <- sort(a[a >= l[1] * 0.999 & a <= l[2] * 1.001]); if (length(a) > 9) { b <- a[abs(log10(a) - round(log10(a))) < 1e-9]; if (length(b) > 2) a <- b }; if (length(a) < 3) { b <- pretty(l, 5); a <- b[b > 0 & b >= l[1] & b <= l[2]] }; a }
.leg <- function(labels, cols, type = "line", ...) if (length(labels) > 1) list(labels = as.character(labels), cols = cols, type = type, ...)
.band <- function(x, lo, hi, col, a = 0.16) { ok <- is.finite(x) & is.finite(lo) & is.finite(hi); if (sum(ok) > 1) polygon(c(x[ok], rev(x[ok])), c(lo[ok], rev(hi[ok])), col = .fade(col, a), border = NA) }
.stepxy <- function(x, y) { n <- length(x); if (n < 2) return(list(x = x, y = y)); i <- rep(seq_len(n), each = 2)[-1]; j <- rep(seq_len(n), each = 2)[-2 * n]; list(x = x[i], y = y[j]) }
.kde <- function(x, n = 256, cut = 2) { s <- min(sd(x), diff(quantile(x, c(.25, .75), names = FALSE)) / 1.34); if (s <= 0) s <- sd(x); h <- 0.9 * s * length(x)^-0.2; g <- seq(min(x) - cut * h, max(x) + cut * h, length.out = n)
  y <- vapply(g, function(z) mean(dnorm((z - x) / h)) / h, 0); list(x = g, y = y) }
.jit <- function(n, a = 0.12) ((seq_len(n) * 0.6180339887) %% 1 - 0.5) * 2 * a
.spread <- function(v) { r <- range(v, finite = TRUE); if (diff(r) == 0) r + c(-1, 1) * max(abs(r[1]) * 0.05, 0.5) else r }
.box <- function(x, at, w, col, horiz = FALSE, out = TRUE) { q <- quantile(x, c(.25, .5, .75), names = FALSE); i <- q[3] - q[1]; k <- range(x[x >= q[1] - 1.5 * i & x <= q[3] + 1.5 * i]); o <- if (out) x[x < k[1] | x > k[2]]
  R <- function(a, b, c, d, ...) if (horiz) rect(b, a, d, c, ...) else rect(a, b, c, d, ...); S <- function(a, b, c, d, ...) if (horiz) segments(b, a, d, c, ...) else segments(a, b, c, d, ...)
  S(at, k[1], at, q[1], col = col, lwd = 1.3); S(at, q[3], at, k[2], col = col, lwd = 1.3); R(at - w, q[1], at + w, q[3], col = .tint(col, 0.72), border = col, lwd = 1.3); S(at - w, q[2], at + w, q[2], col = col, lwd = 2.6)
  if (length(o)) if (horiz) points(o, rep(at, length(o)), pch = 16, cex = 0.55, col = .fade(col, 0.6)) else points(rep(at, length(o)), o, pch = 16, cex = 0.55, col = .fade(col, 0.6)) }
