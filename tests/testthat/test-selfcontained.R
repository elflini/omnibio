test_that("no test or model of another package is called", {
  bad <- c("lm", "glm", "aov", "anova", "t.test", "wilcox.test", "chisq.test", "fisher.test", "mcnemar.test", "kruskal.test", "cor.test", "shapiro.test", "bartlett.test", "oneway.test",
    "TukeyHSD", "power.t.test", "power.prop.test", "power.anova.test", "nls", "loess", "ks.test", "binom.test", "prop.test", "mauchly.test", "density", "lm.fit", "glm.fit")
  ns <- asNamespace("omnibio"); used <- unique(unlist(lapply(ls(ns, all.names = TRUE), function(n) { f <- get(n, ns); if (is.function(f)) all.names(body(f)) })))
  expect_length(intersect(bad, used), 0)
  imp <- setdiff(names(getNamespaceImports("omnibio")), c("base", "")); expect_true(all(imp %in% c("graphics", "grDevices", "stats", "utils")))
})
test_that("every example data set and registry file loads", {
  expect_equal(nrow(trial), 360); expect_equal(nrow(data_catalog()), 35); expect_equal(nrow(power_designs()), 59); expect_gt(nrow(variable_dictionary("PBC")), 10)
  skip_if_not_installed("survival"); expect_equal(nrow(load_trial("PBC")), 312); expect_equal(nrow(load_trial("PBC", "all")), 418)
})
