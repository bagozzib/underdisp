# The non-randomized probability integral transform of count forecasts

For a count y with predicted distribution function F, the probability
integral transform is not one number but the interval from F(y - 1) to
F(y). `pit()` returns those two values for every scored count and the
mean PIT distribution function of Czado, Gneiting and Held (2009), which
for calibrated forecasts is the diagonal in expectation.
[`pit_hist()`](https://bagozzib.github.io/underdisp/reference/pit_hist.md)
draws its histogram.

## Usage

``` r
pit(x, newdata = NULL, weights = NULL, offset = NULL, points = 101L)
```

## Arguments

- x:

  A fitted model of the package, a forecast table
  (`score(..., detail = TRUE)`), or a
  [`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md)
  result (its held-out rows). The held-out tools are for fits on King's
  support.

- newdata, weights, offset:

  For a fitted model: held-out rows and their frequency weights and
  offset, as in
  [`score()`](https://bagozzib.github.io/underdisp/reference/score.md).
  The rows must not be among those the model was fit to. Without
  `newdata` the transform is in sample, where a model looks better
  calibrated than it is.

- points:

  Number of points of the unit interval at which the mean distribution
  function is given (default 101).

## Value

An object of class `"ud_pit"`: `lower` and `upper`, F(y - 1) and F(y)
for each count; `u` and `cdf`, the mean PIT distribution function; and
`n_outside`. Its
[`plot()`](https://rdrr.io/r/graphics/plot.default.html) method draws
`cdf` against the diagonal.

## Details

A count to which the model gives no probability has a transform that is
a point, not an interval: at one for a count above the model's support
(above a CPB's ceiling), where F(y - 1) = F(y) = 1, and at zero for a
count below it (a zero of a unit a hurdle holds at certain
participation), where both are 0. `n_outside` counts the scored counts
whose predicted probability is at or below 1e-12, which are these and
any count far in a tail.

## References

Czado, C., Gneiting, T. and Held, L. (2009). Predictive model assessment
for count data. *Biometrics* 65(4), 1254-1261.

## See also

[`pit_hist()`](https://bagozzib.github.io/underdisp/reference/pit_hist.md),
[`marginal_calibration()`](https://bagozzib.github.io/underdisp/reference/marginal_calibration.md),
[`calibration_test()`](https://bagozzib.github.io/underdisp/reference/calibration_test.md)

## Examples

``` r
set.seed(1); n <- 400; x <- rnorm(n)
d <- data.frame(y = rcpb(n, exp(1 + 0.4 * x), 0.5, truncated = FALSE), x = x)
fit <- count_reg(y ~ x, d[1:300, ], "poisson", se = "none")
p <- pit(fit, newdata = d[301:400, ])
plot(p)
```
