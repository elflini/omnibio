# omnibio

**Self-Contained Biostatistics with Publication-Ready Tables and Figures**

Jin Hyun Nam (Bio-Health Big Data Lab)

omnibio runs the analyses of the BioStatLab teaching app from the R command line: descriptive statistics, tests, regression, survival analysis, repeated measurements, multiple imputation and sample size. The package estimates every test and model with its own code, so it installs without any contributed package. All results share the same functions for tables, figures, interpretation and export.

> BioStatLab 앱의 분석을 R 명령어로 실행하는 패키지입니다. [한국어 안내](https://elflini.github.io/omnibio/README.ko.html) · [함수 매뉴얼](https://elflini.github.io/omnibio/manual/omnibio-functions.html)

![Example figures](man/figures/README-overview.png)

## Installation

omnibio needs R 4.1 or later and nothing else.

### Windows (R 4.3 or later)

```r
install.packages("https://elflini.github.io/omnibio/downloads/omnibio_1.0.0.zip",
                 repos = NULL, type = "win.binary")
```

If you downloaded the .zip file, do not unzip it. Run `install.packages(file.choose(), repos = NULL, type = "win.binary")` and select it. If the .zip does not install, use the .tar.gz below.

### macOS, Linux and other R versions

```r
install.packages("https://elflini.github.io/omnibio/downloads/omnibio_1.0.0.tar.gz",
                 repos = NULL, type = "source")
```

### From GitHub

```r
if (!requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")
remotes::install_github("elflini/omnibio")
```

## Getting started

```r
library(omnibio)

# Baseline table and group comparison
tab_one(trial, c("age", "sex", "stage"), by = "arm")
tt <- test_t(change ~ arm, trial, groups = c("High", "Placebo"))
tt
interpret(tt, lang = "en")
plot_rejection(tt)

# Regression
g <- fit_logistic(response ~ arm + age + stage, trial, event = "Yes")
tab_model(g); plot_forest(g)

# Survival
km <- fit_km(Surv(time, status) ~ arm, trial)
plot_km(km, median = TRUE)
fit_cox(Surv(time, status) ~ arm + age, trial)

# Export
export_xlsx("Table 1" = tab_one(trial, by = "arm"), "Model" = tab_model(g), file = "results.xlsx")
bio_report(tt, g, km, file = "report.html", interpretation = "en")
```

## What it covers

| Area | Methods |
|---|---|
| Description | Table 1, frequencies, cross tables, correlation matrix, distribution and bivariate plots |
| Means and ranks | t tests, Wilcoxon tests, one-way and factorial ANOVA, Welch, ANCOVA, Kruskal-Wallis, post hoc tests, simple effects |
| Categorical data | Risk difference, risk ratio, odds ratio, chi-squared, Fisher, McNemar, diagnostic accuracy, ROC |
| Regression | Linear, polynomial, logistic, Poisson, negative binomial, gamma, inverse Gaussian, diagnostics, model comparison |
| Survival | Kaplan-Meier, log-rank tests, RMST, Cox (stratified, recurrent events, time-varying effects, frailty), parametric, AFT, cumulative incidence, Gray, Fine-Gray |
| Repeated measurements | Repeated measures ANOVA, linear mixed models, logistic and Poisson mixed models, GEE |
| Missing data | Missing-data patterns, multiple imputation by chained equations, Rubin's rules |
| Sample size | Sample size, power and precision for 59 designs |
| Interpretation and export | Hypotheses and interpretations in Korean or English, rejection-region plots, Excel, Word, CSV, HTML report |

## Validation

96 comparisons with established R packages and 42 quantities compared on random data sets all agree within tolerance, and the coverage of confidence intervals was checked by simulation for imputation, mixed models, frailty and Fine-Gray models. See [validation/README.md](validation/README.md).

## Notes

- `trial`, `trial_long` and `relapse` are simulated. The 35 public data sets of the app are loaded by `load_trial()` from the packages that contain them.
- Kaplan-Meier limits use the log transformation by default, whereas omnisurv uses log-log.
- Mixed models support one grouping factor with a random intercept, or a random intercept and slope.
- The location estimate of the signed-rank test keeps zero differences and can differ slightly from `wilcox.test()`.
- Some function names also exist in omnisurv and omnimeta. Write `omnibio::fit_km()` when the packages are loaded together.

## License

GPL (>= 3)
