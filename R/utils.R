#' omnibio: self-contained biostatistics
#'
#' Functions follow a verb-first naming scheme shared with omnimeta and omnisurv: `fit_*()` estimate, `test_*()` test hypotheses,
#' `tab_*()` build tables, `plot_*()` build figures and `export_*()` write files. Tests and models are computed by the package itself.
#' From the packages that come with R only numerical building blocks are used: probability distributions, random numbers, matrix
#' decompositions, optimisers, the formula parser and the graphics devices.
#'
#' @keywords internal
#' @importFrom stats as.formula formula terms model.frame model.matrix model.response delete.response complete.cases na.omit
#'   setNames quantile median sd var cov cor ave approx approxfun reformulate runif rnorm rbinom rchisq rexp rweibull rpois update
#'   pnorm qnorm dnorm pt qt dt pf qf df pchisq qchisq dchisq pbinom dbinom qbeta pgamma qgamma dgamma dhyper pwilcox qwilcox
#'   psignrank qsignrank ptukey qtukey dpois dnbinom plogis qlogis dlogis optim nlminb optimize uniroot integrate p.adjust aggregate
#'   coef vcov residuals fitted predict logLik nobs AIC BIC confint r2dtable lowess model.offset contr.sum contr.treatment
#'   .getXlevels ppoints rmultinom
#' @importFrom graphics par axis box plot.new plot.window lines points segments rect polygon text mtext abline title layout
#'   strwidth strheight grconvertX grconvertY arrows
#' @importFrom grDevices col2rgb rgb colorRampPalette dev.off png tiff pdf svg jpeg cairo_pdf adjustcolor xy.coords
#' @importFrom utils head tail combn read.delim write.csv browseURL packageVersion capture.output modifyList
"_PACKAGE"

`%||%` <- function(a, b) if (is.null(a)) b else a
.stop <- function(...) stop(paste0(...), call. = FALSE)
.warn <- function(...) warning(paste0(...), call. = FALSE)
.need_level <- function(x) if (!is.numeric(x) || length(x) != 1 || is.na(x) || x <= 0 || x >= 1)
  .stop("'conf.level' must be a single number between 0 and 1.")
.deparse1 <- function(x) paste(deparse(x, width.cutoff = 500L), collapse = " ")
.varies <- function(x, id) any(tapply(as.character(x), as.character(id), function(z) length(unique(z))) > 1)   # does x change within an id?
.fun_label <- function(f, x) { b <- body(f); s <- if (!is.null(b)) .deparse1(b); if (is.null(s) || grepl("^\\.(Call|External|Internal|C)\\(", s)) { s <- if (is.call(x) && identical(x[[1]], as.name("function")) || is.null(x)) "time" else paste0(if (is.character(x)) x else .deparse1(x), "(t)") }; s }
.bq <- function(v) ifelse(make.names(v) == v, v, paste0("`", v, "`"))
.vars <- function(x) if (is.null(x)) character() else if (inherits(x, "formula")) all.vars(x) else as.character(x)
.has <- function(data, v) { m <- setdiff(v, names(data)); if (length(m)) .stop("Variable(s) not found in data: ", paste(m, collapse = ", ")) }
.df <- function(data) { if (missing(data) || is.null(data)) .stop("'data' must be supplied."); as.data.frame(data, stringsAsFactors = FALSE) }
.fac <- function(x) if (is.factor(x)) droplevels(x) else factor(x)
.is_cat <- function(x) is.factor(x) || is.character(x) || is.logical(x)
.rb <- function(l) { l <- Filter(Negate(is.null), l); if (!length(l)) return(NULL); o <- do.call(rbind, l); rownames(o) <- NULL; o }
.pct <- function(level) paste0(format(100 * level), "%")

.with_seed <- function(seed, expr) {
  if (is.null(seed)) return(force(expr))
  old <- if (exists(".Random.seed", envir = globalenv(), inherits = FALSE)) get(".Random.seed", envir = globalenv())
  on.exit(if (is.null(old)) suppressWarnings(rm(".Random.seed", envir = globalenv())) else assign(".Random.seed", old, envir = globalenv()))
  set.seed(seed); force(expr)
}

