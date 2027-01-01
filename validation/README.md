# Validation of omnibio 1.1.1

The scripts were run with R 4.3.3 on Linux. Run them again with `Rscript validation/crosscheck.R`, `Rscript validation/random_data.R` and `Rscript validation/simulation.R`. The reference packages are needed only for these scripts. The simulation was run with version 1.0.0; the estimation functions have not changed since.

## Comparison with other packages

102 of 102 comparisons are within tolerance. *Largest difference* is the largest absolute difference over the compared quantities.

| Area | Quantity | Reference | Largest difference | Tolerance |
|---|---|---|---|---|
| Means and ranks | Welch and Student t test: p, limits | stats::t.test | 1.8e-15 | 1e-06 |
| Means and ranks | Shapiro-Wilk W and p, n = 3 | stats::shapiro.test | 6.4e-15 | 1e-06 |
| Means and ranks | Shapiro-Wilk W and p, n = 5 | stats::shapiro.test | 8.0e-16 | 1e-06 |
| Means and ranks | Shapiro-Wilk W and p, n = 8 | stats::shapiro.test | 2.2e-16 | 1e-06 |
| Means and ranks | Shapiro-Wilk W and p, n = 11 | stats::shapiro.test | 1.1e-16 | 1e-06 |
| Means and ranks | Shapiro-Wilk W and p, n = 12 | stats::shapiro.test | 0.0e+00 | 1e-06 |
| Means and ranks | Shapiro-Wilk W and p, n = 50 | stats::shapiro.test | 1.3e-19 | 1e-06 |
| Means and ranks | Shapiro-Wilk W and p, n = 500 | stats::shapiro.test | 1.0e-15 | 1e-06 |
| Means and ranks | Shapiro-Wilk W and p, n = 5000 | stats::shapiro.test | 2.9e-15 | 1e-06 |
| Means and ranks | Rank-sum test, exact: p, estimate, limits | stats::wilcox.test | 0.0e+00 | 1e-06 |
| Means and ranks | Rank-sum test with ties: p | stats::wilcox.test | 0.0e+00 | 1e-06 |
| Means and ranks | Rank-sum test with ties: estimate, limits | stats::wilcox.test (root to 1e-4) | 4.8e-05 | 1e-03 |
| Means and ranks | Signed-rank test, exact: p, estimate, limits | stats::wilcox.test | 0.0e+00 | 1e-06 |
| Means and ranks | Kruskal-Wallis: H, p | stats::kruskal.test | 0.0e+00 | 1e-06 |
| Means and ranks | Bartlett; Brown-Forsythe | stats::bartlett.test, car::leveneTest | 3.7e-15 | 1e-06 |
| Means and ranks | Pearson r, limits, p; Spearman rho, p | stats::cor.test | 1.2e-64 | 1e-06 |
| ANOVA and ANCOVA | Tukey HSD: p, limits | stats::TukeyHSD | 2.7e-14 | 1e-06 |
| ANOVA and ANCOVA | Welch ANOVA: p | stats::oneway.test | 0.0e+00 | 1e-06 |
| ANOVA and ANCOVA | Unbalanced two-way: Type III SS, p | car::Anova | 3.6e-12 | 1e-06 |
| ANOVA and ANCOVA | Marginal means: estimate, SE | emmeans::emmeans | 2.2e-16 | 1e-06 |
| ANOVA and ANCOVA | Simple pairwise comparisons, Tukey: p | emmeans::pairs | 2.2e-16 | 1e-06 |
| ANOVA and ANCOVA | ANCOVA: adjusted means; slope test p | emmeans, stats::anova | 2.8e-14 | 1e-06 |
| ANOVA and ANCOVA | Repeated measures, mixed design: F | afex::aov_ez | 7.1e-14 | 1e-06 |
| ANOVA and ANCOVA |   GG and HF epsilon, corrected p, Mauchly W and p | afex, car | 4.4e-07 | 1e-06 |
| Categorical data | Chi-squared: statistic, p | stats::chisq.test | 0.0e+00 | 1e-06 |
| Categorical data | Fisher exact p, 2 x 2 | stats::fisher.test | 8.8e-11 | 1e-06 |
| Categorical data | Fisher exact p, 2 x 3 | stats::fisher.test | 1.5e-12 | 1e-06 |
| Categorical data | Fisher exact p, 2 x 4 | stats::fisher.test | 1.2e-11 | 1e-06 |
| Categorical data | Fisher exact p, 3 x 3 | stats::fisher.test | 1.4e-11 | 1e-06 |
| Categorical data | Fisher exact p, 3 x 4 | stats::fisher.test | 5.1e-12 | 1e-06 |
| Categorical data | Fisher exact p, 4 x 3 | stats::fisher.test | 2.9e-12 | 1e-06 |
| Categorical data | Conditional odds ratio and exact limits | stats::fisher.test (root to 1e-4) | 9.5e-04 | 5e-03 |
| Categorical data | McNemar: asymptotic, corrected, exact p | stats::mcnemar.test, binom.test | 0.0e+00 | 1e-06 |
| Categorical data | AUC with DeLong limits | pROC::ci.auc | 1.1e-16 | 1e-06 |
| Regression | Linear regression: estimates, SE, p | stats::lm | 3.6e-15 | 1e-06 |
| Regression | Leverage, standardised residuals, Cook's distance | stats | 2.3e-13 | 1e-06 |
| Regression | Breusch-Pagan and score test: p | lmtest::bptest, car::ncvTest | 8.8e-14 | 1e-06 |
| Regression | Generalised VIF | car::vif | 0.0e+00 | 1e-06 |
| Regression | Durbin-Watson exact p | lmtest::dwtest | 1.1e-11 | 1e-06 |
| Regression | GLM binomial, logit: estimates, SE, AIC | stats::glm | 5.3e-08 | 5e-05 |
| Regression | GLM binomial, probit: estimates, SE, AIC | stats::glm | 1.3e-06 | 5e-05 |
| Regression | GLM binomial, cloglog: estimates, SE, AIC | stats::glm | 1.2e-05 | 5e-05 |
| Regression | GLM poisson, log: estimates, SE, AIC | stats::glm | 1.1e-11 | 5e-05 |
| Regression | GLM quasipoisson, log: estimates, SE | stats::glm | 5.4e-12 | 5e-05 |
| Regression | GLM Gamma, log: estimates, SE, AIC | stats::glm | 1.1e-07 | 5e-05 |
| Regression | GLM Gamma, inverse: estimates, SE, AIC | stats::glm | 1.1e-12 | 5e-05 |
| Regression | GLM inverse.gaussian, log: estimates, SE, AIC | stats::glm | 2.0e-06 | 5e-05 |
| Regression | GLM inverse.gaussian, 1/mu^2: estimates, SE, AIC | stats::glm | 6.2e-16 | 5e-05 |
| Regression | Negative binomial: estimates, SE, theta, log-likelihood | MASS::glm.nb | 9.6e-12 | 1e-05 |
| Survival | Kaplan-Meier with limits | survival::survfit | 4.4e-16 | 1e-06 |
| Survival | Median survival and lower limits | survival::survfit | 0.0e+00 | 1e-06 |
| Survival | RMST and SE | survival::survfit | 3.6e-15 | 1e-06 |
| Survival | Log-rank, plain and stratified | survival::survdiff | 4.6e-14 | 1e-06 |
| Survival | Cox, efron: estimates, SE, log-likelihood, C-index | survival::coxph | 2.3e-13 | 1e-06 |
| Survival |   martingale residuals, dfbeta, test of PH (efron) | survival | 1.3e-14 | 1e-06 |
| Survival | Cox, breslow: estimates, SE, log-likelihood, C-index | survival::coxph | 4.5e-13 | 1e-06 |
| Survival |   martingale residuals, dfbeta, test of PH (breslow) | survival | 1.2e-14 | 1e-06 |
| Survival | Cox: predicted survival with limits | survival::survfit | 3.3e-16 | 1e-06 |
| Survival | Stratified Cox | survival::coxph | 9.9e-16 | 1e-06 |
| Survival | Andersen-Gill, robust SE | survival::coxph | 1.4e-16 | 1e-06 |
| Survival | Time-dependent effect | survival::coxph with tt() | 1.4e-09 | 1e-06 |
| Survival | Gamma frailty: variance, marginal log-likelihood | survival::coxph | 1.7e-04 | 1e-03 |
| Survival | Gamma frailty at this variance: estimates | survival::coxph | 1.4e-13 | 1e-06 |
| Survival | AFT exponential: estimates, SE, log-likelihood | survival::survreg | 1.2e-08 | 1e-05 |
| Survival | AFT weibull: estimates, SE, log-likelihood | survival::survreg | 3.4e-07 | 1e-05 |
| Survival | AFT lognormal: estimates, SE, log-likelihood | survival::survreg | 9.6e-08 | 1e-05 |
| Survival | AFT loglogistic: estimates, SE, log-likelihood | survival::survreg | 8.9e-08 | 1e-05 |
| Survival | Seven distributions: log-likelihood | omnisurv::fit_parametric | 4.7e-10 | 1e-05 |
| Survival | Cumulative incidence | cmprsk::cuminc | 5.6e-16 | 1e-06 |
| Survival |   its standard error (different estimators) | cmprsk::cuminc | 3.0e-04 | 1e-03 |
| Survival | Gray's test | cmprsk::cuminc | 6.4e-14 | 1e-06 |
| Survival | Fine-Gray: estimates, SE | cmprsk::crr | 3.0e-06 | 1e-05 |
| Repeated measurements | Random intercept: estimates, SE, REML log-likelihood | lme4::lmer | 1.2e-06 | 1e-05 |
| Repeated measurements |   Satterthwaite df | lmerTest | 3.5e-04 | 1e-02 |
| Repeated measurements |   Type III F | lmerTest::anova | 1.8e-05 | 1e-03 |
| Repeated measurements | Random slope: estimates, SE, REML log-likelihood | lme4::lmer | 2.3e-05 | 1e-04 |
| Repeated measurements |   Satterthwaite df | lmerTest | 8.3e-03 | 5e-02 |
| Repeated measurements | Logistic mixed model, Laplace: estimates, SE | lme4::glmer | 1.1e-03 | 2e-03 |
| Repeated measurements |   log-likelihood | lme4::glmer | 4.0e-04 | 1e-03 |
| Repeated measurements | Logistic mixed model, 9 quadrature points: estimates, SE | lme4::glmer | 1.3e-06 | 2e-03 |
| Repeated measurements |   log-likelihood | lme4::glmer | 1.2e-11 | 1e-03 |
| Repeated measurements | Poisson mixed model: estimates, SE | lme4::glmer | 6.9e-04 | 2e-03 |
| Repeated measurements | GEE independence, gaussian: estimates, robust SE | geepack::geeglm | 7.1e-15 | 1e-04 |
| Repeated measurements | GEE independence, binomial: estimates, robust SE | geepack::geeglm | 1.0e-15 | 1e-04 |
| Repeated measurements | GEE independence, poisson: estimates, robust SE | geepack::geeglm | 4.3e-16 | 1e-04 |
| Repeated measurements | GEE exchangeable, gaussian: estimates, robust SE | geepack::geeglm | 2.6e-09 | 1e-04 |
| Repeated measurements | GEE exchangeable, binomial: estimates, robust SE | geepack::geeglm | 2.3e-08 | 1e-04 |
| Repeated measurements | GEE exchangeable, poisson: estimates, robust SE | geepack::geeglm | 9.3e-09 | 1e-04 |
| Repeated measurements | GEE ar1, gaussian: estimates, robust SE | geepack::geeglm | 2.9e-06 | 1e-04 |
| Repeated measurements | GEE ar1, binomial: estimates, robust SE | geepack::geeglm | 8.4e-06 | 1e-04 |
| Repeated measurements | GEE ar1, poisson: estimates, robust SE | geepack::geeglm | 1.9e-06 | 1e-04 |
| Repeated measurements | GEE unstructured, gaussian: estimates, robust SE | geepack::geeglm | 5.6e-06 | 1e-04 |
| Repeated measurements | GEE unstructured, binomial: estimates, robust SE | geepack::geeglm | 1.8e-07 | 1e-04 |
| Repeated measurements | GEE unstructured, poisson: estimates, robust SE | geepack::geeglm | 1.8e-06 | 1e-04 |
| Multiple imputation | Rubin's rules: estimates, SE, df, FMI | mice::pool | 1.4e-13 | 1e-06 |
| Sample size | Two-sample t, one-way ANOVA, two proportions: N | stats::power.* | 0.0e+00 | 1e-06 |
| Comparison of survival models | Cox: likelihood ratio, p | survival::anova.coxph | 1.1e-13 | 1e-06 |
| Comparison of survival models | Cox: AIC, BIC | stats::AIC, BIC | 1.1e-13 | 1e-06 |
| Comparison of survival models | Stratified Cox: likelihood ratio | survival::anova.coxph | 3.4e-13 | 1e-06 |
| Comparison of survival models | AFT weibull: likelihood ratio | survival::anova.survreg | 6.5e-11 | 1e-06 |
| Comparison of survival models | AFT lognormal: likelihood ratio | survival::anova.survreg | 1.5e-11 | 1e-06 |
| Comparison of survival models | AFT loglogistic: likelihood ratio | survival::anova.survreg | 2.0e-11 | 1e-06 |

