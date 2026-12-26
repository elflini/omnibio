test_that("mixed models agree with nlme", {
  skip_if_not_installed("nlme"); m <- fit_lmm(score ~ arm * week + (1 + week | id), trial_long); g <- nlme::lme(score ~ arm * week, random = ~ week | id, trial_long, control = nlme::lmeControl(opt = "optim")); near(coef(m), nlme::fixef(g), 1e-3); near(m$loglik, logLik(g), 1e-3)
  a <- fit_lmm(score ~ arm + visit + (1 | id), trial_long, REML = FALSE); b <- nlme::lme(score ~ arm + visit, random = ~ 1 | id, trial_long, method = "ML"); near(a$loglik, logLik(b), 1e-4)
})
test_that("GEE with independence equals GLM; GLMM and ANOVA run", {
  g <- fit_gee(attacks ~ arm * week, trial_long, "id", "poisson", "independence"); near(coef(g), coef(glm(attacks ~ arm * week, poisson, trial_long))); e <- fit_gee(symptom ~ arm + week, trial_long, "id", "binomial", "exchangeable"); expect_gt(e$alpha, 0); m1 <- fit_glmm(symptom ~ arm + week + (1 | id), trial_long); m9 <- fit_glmm(symptom ~ arm + week + (1 | id), trial_long, nAGQ = 9); near(coef(m1), coef(m9), 0.1)
  r <- fit_rm_anova(score ~ visit, trial_long, "id"); L <- trial_long[trial_long$id %in% names(which(table(trial_long$id) == 4)), ]; a <- summary(aov(score ~ visit + Error(factor(id)), L))[[2]][[1]]; near(r$tables$ANOVA$F, a[1, 4]); expect_error(fit_rm_anova(score ~ arm, trial_long, "id"), "vary within")
})