# Symmetric inverse with a clear message when the design is not of full rank.
.sinv <- function(A, what = "The information matrix") {
  r <- tryCatch(chol2inv(chol(A)), error = function(e) tryCatch(solve(A), error = function(e) .stop(what, " is singular. Check for collinear or empty terms.")))
  dimnames(r) <- dimnames(A); r
}
# Central-difference gradient and Hessian with one Richardson step.
.grad <- function(f, x, h = 1e-4 * pmax(abs(x), 1)) vapply(seq_along(x), function(i) { e <- replace(numeric(length(x)), i, h[i])
  (8 * (f(x + e / 2) - f(x - e / 2)) - (f(x + e) - f(x - e))) / (6 * h[i]) }, numeric(1))
.hess <- function(f, x, h = 1e-3 * pmax(abs(x), 1)) {
  one <- function(h) { p <- length(x); H <- matrix(0, p, p); f0 <- f(x); E <- diag(h, p)
    for (i in seq_len(p)) { H[i, i] <- (f(x + E[i, ]) - 2 * f0 + f(x - E[i, ])) / h[i]^2
      for (j in seq_len(i - 1)) H[i, j] <- H[j, i] <- (f(x + E[i, ] + E[j, ]) - f(x + E[i, ] - E[j, ]) - f(x - E[i, ] + E[j, ]) + f(x - E[i, ] - E[j, ])) / (4 * h[i] * h[j]) }
    H }
  (4 * one(h / 2) - one(h)) / 3
}

# ---- number formatting ----------------------------------------------------------------------------------------------------------
.num <- function(x, digits = 2) { x <- as.numeric(x)
  out <- formatC(x, format = "f", digits = digits, big.mark = ""); out[is.na(x)] <- ""
  i <- !is.na(x) & is.infinite(x); out[i] <- ifelse(x[i] > 0, "Inf", "-Inf")
  z <- grepl("^-0\\.?0*$", out); out[z] <- sub("^-", "", out[z]); out
}
.pval <- function(p, digits = 3) { lim <- 10^-digits
  ifelse(is.na(p), "", ifelse(p < lim, paste0("<", formatC(lim, format = "f", digits = digits)), formatC(p, format = "f", digits = digits))) }
.ptext <- function(p) { s <- .pval(p); ifelse(grepl("^<", s), paste0("p ", sub("<", "< ", s)), paste0("p = ", s)) }
.ci <- function(est, lo, hi, digits = 2) { out <- paste0(.num(est, digits), " (", .num(lo, digits), " to ", .num(hi, digits), ")"); out[is.na(est)] <- ""
  i <- !is.na(est) & (is.na(lo) | is.na(hi)); out[i] <- .num(est[i], digits); out }
# Ordinary numbers get three decimals, very small ones keep two significant digits.
.auto <- function(v, digits = 3) {
  if (all(is.na(v) | (is.finite(v) & abs(v - round(v)) < 1e-9 & abs(v) < 1e15))) return(ifelse(is.na(v), "", format(round(v), trim = TRUE, scientific = FALSE)))
  o <- .num(v, digits); s <- !is.na(v) & v != 0 & abs(v) < 10^-digits; o[s] <- formatC(v[s], format = "g", digits = 2)
  b <- !is.na(v) & is.finite(v) & abs(v) >= 1e6; o[b] <- formatC(v[b], format = "g", digits = 4); o
}

