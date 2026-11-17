## The Poisson with unit dummies in closed form, and the check that the count equation's estimates exist.

pfe_data <- function(G = 40, Tt = 6, seed = 51) {
  set.seed(seed); n <- G * Tt; id <- rep(seq_len(G), each = Tt); a <- rnorm(G, 0.5, 0.6)
  x <- rnorm(n) + 0.4 * a[id]; z <- rnorm(n)
  data.frame(y = rpois(n, exp(a[id] + 0.4 * x - 0.2 * z)), x = x, z = z, id = id,
             w = sample(1:3, n, replace = TRUE), lexp = log(runif(n, 0.5, 2)), cl = sample(12, n, replace = TRUE))
}

test_that("the Poisson with unit dummies equals glm (quick)", {
  d <- pfe_data()
  f <- count_reg(y ~ x + z, d, family = "poisson", fe = "id", se = "analytic")
  g <- glm(y ~ x + z + factor(id), d, family = poisson())
  expect_equal(f$coefficients[c("x", "z")], coef(g)[c("x", "z")], tolerance = 1e-7)
  expect_equal(f$loglik, as.numeric(logLik(g)), tolerance = 1e-9)
  expect_equal(unname(f$se.beta[c("x", "z")]), unname(sqrt(diag(vcov(g)))[c("x", "z")]), tolerance = 1e-5)
  expect_true(f$converged)
  ## weights and an offset
  fw <- count_reg(y ~ x + z, d, family = "poisson", fe = "id", se = "analytic", weights = "w", offset = "lexp")
  gw <- glm(y ~ x + z + factor(id) + offset(lexp), d, family = poisson(), weights = w)
  expect_equal(fw$coefficients[c("x", "z")], coef(gw)[c("x", "z")], tolerance = 1e-7)
  expect_equal(unname(fw$se.beta[c("x", "z")]), unname(sqrt(diag(vcov(gw)))[c("x", "z")]), tolerance = 1e-5)
})

test_that("its robust and clustered covariances equal sandwich's on glm", {
  skip_if_not_installed("sandwich")
  d <- pfe_data()
  g <- glm(y ~ x + z + factor(id), d, family = poisson())
  fr <- count_reg(y ~ x + z, d, family = "poisson", fe = "id", se = "robust")
  expect_equal(unname(fr$se.beta[c("x", "z")]), unname(sqrt(diag(sandwich::vcovHC(g, "HC0")))[c("x", "z")]), tolerance = 1e-5)
  fc <- suppressWarnings(count_reg(y ~ x + z, d, family = "poisson", fe = "id", se = "cluster", cluster = "cl"))
  expect_equal(unname(fc$se.beta[c("x", "z")]),
               unname(sqrt(diag(sandwich::vcovCL(g, cluster = d$cl, type = "HC0")))[c("x", "z")]), tolerance = 1e-5)
  ## clustering by the unit is a note, not a warning
  expect_message(fu <- count_reg(y ~ x + z, d, family = "poisson", fe = "id", cluster = "id"), "fixed-effects variable")
  expect_equal(unname(fu$se.beta[c("x", "z")]),
               unname(sqrt(diag(sandwich::vcovCL(g, cluster = d$id, type = "HC0")))[c("x", "z")]), tolerance = 1e-5)
})

test_that("the closed form gives the search's fit (the same model without the closed form)", {
  skip_on_cran()
  d <- pfe_data(G = 15)
  f <- count_reg(y ~ x + z, d, family = "poisson", fe = "id", se = "robust")
  s <- count_reg(y ~ x + z + factor(id), d, family = "poisson", se = "robust")     # dummies by hand: the search
  expect_equal(unname(f$coefficients), unname(s$coefficients), tolerance = 1e-5)
  expect_equal(f$loglik, s$loglik, tolerance = 1e-8)
  expect_equal(unname(f$vcov_full), unname(s$vcov_full), tolerance = 1e-4)
})

test_that("a covariate that predicts zeros perfectly is reported (quick)", {
  set.seed(52); n <- 300; x <- rnorm(n); k <- rbinom(n, 1, 0.1)
  d <- data.frame(y = rpois(n, exp(0.5 + 0.3 * x)), x = x, k = k); d$y[d$k == 1] <- 0L
  expect_warning(f <- count_reg(y ~ x + k, d, family = "poisson", se = "none"), "do not exist: k predicts")
  expect_identical(f$separation$terms, "k")
  expect_identical(sort(f$separation$rows), which(d$k == 1))
  expect_true(f$separation$converged)
  ## a nonnegative covariate that is zero on every positive count
  d$v <- ifelse(d$k == 1, runif(n, 0.5, 2), 0)
  fv <- suppressWarnings(count_reg(y ~ x + v, d, family = "negbin", se = "none"))    # the search also warns: no finite optimum
  expect_identical(fv$separation$terms, "v")
  ## a covariate of both signs on the zero rows separates nothing
  d$s <- ifelse(d$k == 1, rnorm(n), 0)
  f2 <- count_reg(y ~ x + s, d, family = "poisson", se = "none")
  expect_length(f2$separation$rows, 0L)
  ## no separation in ordinary data, and none looked for in a zero-truncated fit
  f3 <- count_reg(y ~ x, d[d$k == 0, ], family = "poisson", se = "none")
  expect_length(f3$separation$rows, 0L); expect_length(f3$separation$terms, 0L)
  expect_null(count_reg(y ~ x, d[d$y > 0, ], family = "poisson", truncated = TRUE, se = "none")$separation)
})

test_that("a unit with no positive count is recorded without a warning", {
  d <- pfe_data(); d$y[d$id %in% c(3, 17)] <- 0L
  expect_no_warning(f <- count_reg(y ~ x + z, d, family = "poisson", fe = "id", se = "analytic"))
  expect_setequal(f$separation$unit_dummies, c("factor(id)3", "factor(id)17"))
  expect_length(f$separation$terms, 0L)
  expect_setequal(f$separation$rows, which(d$id %in% c(3, 17)))
  g <- suppressWarnings(glm(y ~ x + z + factor(id), d, family = poisson()))
  expect_equal(f$coefficients[c("x", "z")], coef(g)[c("x", "z")], tolerance = 1e-6)
  expect_true(all(is.finite(f$se.beta[c("x", "z")])))
})
