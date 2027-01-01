test_that("compare_models() compares survival models", {
  C <- function(f, ...) fit_cox(f, trial, ...); a <- C(Surv(time, status) ~ arm); b <- C(Surv(time, status) ~ arm + stage); r <- compare_models(b, a)
  lr <- as.numeric(2 * (logLik(b) - logLik(a))); expect_equal(r$tables$Tests$Statistic, lr); expect_equal(r$tables$Tests$p_value, pchisq(lr, length(coef(b)) - length(coef(a)), lower.tail = FALSE)); expect_equal(r$tables$Models$BIC, c(a$tables$Fit$BIC, b$tables$Fit$BIC)); expect_equal(BIC(a), a$tables$Fit$BIC)
  v <- C(Surv(time, status) ~ arm + age, tvc = "age"); expect_equal(compare_models(C(Surv(time, status) ~ arm + age), v)$tables$Tests$df1, 1)
  for (f in list(fit_aft, fit_parametric)) expect_lt(compare_models(f(Surv(time, status) ~ arm, trial), f(Surv(time, status) ~ arm + stage, trial))$tables$Tests$p_value, 1)
  expect_true(is.na(compare_models(C(Surv(time, status) ~ age), b)$tables$Tests$p_value)); expect_error(compare_models(C(Surv(time, status) ~ arm, ties = "breslow"), b), "ties"); expect_error(compare_models(a, C(Surv(time, status) ~ arm + age, strata = "stage")), "strata")
  R <- function(f) fit_cox(f, relapse, cluster = "id"); r <- compare_models(R(Surv(start, stop, event) ~ arm), R(Surv(start, stop, event) ~ arm + age)); expect_true(is.na(r$tables$Tests$p_value)); expect_match(r$notes, "robust", all = FALSE)
  expect_error(compare_models(fit_gee(score ~ arm, trial_long, "id"), fit_gee(score ~ arm * week, trial_long, "id")), "no likelihood")
  expect_error(compare_models(fit_finegray(Surv(time, outcome) ~ arm, trial), fit_finegray(Surv(time, outcome) ~ arm + age, trial)), "Fine-Gray")
  skip_if_not_installed("survival"); s <- function(f) survival::coxph(f, trial); expect_equal(compare_models(a, b)$tables$Tests$Statistic, stats::anova(s(survival::Surv(time, status) ~ arm), s(survival::Surv(time, status) ~ arm + stage))$Chisq[2], tolerance = 1e-6)
})
test_that("unused levels of the identifier do not stop a repeated-measures analysis", {
  d <- trial_long; d$id <- factor(d$id); d <- d[d$id %in% levels(d$id)[c(1:20, 80:110)], ]; near(fit_rm_anova(score ~ arm * visit, d, id = "id")$tables$ANOVA[1:3, c("SS", "F", "p_value")], fit_rm_anova(score ~ arm * visit, droplevels(d), id = "id")$tables$ANOVA[1:3, c("SS", "F", "p_value")])
})
test_that("the note of a time-varying effect names the function of time", {
  n <- function(...) fit_cox(Surv(time, status) ~ arm + age, trial, tvc = "age", ...)$notes; expect_match(n(tt = log), "with log(t)", fixed = TRUE, all = FALSE); expect_match(n(tt = "sqrt"), "with sqrt(t)", fixed = TRUE, all = FALSE); expect_match(n(tt = function(t) t / 12), "with t/12", fixed = TRUE, all = FALSE); expect_match(n(), "with log1p(t)", fixed = TRUE, all = FALSE)
})