# ---- table class ----------------------------------------------------------------------------------------------------------------
#' Result tables
#'
#' All tables of the package are `ob_table` objects: data frames that hold the unrounded numbers and carry a title and notes. Printing
#' and exporting show a formatted version; `as.data.frame()` returns the numbers and `as_display()` the formatted text.
#'
#' @param x A data frame (`ob_table()`) or an `ob_table`.
#' @param title Table title.
#' @param notes Character vector of footnotes.
#' @param display Optional data frame with a formatted version of `x`.
#' @param digits Decimal places of the formatted version.
#' @param row.names,optional,... Passed on for compatibility with the generic.
#' @return `ob_table()` returns a data frame of class `ob_table`; `as_display()` a character data frame.
#' @examples
#' t <- tab_describe(trial, c("age", "sbp0"))
#' t
#' as.data.frame(t)$Mean
#' as_display(t)
#' ob_table(data.frame(Group = c("A", "B"), p_value = c(0.0002, 0.41)), title = "Example")
#' @export
ob_table <- function(x, title = "", notes = NULL, display = NULL, digits = 3) {
  x <- as.data.frame(x, stringsAsFactors = FALSE, check.names = FALSE); rownames(x) <- NULL
  if (!is.null(display)) { display <- as.data.frame(display, stringsAsFactors = FALSE, check.names = FALSE); rownames(display) <- NULL }
  structure(x, title = title, notes = notes, display = display, digits = digits, class = c("ob_table", "data.frame"))
}
#' @rdname ob_table
#' @export
as_display <- function(x, digits = NULL) {
  if (!is.data.frame(x)) .stop("'x' must be a table.")
  d <- attr(x, "display"); if (!is.null(d) && nrow(d) == nrow(x) && is.null(digits)) return(d)
  digits <- digits %||% attr(x, "digits") %||% 3; y <- as.data.frame(x)
  y[] <- lapply(names(y), function(n) { v <- y[[n]]
    if (is.numeric(v)) { if (grepl("^(p|p_.*|.*_p)$", n)) .pval(v) else .auto(v, digits) } else { v <- as.character(v); v[is.na(v)] <- ""; if (n %in% c("Term", "Source")) .bt(v) else v } })
  y
}
#' @rdname ob_table
#' @param max_rows Largest number of rows to print.
#' @export
print.ob_table <- function(x, digits = NULL, max_rows = 40, ...) {
  if (nzchar(attr(x, "title") %||% "")) cat(attr(x, "title"), "\n", sep = "")
  y <- as_display(x, digits); n <- nrow(y); if (n > max_rows) y <- y[seq_len(max_rows), , drop = FALSE]
  if (!is.null(attr(x, "blocks"))) .print_blocks(y, attr(x, "blocks")) else if (n && ncol(y)) .print_text(y, vapply(as.data.frame(x), is.numeric, NA)) else cat("(empty)\n")
  if (n > max_rows) cat("... ", n - max_rows, " more rows\n", sep = "")
  for (z in attr(x, "notes")) cat(paste(strwrap(z, 110, prefix = "  ", initial = "Note: "), collapse = "\n"), "\n", sep = "")
  invisible(x)
}
# Tables of sentences are printed as short paragraphs.
.wrap <- function(s, width, indent) { w <- strsplit(s, " ", fixed = TRUE)[[1]]; o <- character(); cur <- ""; for (k in w) { t <- if (nzchar(cur)) paste(cur, k) else k; if (nchar(t, "width") > width && nzchar(cur)) { o <- c(o, cur); cur <- k } else cur <- t }; paste(c(o, cur), collapse = paste0("\n", strrep(" ", indent))) }
.print_blocks <- function(y, type) { wd <- min(getOption("width"), 110); for (i in seq_len(nrow(y))) if (type == "tests") cat(i, ". ", y$Test[i], if (nzchar(y$p_value[i])) paste0("  (p ", if (grepl("^<", y$p_value[i])) sub("<", "< ", y$p_value[i]) else paste("=", y$p_value[i]), ")"), "\n   H0: ", .wrap(y$H0[i], wd - 7, 7), "\n   H1: ", .wrap(y$H1[i], wd - 7, 7), "\n   ", .wrap(paste0(y$Decision[i], if (nzchar(y$Interpretation[i])) paste0(". ", y$Interpretation[i], ".")), wd - 3, 3), "\n", sep = "") else cat("- ", y[[1]][i], ": ", .wrap(y[[2]][i], wd - 4, 2), "\n", sep = "") }
# Aligned text output: words to the left, numbers to the right; wide characters are counted by display width.
.print_text <- function(y, right = NULL) {
  y[] <- lapply(y, function(v) { v <- as.character(v); v[is.na(v)] <- ""; v })
  if (length(right) != ncol(y)) right <- vapply(y, function(v) all(grepl("^[<>]?-?[0-9.]*(e[-+][0-9]+)?$|^-?Inf$", v)), NA)
  pad <- function(s, w, r) { k <- strrep(" ", pmax(0, w - nchar(s, "width"))); if (r) paste0(k, s) else paste0(s, k) }
  cols <- lapply(seq_along(y), function(j) { s <- c(names(y)[j], y[[j]]); pad(s, max(nchar(s, "width")), right[j]) })
  w <- vapply(cols, function(s) nchar(s[1], "width"), 1) + 1; lim <- getOption("width"); i <- 1; first <- TRUE
  while (i <= length(cols)) { base <- if (first) 0 else w[1]; k <- i; tot <- base + w[i]; while (k < length(cols) && (tot + w[k + 1] <= lim || (first && k == 1))) { k <- k + 1; tot <- tot + w[k] }
    use <- c(if (!first) 1, i:k); cat(sub(" +$", "", do.call(paste, c(cols[use]))), sep = "\n"); cat("\n"[k < length(cols)]); i <- k + 1; first <- FALSE }
}
#' @rdname ob_table
#' @export
as.data.frame.ob_table <- function(x, row.names = NULL, optional = FALSE, ...) {
  attr(x, "title") <- attr(x, "notes") <- attr(x, "display") <- attr(x, "digits") <- attr(x, "blocks") <- attr(x, "conf.level") <- NULL; class(x) <- "data.frame"; x }
