test_that("t tests", {
  h <- t.test(change ~ sex, trial); r <- test_t(change ~ sex, trial); near(c(r$tables$Test$p_value[1], r$tables$Difference$Lower[1]), c(h$p.value, h$conf.int[1])); near(r$tables$Test$p_value[2], t.test(change ~ sex, trial, var.equal = TRUE)$p.value)
  near(test_t(sbp0 ~ 1, trial, mu = 145)$tables$Test$p_value, t.test(trial$sbp0, mu = 145)$p.value); near(test_t(data = trial, paired = c("sbp1", "sbp0"), alternative = "less")$tables$Test$p_value, t.test(trial$sbp1, trial$sbp0, paired = TRUE, alternative = "less")$p.value)
  expect_error(test_t(change ~ arm, trial), "groups"); expect_error(test_t(change ~ arm, trial, groups = c("High", "X")), "not found")
})
test_that("rank tests, normality, variance, correlation", {
  set.seed(1); d <- data.frame(v = c(rnorm(15), rnorm(18, 1)), g = rep(c("a", "b"), c(15, 18))); w <- wilcox.test(v ~ g, d, conf.int = TRUE); r <- test_wilcoxon(v ~ g, d); near(c(r$tables$Test$p_value, r$tables$Estimate$Estimate[1], r$tables$Estimate$Lower[1]), c(w$p.value, w$estimate, w$conf.int[1]))
  near(test_wilcoxon(crp ~ sex, trial)$tables$Test$p_value, wilcox.test(crp ~ sex, trial)$p.value); near(test_kruskal(crp ~ stage, trial)$tables$Test$p_value, kruskal.test(crp ~ stage, trial)$p.value)
  for (n in c(3, 4, 7, 11, 12, 40, 2000)) { x <- rgamma(n, 2); s <- shapiro.test(x); near(test_normality(x ~ 1, data.frame(x))$tables$Normality[c("W", "p_value")], c(s$statistic, s$p.value)) }
  near(test_variance(change ~ arm, trial)$tables$Variance$p_value[3], bartlett.test(change ~ arm, trial)$p.value); h <- cor.test(trial$sbp0, trial$sbp1); near(test_cor(sbp1 ~ sbp0, trial)$tables$Correlation[1, 2:4], c(h$estimate, h$conf.int))
})
test_that("contingency tables", {
  near(test_chisq(response ~ arm, trial)$tables$Test$p_value[1], chisq.test(trial$arm, trial$response)$p.value); set.seed(3); for (i in 1:5) { m <- matrix(rpois(9, 3), 3); m <- m[rowSums(m) > 0, colSums(m) > 0]; near(test_fisher(m)$tables$Test$p_value, fisher.test(m)$p.value) }
  m <- matrix(c(10, 4, 3, 12), 2); f <- fisher.test(m); near(test_fisher(m)$tables$`Odds ratio`[1:2], c(f$estimate, f$conf.int[1]), 1e-3); near(test_mcnemar(~ pain0 + pain1, trial)$tables$Test$p_value[2], mcnemar.test(table(trial$pain0, trial$pain1))$p.value)
  r <- fit_risk(matrix(c(15, 5, 85, 95), 2)); near(r$tables$Effects$Estimate, c(0.10, 3, 15 * 95 / (85 * 5))); expect_equal(sum(as.data.frame(tab_freq(trial, "smoker", missing = TRUE))$N), 360)
  z <- fit_risk(matrix(c(0, 5, 20, 15), 2)); expect_true(all(is.finite(z$tables$Effects$Estimate)))
})
test_that("diagnostic accuracy", {
  r <- fit_diagnostic(disease ~ marker, trial, cutoff = 55); a <- trial$marker[trial$disease == "Present"]; b <- trial$marker[trial$disease == "Absent"]; near(r$auc[[1]], mean(outer(a, b, ">") + outer(a, b, "==") / 2)); near(r$tables$Metrics$Estimate[1:2], c(mean(a >= 55), mean(b < 55)))
  q <- fit_diagnostic(disease ~ I(-marker), trial, direction = "<=", cutoff = -55); near(q$tables$Metrics$Estimate, r$tables$Metrics$Estimate)
})
test_that("ANOVA family", {
  a <- fit_anova(change ~ arm, trial); s <- TukeyHSD(aov(change ~ arm, trial))$arm; p <- tab_posthoc(a, "arm", adjust = "tukey"); near(p$p_adjusted, s[, 4]); near(-p$Upper, s[, 2]); near(a$tables$Welch$p_value, oneway.test(change ~ arm, trial)$p.value)
  l <- lm(change ~ arm * smoker, trial, contrasts = list(arm = "contr.sum", smoker = "contr.sum")); b <- fit_anova(change ~ arm * smoker, trial); near(b$tables$ANOVA$SS[1:3], drop1(l, . ~ ., test = "F")[2:4, 2]); expect_equal(nrow(test_simple(b, "arm", "smoker")$tables[[1]]), 2)
  an <- fit_ancova(sbp1 ~ arm + sbp0, trial); la <- lm(sbp1 ~ arm + sbp0, trial); near(an$tables$`Adjusted means`$Estimate, predict(la, data.frame(arm = levels(trial$arm), sbp0 = mean(trial$sbp0)))); near(an$tables$Slopes$p_value, anova(la, update(la, . ~ . + arm:sbp0))[2, 6])
})
