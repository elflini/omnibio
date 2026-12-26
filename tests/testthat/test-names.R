test_that("variable names with spaces are handled like ordinary names", {
  d <- trial; names(d)[match(c("arm", "bmi", "change"), names(d))] <- c("study arm", "body mass", "bp change")
  a <- fit_lm(change ~ arm + bmi, trial); b <- fit_lm(`bp change` ~ `study arm` + `body mass`, d)
  expect_equal(as.data.frame(tab_model(a))$Estimate, as.data.frame(tab_model(b))$Estimate); expect_equal(as.data.frame(tab_model(b))$Variable, rep(c("study arm", "body mass"), c(3, 1)))
  expect_equal(as.data.frame(tab_unimulti(a))$uni_est, as.data.frame(tab_unimulti(b))$uni_est); expect_equal(as.data.frame(tab_posthoc(a, "arm"))$Estimate, as.data.frame(tab_posthoc(b, "study arm"))$Estimate)
  expect_equal(sum(grepl("Interaction", as.data.frame(explain_model(b, "en"))$Explanation)), 0)
})
test_that("tab_one() picks its variables", {
  v <- unique(as.data.frame(tab_one(trial, by = "arm"))$Variable); expect_false(any(c("id", "arm") %in% v)); expect_true(all(c("age", "sex", "bmi") %in% v))
})
