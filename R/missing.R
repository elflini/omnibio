#' Description of missing values
#'
#' @param data A data frame.
#' @param vars Names of the variables; all by default.
#' @return A result with the tables `Variables` (missing per variable) and `Patterns` (1 = missing); `plot()` draws the bars and the map.
#' @details The pattern of missing values cannot prove that they are missing at random.
#' @examples
#' r <- tab_missing(trial, c("age", "bmi", "smoker", "crp", "sbp1"))
#' r
#' plot_missing(r)
#' @export
tab_missing <- function(data, vars = NULL) { data <- .df(data); vars <- if (is.null(vars)) names(data) else .vars(vars); .has(data, vars); M <- vapply(data[vars], function(x) is.na(x) | (is.numeric(x) & !is.finite(suppressWarnings(as.numeric(x)))), logical(nrow(data))); M <- matrix(M, nrow(data), dimnames = list(NULL, vars)); P <- do.call(paste0, as.data.frame(M * 1)); t <- sort(table(P), decreasing = TRUE); K <- do.call(rbind, strsplit(names(t), "")); K <- matrix(as.integer(K), ncol = length(vars), dimnames = list(NULL, vars)); mm <- colSums(M); use <- mm > 0
  .res("ob_missing", "Missing values", list(Variables = data.frame(Variable = vars, N = nrow(data), Missing = mm, Percent = 100 * mm / nrow(data)), Patterns = data.frame(N = as.integer(t), Percent = 100 * as.integer(t) / nrow(data), K[, use, drop = FALSE], Variables_missing = rowSums(K), check.names = FALSE)), paste0(sum(rowSums(M) == 0), " of ", nrow(data), " rows are complete. Patterns: 1 = missing; variables without missing values are not shown."), M = M) }
.draw_lm <- function(X, y) { A <- crossprod(X); V <- .sinv(A + diag(diag(A) * 1e-5, ncol(X))); b <- as.vector(V %*% crossprod(X, y)); r <- y - as.vector(X %*% b); d <- max(length(y) - ncol(X), 1); s <- sqrt(sum(r^2) / rchisq(1, d)); list(b = b, bs = b + as.vector(t(chol((V + t(V)) / 2)) %*% rnorm(ncol(X))) * s, s = s) }
# Multinomial logistic regression (baseline category) by Newton steps with a small ridge.
.multinom <- function(X, y, K) { p <- ncol(X); n <- nrow(X); B <- matrix(0, p, K - 1); Y <- outer(y, 2:K, "==") * 1; pen <- 1e-4; f <- function(B) { E <- cbind(0, X %*% B); E <- E - apply(E, 1, max); P <- exp(E); P <- P / rowSums(P); list(P = P, ll = sum(log(pmax(P[cbind(seq_len(n), y)], 1e-300))) - pen * sum(B^2) / 2) }; z <- f(B); H <- NULL
  for (it in 1:50) { P <- z$P[, -1, drop = FALSE]; G <- as.vector(crossprod(X, Y - P)) - pen * as.vector(B); H <- matrix(0, p * (K - 1), p * (K - 1)); for (i in seq_len(K - 1)) for (j in seq_len(i)) { w <- P[, i] * ((i == j) - P[, j]); h <- crossprod(X * w, X); a <- (i - 1) * p + seq_len(p); b <- (j - 1) * p + seq_len(p); H[a, b] <- h; H[b, a] <- t(h) }; H <- H + diag(pen, nrow(H)); s <- solve(H, G); st <- 1; repeat { zn <- f(B + st * matrix(s, p)); if (zn$ll >= z$ll - 1e-10 || st < 1e-6) break; st <- st / 2 }; d <- zn$ll - z$ll; B <- B + st * matrix(s, p); z <- zn; if (abs(d) < 1e-8) break }; list(B = B, V = .sinv(H)) }
