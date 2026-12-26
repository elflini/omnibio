near <- function(a, b, tol = 1e-6) expect_lt(max(abs(as.numeric(unlist(a)) - as.numeric(unlist(b)))), tol)
est <- function(m, k = c("Estimate", "SE")) as.matrix(as.data.frame(m$tables$Coefficients)[k])
