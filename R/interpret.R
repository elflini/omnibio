#' Hypotheses, decisions and interpretation in words
#'
#' `interpret()` lists the null and alternative hypothesis of every test in a result, the p-value, the decision at the chosen level and what it means.
#' `explain_model()` puts the coefficients of a regression model into sentences.
#' @param x A result of a `test_*()`, `fit_*()` or `compare_*()` function.
#' @param fit A fitted regression model.
#' @param alpha Significance level.
#' @param lang `"ko"` (Korean) or `"en"` (English).
#' @param digits Decimal places.
#' @return An `ob_table`.
#' @details The wording follows the test that was done, including one-sided alternatives and reference values other than zero of [test_t()] and
#'   [test_wilcoxon()]. Pairwise and simple-effect comparisons use the adjusted p-value; [fit_rm_anova()] uses the Greenhouse-Geisser p-value if
#'   sphericity is rejected at 5%. A p-value above `alpha` does not prove the null hypothesis. Assess the size of an effect by its confidence interval.
#' @examples
#' r <- test_t(change ~ arm, trial, groups = c("High", "Placebo"))
#' interpret(r, lang = "en")
#' explain_model(fit_logistic(response ~ arm + age, trial, event = "Yes"), lang = "en")
#' @export
interpret <- function(x, alpha = 0.05, lang = c("ko", "en")) {
  lang <- match.arg(lang); if (!inherits(x, "ob_result") || is.null(x$hyp)) .stop("There is no hypothesis test in this object."); if (!is.numeric(alpha) || length(alpha) != 1 || alpha <= 0 || alpha >= 1) .stop("'alpha' must lie between 0 and 1."); H <- .tsv("hypotheses.tsv"); h <- x$hyp; i <- match(h$key, H$key); g <- function(k) H[[paste0(k, "_", lang)]][i]; ok <- is.finite(h$p); rj <- ok & h$p <= alpha; ph <- .phrase(lang)
  T <- list(h0 = g("h0"), h1 = g("h1"), yes = g("yes"), no = g("no")); w <- .hyp_words(x, h$key, lang); j <- !is.na(w$h0); for (k in names(T)) T[[k]][j] <- w[[k]][j]
  if (length((x$first %||% x)$labels) == 1) { j <- h$key %in% c("coef", "cox", "aft", "finegray", "term"); for (k in names(T)) T[[k]][j] <- .ucfirst(gsub("\ub2e4\ub978 (\ubcc0\uc218\ub97c \ubcf4\uc815\ud55c \ub4a4\uc5d0\ub3c4|\ubcc0\uc218\ub97c \ubcf4\uc815\ud55c \ub4a4|\ubcc0\uc218\ub97c \ubcf4\uc815\ud558\uba74|\ud56d\uc744 \uace0\uc815\ud560 \ub54c) | after adjustment| given the others?( terms)?", "", T[[k]][j])) }
  structure(ob_table(data.frame(Test = h$label, H0 = T$h0, H1 = T$h1, p_value = h$p, Decision = ifelse(!ok, ph("na"), ifelse(rj, ph("reject"), ph("keep"))), Interpretation = ifelse(!ok, "", ifelse(rj, T$yes, T$no))), paste0(x$title, " (alpha = ", alpha, ")")), blocks = "tests") }
.ucfirst <- function(s) { i <- !is.na(s) & grepl("^(the|there|no) ", s); s[i] <- paste0(toupper(substr(s[i], 1, 1)), substring(s[i], 2)); s }
# Wording for tests against a reference value other than zero or with a one-sided alternative.
.hyp_words <- function(x, key, lang) {
  n <- length(key); o <- list(h0 = rep(NA_character_, n), h1 = rep(NA_character_, n), yes = rep(NA_character_, n), no = rep(NA_character_, n)); alt <- x$alternative %||% "two.sided"; mu <- x$mu %||% 0; j <- key %in% c("t_one", "t_paired", "t_two", "w_two", "w_one"); if (!any(j) || (alt == "two.sided" && mu == 0)) return(o)
  P <- .phrase(lang); lv <- if (!is.null(x$gname)) paste(levels(x$g), collapse = " - ") else x$yname; q <- gsub("{c}", lv, P(paste0("q_", key[j])), fixed = TRUE); f <- function(k) { s <- P(paste0(alt, "_", k)); vapply(q, function(z) gsub("{q}", z, gsub("{mu}", format(mu), s, fixed = TRUE), fixed = TRUE), "", USE.NAMES = FALSE) }
  for (k in names(o)) o[[k]][j] <- .ucfirst(f(k)); o }
# Korean topic particle after a word: "{T}" becomes the form for a final consonant or for a vowel.
.josa <- function(s) { for (k in c("{T}", "{G}")) { p <- regexpr(k, s, fixed = TRUE); if (p < 1) next; u <- utf8ToInt(substr(s, p - 1, p - 1)); h <- u >= 44032 && u <= 55203; b <- h && (u - 44032) %% 28 > 0
  s <- sub(k, if (k == "{T}") { if (b) "\uc740" else "\ub294" } else if (!h) "\uc774(\uac00)" else if (b) "\uc774" else "\uac00", s, fixed = TRUE) }; s }