#' Multiple imputation by chained equations
#'
#' `impute()` creates several completed data sets, `complete_data()` extracts them and `pool_mi()` fits a model to each and combines the results with
#' Rubin's rules.
#'
#' Continuous variables are imputed by predictive mean matching, two-valued ones by Bayesian logistic regression and other factors by
#' multinomial logistic regression, each given all other variables. Put the outcome and every variable of the analysis model into `vars`; add
#' predictors of the missing values. For survival outcomes include the event indicator and the Nelson-Aalen estimate or the log time. The method assumes that
#' values are missing at random given the variables in the imputation model and does not account for clustering.
#' @param data A data frame.
#' @param vars Names of the variables of the imputation model; all by default. Other columns are carried along unchanged.
#' @param m Number of imputations; a common rule is at least the percentage of incomplete rows.
#' @param maxit Number of iterations of the chained equations.
#' @param method Optional named vector that changes the method of a variable: `"pmm"`, `"norm"`, `"logreg"`, `"polyreg"` or `""` (do not impute).
#' @param donors Number of donors of predictive mean matching.
#' @param seed Random seed; the state of the random number generator is restored afterwards.
#' @param imp Result of `impute()`.
#' @param i Number of the imputation, or `"long"` for all of them stacked with the column `.imp`.
#' @param fit A function of a data frame that returns a fitted model of this package, for example `function(d) fit_lm(y ~ x, d)`.
#' @param conf.level Confidence level.
#' @return `impute()` returns an `ob_mi`, `pool_mi()` a result with the tables `Coefficients`, `Complete cases` and `Pooling` (within and between
#'   variance, fraction of missing information).
#' @references Rubin DB (1987). *Multiple Imputation for Nonresponse in Surveys*. Wiley. Barnard J, Rubin DB (1999). *Biometrika* 86, 948-955. van Buuren S
#'   (2018). *Flexible Imputation of Missing Data*. CRC Press.
#' @examples
#' imp <- impute(trial, c("sbp1", "arm", "sbp0", "age", "bmi", "crp", "smoker"), m = 5, maxit = 5, seed = 1)
#' imp
#' plot_imputed(imp)
#' p <- pool_mi(imp, function(d) fit_lm(sbp1 ~ arm + sbp0 + bmi + crp, d))
#' p
#' tab_model(p)
#' @export
impute <- function(data, vars = NULL, m = 5, maxit = 10, method = NULL, donors = 5, seed = NULL) {
  data <- .df(data); vars <- if (is.null(vars)) names(data) else .vars(vars); .has(data, vars); if (length(vars) < 2) .stop("At least two variables are needed."); if (m < 2) .stop("'m' must be at least 2."); D <- data[vars]; chr <- vapply(D, function(x) is.character(x) || is.logical(x), NA); D[chr] <- lapply(D[chr], factor); for (v in vars) if (is.numeric(D[[v]])) D[[v]][!is.finite(D[[v]])] <- NA; miss <- lapply(D, function(x) which(is.na(x))); nm <- lengths(miss); if (!any(nm > 0)) .stop("There are no missing values in these variables."); D <- as.data.frame(lapply(D, function(x) if (is.factor(x)) droplevels(x) else x), check.names = FALSE); K <- vapply(D, function(x) length(unique(na.omit(x))), 1); if (any(K < 2)) .stop("These variables are constant or empty: ", paste(vars[K < 2], collapse = ", "))
  me <- vapply(vars, function(v) if (!nm[[v]]) "" else if (is.numeric(D[[v]])) "pmm" else if (nlevels(D[[v]]) == 2) "logreg" else "polyreg", ""); if (!is.null(method)) { bad <- setdiff(names(method), vars); if (length(bad) || is.null(names(method))) .stop("'method' must be a named vector with names from 'vars'."); if (!all(method %in% c("pmm", "norm", "logreg", "polyreg", ""))) .stop("Methods: pmm, norm, logreg, polyreg."); me[names(method)] <- method }; num <- vapply(D, is.numeric, NA); if (any(me %in% c("pmm", "norm") & !num) || any(me %in% c("logreg", "polyreg") & num)) .stop("A method does not fit the type of its variable."); todo <- vars[me != "" & nm > 0]; todo <- todo[order(nm[todo])]; if (any(vapply(D[!num], nlevels, 1) > 30)) .stop("A categorical variable has more than 30 levels; leave identifiers out of 'vars'.")
  left <- vars[me == "" & nm > 0]; pv <- setdiff(vars, left); tr <- list(); run <- function(i) { Z <- D; for (v in todo) { o <- Z[[v]][-miss[[v]]]; Z[[v]][miss[[v]]] <- o[sample.int(length(o), nm[[v]], TRUE)] }
    for (it in seq_len(maxit)) for (v in todo) { X <- model.matrix(~., Z[setdiff(pv, v)]); X <- X[, c(TRUE, apply(X[, -1, drop = FALSE], 2, function(z) diff(range(z)) > 0)), drop = FALSE]; X[, -1] <- scale(X[, -1, drop = FALSE]); q <- qr(X, tol = 1e-7); X <- X[, sort(q$pivot[seq_len(q$rank)]), drop = FALSE]; w <- miss[[v]]; ob <- seq_len(nrow(D))[-w]; y <- D[[v]][ob]; Xo <- X[ob, , drop = FALSE]; Xm <- X[w, , drop = FALSE]
      Z[[v]][w] <- switch(me[[v]], pmm = { f <- .draw_lm(Xo, y); a <- as.vector(Xo %*% f$b); b <- as.vector(Xm %*% f$bs); o <- order(a); a <- a[o]; yo <- y[o]; k <- min(donors, length(a)); p <- findInterval(b, a); vapply(seq_along(b), function(j) { r <- max(1, p[j] - k + 1):min(length(a), p[j] + k); d <- r[order(abs(a[r] - b[j]))[seq_len(k)]]; yo[d[sample.int(k, 1)]] }, 0) }, norm = { f <- .draw_lm(Xo, y); as.vector(Xm %*% f$bs) + rnorm(length(w)) * f$s },
        logreg = { f <- .multinom(Xo, as.integer(y), 2); b <- as.vector(f$B) + as.vector(t(chol(f$V)) %*% rnorm(ncol(Xo))); factor(levels(D[[v]])[1 + (runif(length(w)) < plogis(as.vector(Xm %*% b)))], levels(D[[v]])) }, polyreg = { k <- nlevels(D[[v]]); f <- .multinom(Xo, as.integer(y), k); B <- f$B + matrix(as.vector(t(chol(f$V)) %*% rnorm(length(f$B))), ncol(Xo)); E <- cbind(0, Xm %*% B); E <- exp(E - apply(E, 1, max)); C <- t(apply(E / rowSums(E), 1, cumsum)); factor(levels(D[[v]])[pmin(rowSums(runif(length(w)) > C) + 1, k)], levels(D[[v]])) })
      if (num[[v]]) tr[[length(tr) + 1]] <<- data.frame(Variable = v, Imputation = i, Iteration = it, Mean = mean(Z[[v]][w]), SD = if (length(w) > 1) sd(Z[[v]][w]) else NA) }; Z }
  I <- .with_seed(seed, lapply(seq_len(m), run)); out <- lapply(I, function(z) { d <- data; d[vars] <- z; d }); S <- data.frame(Variable = vars, Missing = nm, Percent = 100 * nm / nrow(D), Method = unname(me)); .res("ob_mi", "Multiple imputation by chained equations", list(Variables = S, Trace = .rb(tr)), c(paste0(m, " imputations, ", maxit, " iterations. ", sum(rowSums(is.na(D)) > 0), " of ", nrow(D), " rows were incomplete."), if (length(left)) paste0("Not imputed and not used as predictors: ", paste(left, collapse = ", "), ".")), show = "Variables", data = out, original = data, miss = miss, m = m, vars = vars, method = me) }
