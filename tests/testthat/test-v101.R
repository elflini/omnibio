test_that("the one-sample t test reports the mean and its distance from the reference value", {
  r <- test_t(sbp0 ~ 1, trial, mu = 145); h <- stats::t.test(trial$sbp0, mu = 145); m <- r$tables$Mean
  expect_equal(c(m$Mean, m$Lower, m$Upper, m$Difference), c(unname(h$estimate), h$conf.int[1:2], unname(h$estimate) - 145)); expect_false("Difference" %in% names(r$tables)); expect_equal(r$tables$Test$p_value, h$p.value)
  expect_true("Difference" %in% names(test_t(data = trial, paired = c("sbp1", "sbp0"))$tables)); expect_true("Difference" %in% names(test_t(change ~ sex, trial)$tables))
})
test_that("rejection regions are drawn for every kind of statistic", {
  grDevices::pdf(NULL); on.exit(grDevices::dev.off()); for (x in list(test_t(sbp0 ~ 1, trial, mu = 145), test_wilcoxon(crp ~ sex, trial), fit_anova(change ~ arm, trial), test_chisq(response ~ sex, trial))) expect_silent(print(plot_rejection(x)))
})
