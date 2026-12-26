# Simulated example data. Run from the package root: Rscript data-raw/make_data.R
set.seed(20261226); n <- 360; ex <- function(p, x) as.integer(runif(length(x)) < p)
arm <- factor(sample(rep(c("Placebo", "Low", "High"), n / 3)), c("Placebo", "Low", "High")); A <- as.integer(arm) - 1
sex <- factor(sample(c("Female", "Male"), n, TRUE), c("Female", "Male")); age <- round(pmin(pmax(rnorm(n, 61, 10), 32), 88)); bmi <- round(rnorm(n, 25.4, 3.6), 1)
smoker <- factor(ifelse(runif(n) < plogis(-1.6 + 0.9 * (sex == "Male")), "Yes", "No"), c("No", "Yes")); stage <- factor(sample(c("I", "II", "III"), n, TRUE, c(.35, .4, .25)), c("I", "II", "III")); st <- as.integer(stage) - 1
crp <- round(exp(rnorm(n, 1 + 0.25 * st + 0.03 * (bmi - 25), 0.8)), 2); marker <- round(rnorm(n, 50 + 0.15 * (age - 61) + 4 * st, 10), 1)
sbp0 <- round(rnorm(n, 146 + 0.25 * (age - 61) + 0.6 * (bmi - 25), 12)); sbp1 <- round(sbp0 - c(3, 7, 11)[A + 1] - 0.25 * (sbp0 - 146) + 2.5 * (sex == "Male") * (A == 2) + rnorm(n, 0, 9))
response <- factor(ifelse(runif(n) < plogis(-0.55 + 0.45 * A - 0.45 * st - 0.02 * (age - 61)), "Yes", "No"), c("No", "Yes"))
pain0 <- factor(ifelse(runif(n) < 0.55, "Yes", "No"), c("No", "Yes")); pain1 <- factor(ifelse(runif(n) < ifelse(pain0 == "Yes", 0.55 - 0.1 * A, 0.14), "Yes", "No"), c("No", "Yes"))
fu <- round(runif(n, 0.5, 2.5), 2); visits <- rnbinom(n, size = 1.6, mu = fu * exp(0.35 - 0.25 * A + 0.3 * (smoker == "Yes") + 0.2 * st)); cost <- round(rgamma(n, 2.2, 2.2 / exp(7.1 + 0.15 * st + 0.012 * (age - 61) - 0.08 * A)))
lp <- -0.3 * A + 0.45 * st + 0.03 * (age - 61); t1 <- rweibull(n, 1.25, 48 * exp(-lp / 1.25)); t2 <- rexp(n, 0.006 * exp(0.04 * (age - 61))); cn <- runif(n, 18, 72); tt <- pmin(t1, t2, cn)
time <- round(pmax(tt, 0.1), 1); outcome <- factor(ifelse(tt == cn, "Censored", ifelse(tt == t1, "Relapse", "Death")), c("Censored", "Relapse", "Death")); status <- as.integer(outcome != "Censored")
disease <- factor(ifelse(runif(n) < plogis(-0.7 + 0.11 * (marker - 54)), "Present", "Absent"), c("Absent", "Present"))
trial <- data.frame(id = seq_len(n), site = factor(sample(paste0("S", 1:12), n, TRUE), paste0("S", 1:12)), arm, sex, age, bmi, smoker, stage, crp, marker, disease, sbp0, sbp1, change = sbp1 - sbp0, response, pain0, pain1, visits, fu, cost, time, status, outcome)
trial$bmi[runif(n) < plogis(-2.4 + 0.03 * (age - 61))] <- NA; trial$crp[runif(n) < plogis(-2.1 + 0.5 * st)] <- NA; trial$smoker[runif(n) < 0.05] <- NA

m <- 120; id <- rep(seq_len(m), each = 4); a <- rep(sample(rep(0:1, m / 2)), each = 4); wk <- rep(c(0, 4, 8, 12), m); b0 <- rnorm(m, 0, 6)[id]; b1 <- rnorm(m, 0, 0.35)[id]; ag <- round(rnorm(m, 58, 9))[id]; sx <- sample(c("Female", "Male"), m, TRUE)[id]
trial_long <- data.frame(id, arm = factor(a, 0:1, c("Control", "Active")), sex = factor(sx), age = ag, week = wk, visit = factor(paste0("W", wk), paste0("W", c(0, 4, 8, 12))),
  score = round(52 + 0.1 * (ag - 58) + b0 + (b1 - 0.35 - 0.55 * a) * wk + rnorm(4 * m, 0, 4), 1), symptom = factor(ifelse(runif(4 * m) < plogis(0.7 + b0 / 5 - 0.05 * wk - 0.08 * a * wk), "Yes", "No"), c("No", "Yes")), attacks = rpois(4 * m, exp(1.1 + b0 / 12 - 0.02 * wk - 0.035 * a * wk)))
trial_long <- trial_long[!(trial_long$week > 0 & runif(4 * m) < 0.035), ]; rownames(trial_long) <- NULL

k <- 150; R <- list(); for (i in seq_len(k)) { z <- rgamma(1, 2, 2); a <- i %% 2; g <- round(rnorm(1, 60, 9)); end <- round(runif(1, 12, 48), 1); t <- 0; e <- 1
  repeat { w <- round(max(rexp(1, 0.045 * z * exp(-0.5 * a + 0.02 * (g - 60))), 0.1), 1); s <- min(t + w, end); R[[length(R) + 1]] <- data.frame(id = i, arm = a, age = g, start = t, stop = s, event = as.integer(t + w <= end), enum = e); t <- s; e <- e + 1; if (t >= end) break } }
relapse <- do.call(rbind, R); relapse$start <- round(relapse$start, 1); relapse$stop <- round(relapse$stop, 1); relapse <- relapse[relapse$stop > relapse$start, ]; relapse$arm <- factor(relapse$arm, 0:1, c("Control", "Active")); rownames(relapse) <- NULL
for (o in c("trial", "trial_long", "relapse")) save(list = o, file = file.path("data", paste0(o, ".rda")), compress = "xz", version = 2)
print(summary(trial)); str(trial_long); str(relapse)
