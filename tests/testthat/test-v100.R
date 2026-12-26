test_that("tab_one() documents and labels its tests", {
  a <- as.data.frame(tab_one(trial, c("age", "crp", "sex"), by = "arm", nonnormal = "crp", test = TRUE)); expect_equal(a$Test[a$Test != ""], c("ANOVA", "Kruskal-Wallis", "Chi-squared"))
  d <- droplevels(subset(trial, arm != "Low")); b <- as.data.frame(tab_one(d, c("age", "sex"), by = "arm", test = TRUE)); expect_equal(b$Test[b$Test != ""], c("Welch t", "Chi-squared"))
  expect_message(x <- tab_one(trial, "age", test = TRUE), "by"); expect_false("p" %in% names(x))
  z <- data.frame(y = c(1, 1, 1, 1, 3, 4, 5, 6), g = rep(c("a", "b"), each = 4)); expect_equal(as.numeric(as.data.frame(tab_one(z, "y", by = "g", test = TRUE))$p[1]), round(stats::t.test(y ~ g, z)$p.value, 3))
})
test_that("expressions in formulas are evaluated", {
  expect_equal(test_cor(log(crp) ~ age, trial)$tables$Correlation$Estimate[1], cor(log(trial$crp), trial$age, use = "complete.obs")); old <- factor(trial$age > 60)
  d <- trial; d$old <- old; d$third <- cut(d$age, 3)
  expect_equal(test_chisq((age > 60) ~ arm, d)$tables$Test$p_value, test_chisq(old ~ arm, d)$tables$Test$p_value); expect_equal(test_kruskal(crp ~ cut(age, 3), d)$tables$Test$H, test_kruskal(crp ~ third, d)$tables$Test$H)
  expect_equal(fit_anova(change ~ cut(age, 3) * sex, d)$tables$ANOVA$F, fit_anova(change ~ third * sex, d)$tables$ANOVA$F); expect_equal(fit_km(Surv(time, status) ~ (age > 60), d)$tables$Summary$Median, fit_km(Surv(time, status) ~ old, d)$tables$Summary$Median)
  expect_equal(unname(coef(fit_cox(Surv(time, status) ~ arm + strata(age > 60), d))), unname(coef(fit_cox(Surv(time, status) ~ arm + strata(old), d)))); expect_equal(fit_risk((age > 60) ~ arm, d)$tables$Effects$Estimate, fit_risk(old ~ arm, d)$tables$Effects$Estimate)
})
test_that("offsets are not ignored silently", {
  expect_error(fit_anova(change ~ arm + offset(age), trial), "offset"); expect_error(fit_lmm(score ~ arm + offset(week) + (1 | id), trial_long), "offset"); expect_error(fit_finegray(Surv(time, outcome) ~ arm + offset(age), trial), "offset"); expect_error(fit_ancova(sbp1 ~ arm + sbp0 + offset(age), trial), "offset")
})
test_that("hypotheses follow the alternative and the reference value", {
  f <- function(...) as.data.frame(interpret(test_t(change ~ arm, trial, groups = c("High", "Placebo"), ...), lang = "en"))[1, ]
  expect_match(f(alternative = "less")$H1, "less than 0"); expect_match(f(mu = -3)$H0, "equals -3"); expect_match(f()$H1, "not the reference value|differ"); expect_false(any(grepl("adjust", as.data.frame(interpret(fit_lm(change ~ age, trial), lang = "en"))$Interpretation)))
  expect_silent({ grDevices::pdf(NULL); print(plot_rejection(test_t(change ~ arm, trial, groups = c("High", "Placebo"), alternative = "less"))); grDevices::dev.off() })
})
test_that("compare_models() checks outcome and nesting", {
  expect_error(compare_models(fit_lm(change ~ age, trial), fit_lm(sbp1 ~ age + sex, trial)), "different outcomes"); a <- compare_models(fit_lm(change ~ age, trial), fit_lm(change ~ sex + arm, trial)); expect_true(is.na(a$tables$Tests$p_value))
  b <- compare_models(fit_lm(change ~ arm, trial), fit_lm(change ~ arm * sex, trial)); expect_equal(b$tables$Tests$p_value, stats::anova(stats::lm(change ~ arm, trial), stats::lm(change ~ arm * sex, trial))[2, 6])
})
test_that("names with spaces work in every model function", {
  d <- trial; names(d)[match(c("arm", "age", "sbp0"), names(d))] <- c("study arm", "age years", "sbp zero")
  expect_equal(fit_ancova(sbp1 ~ `study arm` + `sbp zero`, d)$tables$ANOVA$F, fit_ancova(sbp1 ~ arm + sbp0, trial)$tables$ANOVA$F); expect_equal(compare_poly(cost ~ `age years`, d)$tables$Models$AIC, compare_poly(cost ~ age, trial)$tables$Models$AIC)
  expect_equal(unname(coef(fit_cox(Surv(time, status) ~ `age years` + sex, d, tvc = "age years"))), unname(coef(fit_cox(Surv(time, status) ~ age + sex, trial, tvc = "age"))))
})
test_that("no internal function is defined twice", {
  skip_if_not(dir.exists("../../R")); f <- unlist(lapply(list.files("../../R", full.names = TRUE), function(p) vapply(parse(p, encoding = "UTF-8"), function(e) if (is.call(e) && identical(e[[1]], as.name("<-"))) paste(deparse(e[[2]]), collapse = "") else NA_character_, ""))); expect_false(anyDuplicated(f[!is.na(f)]) > 0)
})
