# Marginal calibration of count forecasts

Sets the average predicted probability of each count beside the share of
the scored counts that took that value. Forecasts are marginally
calibrated when the two agree (Gneiting, Balabdaoui and Raftery 2007);
the differences show which counts the model predicts too often or too
rarely. The mean predictive standard deviation is returned as a measure
of sharpness, which among calibrated forecasts should be as small as
possible.

## Usage

``` r
marginal_calibration(
  x,
  newdata = NULL,
  weights = NULL,
  offset = NULL,
  kmax = NULL
)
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

- kmax:

  Largest count shown on its own; larger counts are pooled into a last
  row. The default is the largest scored count.

## Value

An object of class `"ud_marcal"`: `table`, a data frame of `count`,
`predicted`, `observed` and their `difference` (predicted minus
observed); and `sharpness`. Its
[`plot()`](https://rdrr.io/r/graphics/plot.default.html) method draws
the differences.

## Details

A model has been tuned to the counts it was fit to, so in sample the
diagram flatters it. It is meant for held-out counts.

## References

Gneiting, T., Balabdaoui, F. and Raftery, A. E. (2007). Probabilistic
forecasts, calibration and sharpness. *Journal of the Royal Statistical
Society B* 69(2), 243-268.

Czado, C., Gneiting, T. and Held, L. (2009). Predictive model assessment
for count data. *Biometrics* 65(4), 1254-1261.

## See also

[`pit()`](https://bagozzib.github.io/underdisp/reference/pit.md),
[`calibration_test()`](https://bagozzib.github.io/underdisp/reference/calibration_test.md),
[`rootogram()`](https://bagozzib.github.io/underdisp/reference/rootogram.md)

## Examples

``` r
set.seed(1); n <- 400; x <- rnorm(n)
d <- data.frame(y = rcpb(n, exp(1 + 0.4 * x), 0.5, truncated = FALSE), x = x)
fit <- count_reg(y ~ x, d[1:300, ], "poisson", se = "none")
marginal_calibration(fit, newdata = d[301:400, ])
#> Marginal calibration of 100 held-out counts: average predicted probability and observed share of each count
#>  count predicted observed difference
#>      0    0.0768    0.040   0.036753
#>      1    0.1646    0.180  -0.015416
#>      2    0.2011    0.250  -0.048868
#>      3    0.1850    0.180   0.004987
#>      4    0.1426    0.190  -0.047419
#>      5    0.0973    0.080   0.017286
#>      6    0.0606    0.040   0.020602
#>      7    0.0351    0.030   0.005062
#>      8    0.0190    0.000   0.019011
#>      9    0.0097    0.010  -0.000298
#>    10+    0.0083    0.000   0.008301
#>   largest difference 0.049; sharpness (mean predictive standard deviation) 1.733
```