#' @export
`[.ob_table` <- function(x, ...) { y <- NextMethod(); if (is.data.frame(y)) { attr(y, "display") <- NULL; attr(y, "blocks") <- NULL; attr(y, "title") <- attr(x, "title"); attr(y, "notes") <- attr(x, "notes"); attr(y, "conf.level") <- attr(x, "conf.level") }; y }

# ---- result class ---------------------------------------------------------------------------------------------------------------
#' Results of tests and models
#'
#' `test_*()` and `fit_*()` functions return an `ob_result`: a list with the element `tables`, a named list of result tables. Printing
#' shows the main tables, `summary()` shows all of them, `as.data.frame()` returns the first one and `plot()` draws the default figure.
#'
#' @param x,object A result.
#' @param all Print every table?
#' @param row.names,optional Passed on for compatibility with the generic.
#' @param ... Arguments of the figure for `plot()`; ignored otherwise.
#' @return `all_tables()` and `all_plots()` return named lists.
#' @examples
#' r <- test_t(change ~ arm, trial, groups = c("High", "Placebo"))
#' r
#' names(all_tables(r))
#' r$tables$Test$p_value
#' names(all_plots(r))
#' @name ob_result
NULL
.res <- function(class, title, tables, notes = NULL, hyp = NULL, show = NULL, ...) {
  tables <- Filter(Negate(is.null), tables)
  for (n in names(tables)) { if (!inherits(tables[[n]], "ob_table")) tables[[n]] <- ob_table(tables[[n]]); if (!nzchar(attr(tables[[n]], "title") %||% "")) attr(tables[[n]], "title") <- n }
  structure(list(title = title, tables = tables, notes = notes, hyp = hyp, show = show %||% names(tables), ...), class = c(class, "ob_result"))
}
# A result that also carries the elements of a fitted model.
.with <- function(m, ...) { r <- .res(...); k <- class(r); structure(c(unclass(r), m), class = k) }
.hyp <- function(key, label, p, stat = NA_real_, kind = NA_character_, df1 = NA_real_, df2 = NA_real_) if (length(p)) data.frame(key = key, label = ifelse(key == "normality" & !grepl("Shapiro", label), paste("Shapiro-Wilk:", label), as.character(label)), stat = as.numeric(stat), kind = kind,
  df1 = as.numeric(df1), df2 = as.numeric(df2), p = as.numeric(p), stringsAsFactors = FALSE)
