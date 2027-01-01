C <- data_catalog(full = TRUE); tsv <- omnibio:::.tsv
test_that("every catalogued data set is in the package and matches its description", {
  expect_equal(nrow(C), 141); expect_false(anyDuplicated(tolower(C$Dataset)) > 0); V <- tsv("variables.tsv")
  for (i in seq_len(nrow(C))) { n <- C$Dataset[i]; d <- getExportedValue("omnibio", n); expect_true(is.data.frame(d), label = n); expect_identical(c(nrow(d), ncol(d)), as.integer(c(C$Rows[i], C$Columns[i])), label = n); v <- variable_dictionary(n); expect_identical(v$Variable, names(d), label = n)
    expect_equal(v$Missing, unname(vapply(d, function(x) sum(is.na(x)), 1)), label = n); for (k in c(C$ID[i], C$Group[i])) if (nzchar(k)) expect_true(all(strsplit(k, " ")[[1]] %in% names(d)), label = paste(n, k)) }
  expect_setequal(V$Dataset, C$Dataset); expect_setequal(unlist(strsplit(data_sources()$Datasets, ", ")), c(C$Dataset, "km_curves", "km_index")); expect_true(all(C$SourcePackage %in% data_sources()$Package)); expect_false(any(!nzchar(C$License)))
})
test_that("the first analysis of every data set runs without another package", {
  skip_on_cran(); before <- loadedNamespaces(); grDevices::pdf(NULL); on.exit(grDevices::dev.off())
  for (i in seq_len(nrow(C))) expect_error(utils::capture.output(suppressWarnings(print(eval(parse(text = C$Example[i]), new.env(parent = asNamespace("omnibio")))))), NA, label = C$Dataset[i])
  expect_length(setdiff(loadedNamespaces(), before), 0)
})
test_that("the catalogue can be searched", {
  expect_setequal(data_catalog("melanoma")$Dataset, c("e1684", "e1690", "e1694", "e2696")); expect_true("PBC" %in% data_catalog("pbc BILI")$Dataset); expect_equal(nrow(data_catalog(TRUE)), 141); expect_equal(ncol(data_catalog(TRUE)), ncol(C))
  expect_equal(nrow(data_catalog(kind = "IPD")), sum(C$KindCode == "IPD")); expect_gt(nrow(data_catalog(kind = "\uac1c\uc778\uc790\ub8cc")), sum(C$KindCode == "IPD")); expect_message(expect_equal(nrow(data_catalog("no such words")), 0), "No data set matches"); expect_error(data_catalog(area = "xyz"), "Available")
  expect_output(print(data_info("strep_tb")), "First analysis")
})
test_that("load_trial() returns the data and explains what is missing", {
  expect_equal(nrow(load_trial("PBC")), 312); expect_equal(nrow(load_trial("pbc", "all")), 418); expect_identical(load_trial("ACTG175"), ACTG175); expect_error(load_trial("colonn"), "Did you mean: colon"); expect_error(load_trial(1), "name of one")
  R <- tsv("removed.tsv"); expect_length(intersect(tolower(R$Dataset), tolower(C$Dataset)), 0); expect_true(all(R$Instead[nzchar(R$Instead)] %in% C$Dataset)); for (n in R$Dataset) expect_error(load_trial(n), "not part of omnibio")
})
test_that("the replacements of removed data sets are correct", {
  b <- subset(bladder1, treatment != "pyridoxine" & enum <= 4 & stop > start); expect_equal(nrow(subset(cirrhosis_prednisone, !duplicated(id))), 488)
  d <- to_long(armd_wide, c("visual4", "visual12", "visual24", "visual52"), id = "subject"); expect_equal(sum(!is.na(d$value)), 867)
  skip_if_not_installed("survival"); s <- survival::bladder2; expect_equal(nrow(b), nrow(s)); expect_equal(sort(paste(b$start, b$stop, b$enum, (b$status == 1) * 1)), sort(paste(s$start, s$stop, s$enum, s$event)))
})
test_that("data shared with survival and MASS have the same values", {
  skip_if_not_installed("survival"); num <- function(d) lapply(as.data.frame(d), function(x) if (is.numeric(x)) as.numeric(x) else as.character(x))
  for (n in c("PBC", "pbcseq", "colon", "gbsg", "lung", "veteran", "ovarian", "retinopathy", "cgd", "nwtco")) { s <- getExportedValue("survival", tolower(n)); d <- load_trial(n, "all"); k <- intersect(names(s), names(d)); expect_equal(num(d)[k], num(s)[k], ignore_attr = TRUE, label = n) }
  skip_if_not_installed("MASS"); expect_equal(num(anorexia), num(MASS::anorexia))
})
test_that("reconstructed curves can be listed and extracted", {
  k <- km_catalog(full = TRUE); expect_equal(nrow(k), 304); z <- table(factor(km_curves$curve, k$curve)); expect_equal(as.integer(z), as.integer(k$n)); expect_equal(as.numeric(tapply(km_curves$event, factor(km_curves$curve, k$curve), sum)), as.numeric(k$events))
  d <- get_km(k$curve[1]); expect_named(d, c("time", "event", "arm")); expect_equal(nrow(d), k$n[1]); expect_true("curve" %in% names(get_km(k$curve[1:2]))); expect_error(get_km("x"), "Unknown curve"); expect_error(km_catalog("Skin"), "Available"); expect_true(all(km_catalog("lung", "os", min_quality = 90)$quality >= 90))
})