.phrase <- function(lang) { P <- .tsv("phrases.tsv"); function(k) P[[lang]][match(k, P$key)] }
#' @rdname interpret
#' @export
explain_model <- function(fit, lang = c("ko", "en"), digits = 2) {
  lang <- match.arg(lang); if (!inherits(fit, "ob_model")) .stop("'fit' must be a regression model."); if (inherits(fit, "ob_anova")) .stop("Use tab_emmeans() and tab_posthoc() for ANOVA models."); ph <- .phrase(lang); co <- as.data.frame(fit$tables$Coefficients); R <- .term_rows(fit); nm <- colnames(fit$X); pr <- .protected(list(labels = fit$labels)); ra <- fit$ratio; f <- function(v) ifelse(!is.na(v) & v != 0 & abs(v) < 0.5 * 10^-digits, formatC(v, format = "g", digits = 2), .num(v, digits)); lev <- paste0(round(100 * fit$conf.level), "%")
  o <- lapply(seq_len(nrow(co)), function(i) { t <- co$Term[i]; b <- co$Estimate[i]; if (t == "(Intercept)") { if (!is.null(ra)) return(NULL); return(c(t, gsub("{b}", f(b), gsub("{y}", .bt(fit$yname), ph("int"), fixed = TRUE), fixed = TRUE))) }; j <- match(t, nm); if (is.na(j)) return(NULL); r <- R[which(R$coef == j)[1], ]; if (!.bt(r$variable) %in% names(fit$xlevels) && (nzchar(r$level) || grepl("[:^]", r$variable))) return(c(t, gsub("{b}", .num(b, max(digits, 3)), ph("inter"), fixed = TRUE)))
    cat <- .bt(r$variable) %in% names(fit$xlevels); s <- ph(paste0(if (is.null(ra)) "Estimate" else "ratio", if (cat) "_cat" else "_num")); v <- if (is.null(ra)) c(b, co$Lower[i], co$Upper[i]) else exp(c(b, co$Lower[i], co$Upper[i])); poly <- pr[match(r$variable, fit$labels)] && any(grepl("^I\\(", fit$labels) & grepl(r$variable, fit$labels, fixed = TRUE)); if (poly) return(c(t, gsub("{b}", .num(b, max(digits, 3)), ph("inter"), fixed = TRUE)))
    if (grepl("^Surv", fit$yname)) s <- sub("{y}\uc758 ", "", sub(" of {y}", "", s, fixed = TRUE), fixed = TRUE); if (length(fit$labels) == 1) { s <- sub("^(\ub2e4\ub978 \ubcc0\uc218\ub97c \uace0\uc815\ud558\uba74 |Holding the other variables fixed, )", "", s); s <- paste0(toupper(substr(s, 1, 1)), substring(s, 2)) }; y <- if (!is.null(fit[["event"]])) paste0(sub("^Surv.*", "", fit$yname), if (!grepl("^Surv", fit$yname)) " = ", fit[["event"]]) else fit$yname; sub1 <- c(v = .bt(r$variable), y = .bt(y), l = paste(.bt(r$variable), r$level), r = if (cat) R$level[R$variable == r$variable & R$ref][1] else "", a = f(abs(v[1])), dir = ph(if (b >= 0) "up" else "down"), m = if (is.null(ra)) "" else ph(paste0("m_", ra)), e = f(v[1]), lo = f(v[2]), hi = f(v[3])); for (k in names(sub1)) s <- gsub(paste0("{", k, "}"), sub1[[k]], s, fixed = TRUE); s <- sub("95%", lev, s, fixed = TRUE); s <- .josa(s); if (pr[match(r$variable, fit$labels)]) s <- paste0(ph("cond"), s); c(t, s) })
  o <- do.call(rbind, Filter(Negate(is.null), o)); structure(ob_table(data.frame(Term = o[, 1], Explanation = o[, 2]), fit$title, paste0("Equation: ", .equation(fit, max(digits, 3)), ".")), blocks = "terms") }
.equation <- function(fit, d) { b <- fit$coefficients; b <- b[names(b) %in% colnames(fit$X)]; l <- if (is.null(fit$fam)) "log hazard" else switch(fit$link, identity = fit$yname, logit = "logit P", log = "log mean", paste0(fit$link, "(mean)")); if (inherits(fit, "ob_parametric")) l <- if (fit$dist == "gompertz") "log rate" else "log time"; if (inherits(fit, c("ob_cox"))) l <- "log HR"; if (inherits(fit, "ob_finegray")) l <- "log SHR"; s <- paste0(ifelse(b < 0, "- ", "+ "), .num(abs(b), d), ifelse(names(b) == "(Intercept)", "", paste0(" ", .bt(names(b))))); paste(l, "=", sub("^\\+ ", "", paste(s, collapse = " "))) }
