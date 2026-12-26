# omnibio 1.0.0

All functions were checked against their help pages, and the estimates and tests were compared with established packages on random data sets.

## Corrections of results

* Expressions in formulas are now evaluated. Version 0.1.0 dropped them in some functions without a message: `test_cor(log(x) ~ y)` correlated the untransformed variable, `test_chisq()`, `test_fisher()`, `tab_cross()`, `test_kruskal()`, `test_normality()` and `test_variance()` used the original values instead of groups such as `(age > 60)` or `cut(age, 3)`, and `strata(cut(age, 2))` used one stratum per value. `fit_anova()`, `fit_km()`, `fit_risk()`, `fit_diagnostic()`, `test_mcnemar()` and `test_t()`, which stopped with an error, now accept such terms.
* `interpret()` states the correct hypotheses for one-sided tests and for reference values other than zero, and no longer mentions an adjustment for other variables if the model has only one. `plot_rejection()` draws the region of one-sided t tests in one tail.
* `offset()` stops with an error in `fit_anova()`, `fit_ancova()`, `fit_lmm()` and `fit_finegray()`, which ignored it before.
* `compare_models()` stops if the models have different outcomes or observations and gives no p-value for models that are not nested.
* `fit_ancova()`, `compare_poly()` and `fit_cox(tvc = )` work with variable names that contain spaces.
* `plot_forest()` shows the confidence level of the model in its header (it always said 95%), and `plot_roc()` uses the level of the model.
* The figure of a stratified or weighted log-rank test shows the p-value of that test.
* The Welch test for two groups, also in `tab_one()`, gives a p-value if one group has no variation.

## Other changes

* `tab_one()`: the help page explains which test is used; `test` and `smd` without `by` give a message.
* `fit_km()`, `fit_cif()` and `test_gray()` refuse `strata()`, which had no effect.
* `test_wilcoxon()` says so if exact p-values were requested but ties prevent them.
* `plot_ph()` uses its `title` argument. `plot_forest()` accepts labels for contrasts.
* Clearer error messages in `tab_freq()`, `tab_model()`, `tab_unimulti()` and `plot_profile()`.
* `validation/random_data.R` compares 42 quantities on random data sets.

# omnibio 0.1.0

* First release. Covers the analyses of the BioStatLab 0.7.14 Shiny application as console functions, without Shiny and without contributed packages.