#' @rdname ob_result
#' @export
print.ob_result <- function(x, all = FALSE, ...) {
  cat(x$title, "\n", strrep("-", min(nchar(x$title, "width"), 80)), "\n", sep = ""); for (n in if (all) names(x$tables) else intersect(x$show, names(x$tables))) { print(x$tables[[n]]); cat("\n") }
  for (z in x$notes) cat(paste(strwrap(z, 110, prefix = "  ", initial = "Note: "), collapse = "\n"), "\n", sep = "")
  hid <- setdiff(names(x$tables), x$show); if (!all && length(hid)) cat("More tables in $tables: ", paste(hid, collapse = ", "), "\n", sep = "")
  invisible(x)
}
#' @rdname ob_result
#' @export
summary.ob_result <- function(object, ...) print(object, all = TRUE)
#' @rdname ob_result
#' @export
as.data.frame.ob_result <- function(x, row.names = NULL, optional = FALSE, ...) as.data.frame(x$tables[[x$main %||% 1L]])
#' @rdname ob_result
#' @export
all_tables <- function(x) { if (inherits(x, "ob_table")) return(list(Table = x)); if (!inherits(x, "ob_result")) .stop("'x' must be a result of a test_*() or fit_*() function."); x$tables }

.need_class <- function(x, cls, from, arg = "fit") if (!inherits(x, cls)) .stop("'", arg, "' must come from ", from, ".")

# ---- formulas and data ----------------------------------------------------------------------------------------------------------
.fenv <- function(formula) { e <- environment(formula) %||% globalenv(); list2env(list(Surv = Surv), parent = e) }
.check_formula <- function(f, two = TRUE) if (!inherits(f, "formula") || (two && length(f) != 3)) .stop("A formula such as outcome ~ group is needed.")