#' @rdname impute
#' @export
complete_data <- function(imp, i = 1) { .need_class(imp, "ob_mi", "impute()", "imp"); if (identical(i, "long")) return(do.call(rbind, lapply(seq_len(imp$m), function(k) cbind(.imp = k, imp$data[[k]])))); if (!i %in% seq_len(imp$m)) .stop("'i' must be between 1 and ", imp$m, " or \"long\"."); imp$data[[i]] }
#' @rdname impute
#' @export
pool_mi <- function(imp, fit, conf.level = 0.95) {
  .need_class(imp, "ob_mi", "impute()", "imp"); if (!is.function(fit)) .stop("'fit' must be a function of a data frame, e.g. function(d) fit_lm(y ~ x, d)."); F <- lapply(imp$data, fit); if (!all(vapply(F, inherits, NA, "ob_model"))) .stop("'fit' must return a fitted model of this package."); B <- vapply(F, coef, coef(F[[1]])); B <- matrix(B, ncol = imp$m, dimnames = list(names(coef(F[[1]])), NULL)); U <- matrix(vapply(F, function(f) diag(f$vcov), numeric(nrow(B))), nrow(B)); m <- imp$m; q <- rowMeans(B); w <- rowMeans(U); b <- apply(B, 1, var); T <- w + (1 + 1 / m) * b; la <- (1 + 1 / m) * b / T; r <- (1 + 1 / m) * b / w; f1 <- F[[1]]; dc <- if (is.null(f1$tdf)) nobs(f1) - length(q) else if (is.finite(f1$tdf)) f1$tdf else nobs(f1) - length(q); od <- (m - 1) / pmax(la, 1e-12)^2; ob <- (dc + 1) / (dc + 3) * dc * (1 - la); df <- od * ob / (od + ob); fmi <- (r + 2 / (df + 3)) / (1 + r)
  co <- .coef_tab(q, sqrt(T), df, conf.level, f1$ratio); if (is.null(co$df)) co$df <- df; cc <- tryCatch(suppressWarnings(fit(imp$original)), error = function(e) NULL); if (!is.null(cc) && nobs(cc) == nobs(f1)) cc <- NULL; C <- if (!is.null(cc)) as.data.frame(cc$tables$Coefficients)
  .res("ob_pool", paste("Pooled results:", f1$title), list(Coefficients = co, `Complete cases` = C, Pooling = data.frame(Term = names(q), Within = w, Between = b, Total = T, RIV = r, Lambda = la, FMI = fmi, df = df)), c(paste0(m, " imputations, Rubin's rules with Barnard-Rubin degrees of freedom. N = ", nobs(f1), if (!is.null(cc)) paste0("; complete cases: ", nobs(cc)), "."), "Results are valid if values are missing at random given the imputation model."), .hyp("coef", co$Term, co$p_value, co$t, "t", co$df)[co$Term != "(Intercept)", ], show = "Coefficients", first = f1, fits = F, conf.level = conf.level, ratio = f1$ratio) }
