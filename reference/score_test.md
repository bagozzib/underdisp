# Test that two forecasts of the same counts score equally

A paired test of the hypothesis that two models' held-out scores have
the same mean (Diebold and Mariano 1995): the mean of the per-count
score differences over its standard error. The differences come from two
[`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md)
results made on the same folds or origins, or from two held-out forecast
tables of the same rows. Scores are negatively oriented, so a negative
difference favours the first forecast.

## Usage

``` r
score_test(
  a,
  b,
  score = "rps",
  vcov = c("iid", "unit", "time", "twoway", "hac"),
  unit = NULL,
  time = NULL,
  lag = NULL
)
```

## Arguments

- a, b:

  Two
  [`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md)
  results, or two held-out forecast tables
  (`score(fit, newdata, detail = TRUE)`), of the same rows.

- score:

  The score to compare: `"rps"` (the default), `"logscore"`, or a
  further score both forecasts hold (`"ign"`, `"crps"`, `"dss"`,
  `"brier"`, `"interval"`).

- vcov:

  The variance of the mean difference; see Details.

- unit, time:

  Units and periods of the scored rows, for the clustered and HAC
  variances: one value per scored row, or per row of the cross-validated
  data. Not needed when
  [`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md)
  was given `unit` or `time` and holds its forecast table. Periods must
  be numbers, dates or a factor whose levels are in the periods' order.

- lag:

  For `vcov = "hac"`: the number of lags, counted in scored periods. The
  default for a rolling-origin result is the horizon less one, divided
  by the step between origins and rounded down; otherwise zero. A
  variance with lags needs at least `4 * (lag + 1)` scored periods, and
  is refused with fewer.

## Value

An object of class `"ud_score_test"`: the mean scores of the two
forecasts (`mean_a`, `mean_b`), their `difference`, its standard error
`se`, the `statistic`, its degrees of freedom `df`, the two-sided
`p.value`, the number of counts `n` and of clusters `n_clusters`.

## Details

The variance of the mean difference allows for the dependence the design
leaves in the differences:

- `"iid"`:

  Independent differences; a t reference on the counts less one.

- `"unit"`, `"time"`:

  Dependence within units, or within periods: the variance between the
  clusters' sums, with a t reference on the clusters less one.

- `"twoway"`:

  Dependence within units and within periods: the two one-way variances
  less the variance of their intersection (Cameron, Gelbach and Miller
  2011), with a t reference on the smaller number of clusters less one.
  If that combination is not positive, the larger one-way variance is
  used and the result says so.

- `"hac"`:

  Dependence within periods and between periods up to `lag` apart: the
  variance of the period sums plus twice their autocovariances to `lag`,
  with equal weights, as Diebold and Mariano take them for a forecast
  `lag + 1` periods ahead. Should that sum not be positive, the
  autocovariances are given the declining weights of Newey and
  West (1987) and the result says so. The variance carries the
  small-sample factor of Harvey, Leybourne and Newbold (1997) and the
  reference is a t on the periods less one. With `lag = 0` this is
  `"time"`.

Three limits apply. When one model nests the other, the two forecasts
converge on each other under the hypothesis as their estimation samples
grow, and the reference distribution above no longer holds (Clark and
McCracken 2001, for point forecasts under squared error). With
estimation windows of a fixed length, `cv_score(window = )`, it does
hold (Giacomini and White 2006). K-fold scores come from fits whose
training rows overlap, so their differences are dependent across folds,
and no unbiased estimator of the variance of a K-fold mean exists
(Bengio and Grandvalet 2004). And a variance estimated between few
clusters or periods is itself noisy. The result reports the number of
clusters, and says when the scores are K-fold.

Simulations on panels of 20 to 200 units show what these limits amount
to (rejection rates at the 5 percent level under the hypothesis, 1,000
replications, the ranked probability score). For two models of which
neither nests the other, with a unit effect that both leave out,
`"unit"` rejects in 4 to 6 percent of samples in every design, and
`"iid"` and `"time"` in 6 to 13 percent; `"twoway"` is at or somewhat
below 5 percent. A unit effect is as persistent over periods as anything
can be, and the variances over periods do not allow for it: `"time"` and
`"hac"` reject in 12 to 23 percent of samples on 30 to 60 periods, more
with more periods, so a panel whose units differ needs `"unit"` or
`"twoway"`. For nested models (an irrelevant covariate, or a negative
binomial for Poisson counts) the test rejects in 10 to 18 percent of
samples on K-fold scores with every variance and in 13 to 17 percent on
held-out units with `"unit"` or `"twoway"` (more with the others), and
does not improve with more units; on a rolling origin it rejects in 4 to
8 percent with `"unit"` and in 1 to 3 percent with `"time"`. A variance
with one lag rejects in 9 to 11 percent of samples on 10 to 14 periods
of independent differences and in 6 percent on 29.

## References

Diebold, F. X. and Mariano, R. S. (1995). Comparing predictive accuracy.
*Journal of Business & Economic Statistics* 13(3), 253-263.

Cameron, A. C., Gelbach, J. B. and Miller, D. L. (2011). Robust
inference with multiway clustering. *Journal of Business & Economic
Statistics* 29(2), 238-249.

Newey, W. K. and West, K. D. (1987). A simple, positive semi-definite,
heteroskedasticity and autocorrelation consistent covariance matrix.
*Econometrica* 55(3), 703-708.

Harvey, D., Leybourne, S. and Newbold, P. (1997). Testing the equality
of prediction mean squared errors. *International Journal of
Forecasting* 13(2), 281-291.

Clark, T. E. and McCracken, M. W. (2001). Tests of equal forecast
accuracy and encompassing for nested models. *Journal of Econometrics*
105(1), 85-110.

Giacomini, R. and White, H. (2006). Tests of conditional predictive
ability. *Econometrica* 74(6), 1545-1578.

Bengio, Y. and Grandvalet, Y. (2004). No unbiased estimator of the
variance of K-fold cross-validation. *Journal of Machine Learning
Research* 5, 1089-1105.

## See also

[`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md),
[`calibration_test()`](https://bagozzib.github.io/underdisp/reference/calibration_test.md),
[`compare_models()`](https://bagozzib.github.io/underdisp/reference/compare_models.md)

## Examples

``` r
# \donttest{
set.seed(1); n <- 600; x <- rnorm(n); id <- rep(1:60, each = 10)
d <- data.frame(y = rcpb(n, exp(1 + 0.4 * x), 0.5, truncated = FALSE), x = x, id = id)
folds <- sample(rep(1:5, length.out = n))
fit_a <- function(tr) cpb(y ~ x, tr, truncated = FALSE, se = "none")
fit_b <- function(tr) count_reg(y ~ x, tr, "genpois", se = "none")
a <- cv_score(fit_a, d, folds = folds, unit = "id")
b <- cv_score(fit_b, d, folds = folds, unit = "id")
score_test(a, b, vcov = "unit")
#> Test that two forecasts have the same mean ranked probability score (600 held-out counts)
#>   first 0.6556, second 0.6562; difference -0.0006 (se 0.0003)
#>   t = -1.972 on 59 df, p = 0.05325 (two-sided; clustered by unit, 60 clusters)
#>   the scores are K-fold: their training rows overlap across folds, so the test is approximate
# }
```