## Random data sets

`Rscript validation/random_data.R` compares 42 quantities on up to 300 random data sets each (9,892 comparisons), with varying sample sizes, numbers of groups, ties, rounding and missing values. All are within tolerance. Data sets for which the reference function did not converge or gave infinite estimates are skipped. Differences are relative where the reference exceeds 1 in absolute value.

| Quantity | Reference | Data sets | Largest difference | Tolerance |
|---|---|---|---|---|
| t tests: p, lower limit | stats::t.test | 296 | 2.0e-15 | 1e-06 |
| Rank-sum test: p | stats::wilcox.test | 296 | 0.0e+00 | 1e-06 |
| Rank-sum test: limits of the shift | stats::wilcox.test | 296 | 9.9e-05 | 2e-03 |
| Kruskal-Wallis: p | stats::kruskal.test | 296 | 0.0e+00 | 1e-06 |
| Chi-squared test: p | stats::chisq.test | 294 | 0.0e+00 | 1e-06 |
| Fisher's exact test, r x c: p | stats::fisher.test | 294 | 4.0e-10 | 1e-06 |
| tab_one(): p as printed (3 decimals) | stats::t.test, lm | 296 | 0.0e+00 | 1e-03 |
| One-way ANOVA: p | stats::lm | 296 | 2.2e-14 | 1e-06 |
| Welch ANOVA: p | stats::oneway.test | 296 | 3.6e-15 | 1e-06 |
| Tukey: adjusted p | stats::TukeyHSD | 296 | 1.4e-14 | 1e-05 |
| Tukey: differences | stats::TukeyHSD | 296 | 6.0e-15 | 1e-06 |
| Linear regression: b, SE, p | stats::lm | 294 | 3.5e-15 | 1e-06 |
| Linear regression: AIC | stats::AIC | 294 | 3.0e-15 | 1e-06 |
| Tests of terms: p | stats::drop1 | 294 | 5.4e-13 | 1e-06 |
| Cook's distance | stats::cooks.distance | 294 | 1.1e-13 | 1e-06 |
| Prediction intervals | stats::predict | 294 | 2.7e-14 | 1e-06 |
| Poisson regression: b, SE | stats::glm | 295 | 5.4e-08 | 1e-05 |
| Median survival and limits | survival::survfit | 296 | 0.0e+00 | 1e-06 |
| RMST | survival::survfit | 296 | 6.6e-16 | 1e-06 |
| Log-rank statistic | survival::survdiff | 296 | 1.3e-14 | 1e-06 |
| Cox regression: b, SE | survival::coxph | 289 | 6.8e-15 | 1e-05 |
| C-index | survival::coxph | 289 | 1.1e-16 | 1e-06 |
| Proportional hazards test: p | survival::cox.zph | 289 | 5.3e-15 | 1e-05 |
| Martingale residuals | survival::coxph | 289 | 8.9e-15 | 1e-05 |
| Weibull AFT: b, SE | survival::survreg | 292 | 7.0e-07 | 1e-04 |
| Pearson correlation: p | stats::cor.test | 296 | 2.2e-16 | 1e-06 |
| Shapiro-Wilk: p | stats::shapiro.test | 296 | 3.5e-13 | 1e-05 |
| Signed-rank test: p | stats::wilcox.test | 296 | 0.0e+00 | 1e-06 |
| McNemar: p | stats::mcnemar.test | 295 | 0.0e+00 | 1e-06 |
| Logistic regression: b, SE | stats::glm | 271 | 3.1e-07 | 1e-05 |
| Mixed model: b, SE | lmerTest::lmer | 100 | 1.9e-05 | 1e-04 |
| Mixed model: Satterthwaite df | lmerTest::lmer | 100 | 1.0e-04 | 5e-03 |
| Mixed model: Type III F | lmerTest::anova | 100 | 5.7e-05 | 1e-03 |
| Mixed model: marginal means | emmeans | 100 | 5.4e-07 | 1e-04 |
| Logistic mixed model, 9 points: b | lme4::glmer | 100 | 5.1e-05 | 2e-03 |
| Logistic mixed model, 9 points: SE | lme4::glmer | 91 | 4.3e-06 | 1e-02 |
| GEE, exchangeable: b | geepack::geeglm | 100 | 5.2e-06 | 1e-02 |
| Fine-Gray: b, SE | cmprsk::crr | 100 | 8.4e-04 | 1e-03 |
| Gray's test statistic | cmprsk::cuminc | 100 | 5.7e-15 | 1e-05 |
| Cumulative incidence | cmprsk::cuminc | 100 | 1.1e-16 | 1e-06 |
| Random slope: b, SE | lme4::lmer | 47 | 7.9e-04 | 2e-03 |
| Random slope: REML log-likelihood | lme4::lmer | 47 | 3.7e-07 | 1e-04 |

