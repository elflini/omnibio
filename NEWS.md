# omnibio 1.1.1

* `compare_models()` now compares Cox, accelerated failure time and parametric survival models, which stopped with an error before although the help page names `fit_cox()`. Cox models with different strata or methods for ties are refused, and no likelihood ratio test is given with cluster-robust standard errors or if only one of the models has a frailty. GEE and Fine-Gray models, which have no ordinary likelihood, stop with a message that names the alternative.
* `fit_rm_anova()` and `plot_profile()` no longer fail when the identifier is a factor with unused levels, for example after removing participants.
* `fit_cox(tvc = , tt = log)`: the note names the function of time instead of "NULL". The estimates were correct.
* `BIC()` of a Cox model counts events instead of observations, as the table `Fit` already did. Values of `BIC()` change; the table does not.

# omnibio 1.1.0

The clinical data sets are now part of the package, and no other package is needed to use them.

## Data

* 141 clinical data sets can be used by name, for example `ACTG175`, and each has a help page. `data_catalog()` searches them by words, area, method, design and kind of data. New: `data_info()` shows the design, variables, source, licence and a first analysis of a data set, and `data_sources()` lists the sources with their licences.
* New: `km_catalog()` and `get_km()` give the reconstructed survival curves (304) of 153 oncology trials.
* 26 data sets were left out: 9 repeat another data set, 14 have terms that forbid or do not state redistribution, and 3 contain details that could identify participants. Nine of them could be loaded with version 1.0.1: `GBSG2`, `diabetic`, `bladder2`, `cgd0`, `udca` (repeated), and `licorice_gargle`, `laryngoscope`, `supraclavicular`, `opt` (for teaching only). `load_trial()` names the reason and the replacement.
* The manual contains the description, variables and source of every data set.

## Changes that can affect existing code

* `data_catalog()` has other columns. `Package` is now `SourcePackage` (with `full = TRUE`), `Learning` is replaced by `Methods`, and `Installed` is gone. The first argument is now `search`; `data_catalog(TRUE)` still returns all columns.
* `variable_dictionary()` returns `Values` and `Missing` instead of `Codes`; codes are part of `Description`.
* If 'survival' or 'MASS' is attached before omnibio, R reports that some data sets such as `lung` are masked. The values are the same, except that `epil` has one corrected count (23 instead of 21) that older versions of 'MASS' do not have.

# omnibio 1.0.1

* One-sample `test_t()`: the table `Difference`, which held the sample mean, is now called `Mean` and also shows the difference from the reference value. Code that reads `$tables$Difference` of a one-sample test must use `$tables$Mean`. Two-group and paired tests are unchanged.
* `plot_rejection()`: the label of the observed value no longer overlaps the curve, and a density without an upper bound is no longer drawn with a flat top.
* The help page of `test_t()` is corrected (the Welch and the pooled confidence interval are both shown) and describes the tables, the effect sizes, one-sided intervals, missing values and the order of the groups.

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