# Terms that are expressions, such as cut(age, 3) or (age > 60), are evaluated and stored as columns named after the expression, so that
# functions that work with variable names see the values the user asked for. `only` limits this to the arguments of one function.
.expand <- function(formula, data, lhs = FALSE, only = NULL) {
  data <- .df(data); env <- environment(formula) %||% globalenv(); val <- function(e) { while (is.call(e) && identical(e[[1]], as.name("("))) e <- e[[2]]; if (is.name(e) || !is.call(e)) return(e); n <- .deparse1(e); if (!n %in% names(data)) { v <- eval(e, data, env); if (length(v) != nrow(data) || !is.null(dim(v))) .stop("'", n, "' must give one value per row."); data[[n]] <<- v }; as.name(n) }
  walk <- function(e, inside = FALSE) { if (!is.call(e)) return(e); f <- as.character(e[[1]])[1]; if (f == "(" && is.call(e[[2]]) && as.character(e[[2]][[1]])[1] %in% c("+", "*", ":", "(")) return(walk(e[[2]], inside)); if (f %in% c("+", "*", ":") && !inside) { for (i in seq_along(e)[-1]) e[[i]] <- walk(e[[i]]); return(e) }; if (f %in% c("strata", "cluster")) { for (i in seq_along(e)[-1]) e[[i]] <- val(e[[i]]); return(e) }; if (is.null(only)) val(e) else e }
  k <- length(formula); formula[[k]] <- walk(formula[[k]]); if (lhs && k == 3) formula[[2]] <- val(formula[[2]]); list(formula = formula, data = data)
}
.no_offset <- function(formula) if (!is.null(attr(terms(formula, allowDotAsName = TRUE), "offset"))) .stop("offset() is not available for this model.")
# Complete-case model frame, design matrix and term book-keeping shared by all regression models.
.design <- function(formula, data, contrast = "contr.treatment", extra = NULL, y = TRUE) {
  data <- .df(data); .check_formula(formula, y)
  if ("." %in% all.vars(formula)) { e <- environment(formula); formula <- stats::formula(terms(formula, data = data)); environment(formula) <- e }
  miss <- setdiff(all.vars(formula), names(data)); miss <- miss[!vapply(miss, exists, NA, envir = environment(formula) %||% globalenv(), mode = "numeric")]
  if (length(miss)) .stop("Variable(s) not found in data: ", paste(miss, collapse = ", ")); .has(data, extra)
  for (v in intersect(all.vars(formula), names(data))) if (is.character(data[[v]]) || is.logical(data[[v]])) data[[v]] <- factor(data[[v]])
  if (length(extra)) data <- { i <- complete.cases(data[extra]); r0 <- which(i); data[i, , drop = FALSE] } else r0 <- seq_len(nrow(data))
  mf <- suppressWarnings(model.frame(formula, data, na.action = stats::na.pass)); num <- vapply(mf, is.numeric, NA)
  ok <- complete.cases(mf); for (j in which(num)) { z <- as.matrix(mf[[j]]); ok <- ok & rowSums(!is.finite(z)) == 0 }
  if (!any(ok)) .stop("No complete observations."); used <- data[ok, , drop = FALSE]
  for (v in names(used)) if (is.factor(used[[v]])) used[[v]] <- droplevels(used[[v]])
  mf <- suppressWarnings(model.frame(formula, used)); tt <- attr(mf, "terms"); fac <- names(mf)[vapply(mf, function(z) is.factor(z) || is.character(z), NA)]; if (y) fac <- setdiff(fac, names(mf)[1])
  for (v in fac) { mf[[v]] <- factor(mf[[v]], ordered = FALSE, levels = levels(factor(mf[[v]]))); if (nlevels(mf[[v]]) < 2) .stop("'", v, "' has only one level in the complete cases.") }
  con <- if (length(fac)) setNames(rep(list(contrast), length(fac)), fac); X <- model.matrix(tt, mf, contrasts.arg = con)
  asg <- attr(X, "assign"); attr(X, "contrasts") <- NULL; q <- qr(X, tol = 1e-9)
  if (q$rank < ncol(X)) .stop("These columns of the design are collinear with others or have no data: ", paste(colnames(X)[q$pivot[-seq_len(q$rank)]], collapse = ", "))
  list(formula = formula, terms = tt, mf = mf, X = X, y = if (y) model.response(mf), assign = asg, xlevels = setNames(lapply(fac, function(v) levels(mf[[v]])), fac), contrasts = con,
       offset = model.offset(mf), data = used, rows = r0[ok], dropped = nrow(data) - sum(ok) + (length(r0) != nrow(data)) * 0, labels = attr(tt, "term.labels"), n_input = length(ok))
}
.newX <- function(fit, newdata) {
  tt <- delete.response(fit$terms); miss <- setdiff(all.vars(tt), names(newdata)); if (length(miss)) .stop("'newdata' lacks: ", paste(miss, collapse = ", ")); newdata <- as.data.frame(newdata)
  for (v in names(fit$xlevels)) if (v %in% names(newdata)) { z <- as.character(newdata[[v]]); bad <- setdiff(z, c(fit$xlevels[[v]], NA)); if (length(bad)) .stop("Unknown level of ", v, ": ", paste(bad, collapse = ", ")); newdata[[v]] <- factor(z, levels = fit$xlevels[[v]]) }
  mf <- model.frame(tt, newdata, na.action = stats::na.pass, xlev = fit$xlevels); X <- model.matrix(tt, mf, contrasts.arg = fit$contrasts); list(X = X, offset = model.offset(mf))
}
# Pull special terms such as strata(x) out of a formula.
.special <- function(formula, name) {
  tl <- attr(terms(formula, keep.order = TRUE), "term.labels"); hit <- grepl(paste0("^", name, "\\("), tl); if (!any(hit)) return(list(formula = formula, vars = NULL))
  v <- unlist(lapply(tl[hit], function(s) all.vars(str2lang(s)))); rhs <- tl[!hit]; f <- reformulate(if (length(rhs)) rhs else "1", formula[[2]]); environment(f) <- environment(formula); list(formula = f, vars = v)
}
# Which coefficients belong to which variable and level.
.term_rows <- function(fit) {
  cn <- colnames(fit$X); out <- list()
  for (k in seq_along(fit$labels)) { lb <- fit$labels[k]; ix <- which(fit$assign == k); if (!length(ix)) next; lv <- fit$xlevels[[lb]] %||% fit$xlevels[[.bt(lb)]]
    out[[length(out) + 1]] <- if (!is.null(lv)) data.frame(variable = lb, level = lv, coef = match(paste0(lb, lv), cn), ref = is.na(match(paste0(lb, lv), cn)))
      else data.frame(variable = lb, level = if (length(ix) == 1 && cn[ix] == lb) "" else if (grepl(":", lb, fixed = TRUE)) { z <- cn[ix]; for (v in names(fit$xlevels)) z <- gsub(v, "", z, fixed = TRUE); z } else sub(lb, "", cn[ix], fixed = TRUE), coef = ix, ref = FALSE) }
  .rb(out)
}
# Drop the backticks of non-syntactic names for display.
.bt <- function(x) gsub("`", "", x, fixed = TRUE)
.lab <- function(v, labels = NULL) { if (is.null(labels)) return(v); i <- match(v, names(labels)); v[!is.na(i)] <- unlist(labels)[i[!is.na(i)]]; v }
# Read a 0/1 outcome from any two-level variable.
.binary <- function(y, event = NULL, name = "The outcome") {
  if (is.logical(y)) y <- factor(y, c(FALSE, TRUE)); u <- if (is.factor(y)) levels(droplevels(y)) else as.character(sort(unique(na.omit(y))))
  if (length(u) != 2) .stop(name, " must have exactly two values (found ", length(u), ").")
  if (is.null(event)) event <- u[2] else { event <- as.character(event); if (!event %in% u) .stop("'event' must be one of: ", paste(u, collapse = ", ")) }
  structure(as.numeric(as.character(y) == event), event = event, other = setdiff(u, event))
}
# Two-way table from a formula (outcome ~ group or ~ row + column) or a matrix.
.two_way <- function(x, data) {
  if (is.table(x) || is.matrix(x)) { m <- unclass(as.matrix(x)); if (is.null(rownames(m))) rownames(m) <- paste("Row", seq_len(nrow(m))); if (is.null(colnames(m))) colnames(m) <- paste("Column", seq_len(ncol(m)))
    if (any(m < 0) || any(m != floor(m))) .stop("A table of counts is needed."); nm <- names(dimnames(m)) %||% c("Row", "Column"); return(list(m = m, row = nm[1], col = nm[2])) }
  .check_formula(x, FALSE); z <- .expand(x, data, TRUE); x <- z$formula; data <- z$data; v <- if (length(x) == 3) c(all.vars(x[[3]]), all.vars(x[[2]])) else all.vars(x); if (length(v) != 2) .stop("Give exactly two variables, e.g. outcome ~ group."); .has(data, v)
  ok <- complete.cases(data[v]); a <- .fac(data[[v[1]]][ok]); b <- .fac(data[[v[2]]][ok]); if (nlevels(a) < 2 || nlevels(b) < 2) .stop("Each variable needs at least two observed categories.")
  m <- matrix(tabulate(as.integer(a) + (as.integer(b) - 1) * nlevels(a), nlevels(a) * nlevels(b)), nlevels(a), dimnames = list(levels(a), levels(b))); list(m = m, row = v[1], col = v[2], dropped = sum(!ok), a = a, b = b)
}
# Outcome and one grouping factor.
.one_group <- function(formula, data, groups = NULL) {
  .check_formula(formula); z <- .expand(formula, data); formula <- z$formula; data <- z$data; g <- all.vars(formula[[3]]); if (length(g) != 1) .stop("Give one grouping variable, e.g. outcome ~ group."); .has(data, all.vars(formula))
  y <- eval(formula[[2]], data, environment(formula)); if (!is.numeric(y)) .stop("The outcome must be numeric."); f <- data[[g]]; ok <- is.finite(y) & !is.na(f)
  if (!is.null(groups)) { groups <- as.character(groups); bad <- setdiff(groups, as.character(f)); if (length(bad)) .stop("'groups' not found in ", g, ": ", paste(bad, collapse = ", ")); ok <- ok & as.character(f) %in% groups }
  f <- if (is.null(groups)) .fac(f[ok]) else factor(as.character(f[ok]), levels = groups); list(y = y[ok], g = f, yname = .deparse1(formula[[2]]), gname = g, dropped = sum(!ok), rows = which(ok))
}