## Simulation

Run with version 1.0.0; the estimation code of these models has not changed since. 500 replicates each; the Monte Carlo standard error of a 95% coverage is about 0.010.

| Setting | Parameter | Truth | Mean estimate | Coverage of the 95% interval |
|---|---|---|---|---|
| MI (pmm, logreg, polyreg), MAR, m = 10 | x | 0.5 | 0.504 | 0.956 |
| MI (pmm, logreg, polyreg), MAR, m = 10 | b1 | 0.6 | 0.605 | 0.960 |
| MI (pmm, logreg, polyreg), MAR, m = 10 | kb | 0.4 | 0.406 | 0.966 |
| MI (pmm, logreg, polyreg), MAR, m = 10 | kc | 0.8 | 0.802 | 0.946 |
| Complete cases of the same data | x | 0.5 | 0.434 | 0.870 |
| Complete cases of the same data | b1 | 0.6 | 0.510 | 0.918 |
| Complete cases of the same data | kb | 0.4 | 0.343 | 0.950 |
| Complete cases of the same data | kc | 0.8 | 0.677 | 0.902 |
| mice, same settings | x | 0.5 | 0.503 | 0.958 |
| mice, same settings | b1 | 0.6 | 0.605 | 0.960 |
| mice, same settings | kb | 0.4 | 0.405 | 0.938 |
| mice, same settings | kc | 0.8 | 0.805 | 0.940 |
| Linear mixed model, 24 clusters, random slope | g | 0.8 | 0.777 | 0.964 |
| Linear mixed model, 24 clusters, random slope | t | 0.3 | 0.297 | 0.958 |
| Linear mixed model, 24 clusters, random slope | g:t | 0.2 | 0.203 | 0.954 |
| Logistic mixed model, 150 clusters, 9 points | g | 0.8 | 0.811 | 0.952 |
| Logistic mixed model, 150 clusters, 9 points | t | 0.3 | 0.300 | 0.958 |
| Gamma frailty Cox, 100 clusters of 4 | g | 0.5 | 0.493 | 0.970 |
| Fine-Gray, n = 300 | x | 0.5 | 0.498 | 0.956 |

The low coverage of the complete-case analysis is expected: the data are missing at random given the outcome.

## Not compared with an external program

- Sample sizes: the 59 designs give the same numbers as BioStatLab 0.7.14, whose formulas they follow. They were not compared with nQuery, PASS or similar programs. Designs for rank tests, generalized linear models, mixed models and survival use approximations.
- Fisher's exact test for tables too large to enumerate: 100,000 random tables, so the last digits vary.
- Figures were checked by eye only.

## Known differences from other packages

- `fit_glm()` divides the deviance change by the Pearson dispersion in F tests.
- `fit_gee()` with an AR(1) structure uses another moment estimator of the correlation than geepack. In 60 random data sets of binary outcomes the coefficients differed by more than 0.05 in 6.
- The Hodges-Lehmann estimate of the signed-rank test keeps zero differences; `wilcox.test()` drops them.
- `power_calc()`: the minimum-N rule of BioStatLab for `precision_diag` and `logistic` was corrected, and `r2_x` is 0 unless given.
