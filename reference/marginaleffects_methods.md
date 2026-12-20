# marginaleffects methods

Methods that let the marginaleffects package (Arel-Bundock, Greifer and
Heiss 2024) work on a fit of any class of this package: `predictions()`,
`comparisons()`, `slopes()`, `hypotheses()` and their averages.

## Usage

``` r
# S3 method for class 'cpb'
get_coef(model, ...)

# S3 method for class 'cpb_fe'
get_coef(model, ...)

# S3 method for class 'gec'
get_coef(model, ...)

# S3 method for class 'count_reg'
get_coef(model, ...)

# S3 method for class 'hurdle_cpb'
get_coef(model, ...)

# S3 method for class 'hurdle_gec'
get_coef(model, ...)

# S3 method for class 'hurdle_count'
get_coef(model, ...)

# S3 method for class 'zi_cpb'
get_coef(model, ...)

# S3 method for class 'zi_gec'
get_coef(model, ...)

# S3 method for class 'zi_count'
get_coef(model, ...)

# S3 method for class 'cpb'
set_coef(model, coefs, ...)

# S3 method for class 'cpb_fe'
set_coef(model, coefs, ...)

# S3 method for class 'gec'
set_coef(model, coefs, ...)

# S3 method for class 'count_reg'
set_coef(model, coefs, ...)

# S3 method for class 'hurdle_cpb'
set_coef(model, coefs, ...)

# S3 method for class 'hurdle_gec'
set_coef(model, coefs, ...)

# S3 method for class 'hurdle_count'
set_coef(model, coefs, ...)

# S3 method for class 'zi_cpb'
set_coef(model, coefs, ...)

# S3 method for class 'zi_gec'
set_coef(model, coefs, ...)

# S3 method for class 'zi_count'
set_coef(model, coefs, ...)

# S3 method for class 'cpb'
get_vcov(model, vcov = NULL, ...)

# S3 method for class 'cpb_fe'
get_vcov(model, vcov = NULL, ...)

# S3 method for class 'gec'
get_vcov(model, vcov = NULL, ...)

# S3 method for class 'count_reg'
get_vcov(model, vcov = NULL, ...)

# S3 method for class 'hurdle_cpb'
get_vcov(model, vcov = NULL, ...)

# S3 method for class 'hurdle_gec'
get_vcov(model, vcov = NULL, ...)

# S3 method for class 'hurdle_count'
get_vcov(model, vcov = NULL, ...)

# S3 method for class 'zi_cpb'
get_vcov(model, vcov = NULL, ...)

# S3 method for class 'zi_gec'
get_vcov(model, vcov = NULL, ...)

# S3 method for class 'zi_count'
get_vcov(model, vcov = NULL, ...)

# S3 method for class 'cpb'
get_predict(model, newdata = NULL, type = "response", ...)

# S3 method for class 'cpb_fe'
get_predict(model, newdata = NULL, type = "response", ...)

# S3 method for class 'gec'
get_predict(model, newdata = NULL, type = "response", ...)

# S3 method for class 'count_reg'
get_predict(model, newdata = NULL, type = "response", ...)

# S3 method for class 'hurdle_cpb'
get_predict(model, newdata = NULL, type = "response", ...)

# S3 method for class 'hurdle_gec'
get_predict(model, newdata = NULL, type = "response", ...)

# S3 method for class 'hurdle_count'
get_predict(model, newdata = NULL, type = "response", ...)

# S3 method for class 'zi_cpb'
get_predict(model, newdata = NULL, type = "response", ...)

# S3 method for class 'zi_gec'
get_predict(model, newdata = NULL, type = "response", ...)

# S3 method for class 'zi_count'
get_predict(model, newdata = NULL, type = "response", ...)
```

## Arguments

- model:

  A fitted `underdisp` model.

- ...:

  Unused.

- coefs:

  A named vector of parameter values.

- vcov:

  `NULL` or `TRUE` for the fit's covariance, `FALSE` for none, or a
  matrix.

- newdata:

  The rows to predict; by default the data of the fit.

- type:

  The `type` of the class's
  [`predict()`](https://rdrr.io/r/stats/predict.html) method.

## Value

`get_coef()` a named vector, `set_coef()` the fit with its parameters
replaced, `get_vcov()` a matrix or `NULL`, and `get_predict()` a data
frame with `rowid` and `estimate`.

## Details

The parameter vector holds the coefficients of every equation and the
dispersion parameter, so the delta method carries the dispersion
parameter. An estimate is the package's own: a slope from `avg_slopes()`
equals the one
[`ame()`](https://bagozzib.github.io/underdisp/reference/ame.md)
reports. `type` is the `type` of the class's
[`predict()`](https://rdrr.io/r/stats/predict.html) method, so the
two-part models give their equation-specific quantities.

The covariance is the fit's own. For the count families
([`count_reg()`](https://bagozzib.github.io/underdisp/reference/count_reg.md),
[`hurdle_count()`](https://bagozzib.github.io/underdisp/reference/hurdle_count.md),
[`zi_count()`](https://bagozzib.github.io/underdisp/reference/zi_count.md))
it is the analytic, robust or clustered covariance chosen at the fit.
For a Katz fit with `delta` above one
([`gec()`](https://bagozzib.github.io/underdisp/reference/gec.md) and
its two-part models with `se = "bootstrap"`) it is the covariance of the
stored draws; the interval is then the delta method's normal interval,
where [`ame()`](https://bagozzib.github.io/underdisp/reference/ame.md)
and
[`first_difference()`](https://bagozzib.github.io/underdisp/reference/first_difference.md)
take the percentile interval of the draws, and the two differ when the
draws are skewed. A matrix can be given as `vcov`; the other choices of
marginaleffects' `vcov` argument are refused, since the kind of standard
error is chosen at the fit.

A CPB fit
([`cpb()`](https://bagozzib.github.io/underdisp/reference/cpb.md),
[`hurdle_cpb()`](https://bagozzib.github.io/underdisp/reference/hurdle_cpb.md),
[`zi_cpb()`](https://bagozzib.github.io/underdisp/reference/zi_cpb.md))
and a Katz fit with `delta` below one get estimates but no standard
errors. Their mean is kinked in the parameters wherever a ceiling
\\\lambda/(1-\alpha)\\ crosses an integer, so a delta-method standard
error depends on the step of the numerical derivative: for the average
slope of one simulated fit it ran from 0.020 to 0.026 over step sizes
where the standard deviation over the bootstrap draws was 0.022, and for
a single row near a ceiling it was about fifty times too large.
[`ame()`](https://bagozzib.github.io/underdisp/reference/ame.md),
[`first_difference()`](https://bagozzib.github.io/underdisp/reference/first_difference.md)
and `predict(interval = )` give these fits intervals from the bootstrap
draws, which involve no derivative; for a hurdle each intensity draw is
paired with a normal draw of the participation coefficients.

For a two-part fit marginaleffects finds the variables of the count
equation only: `avg_slopes()` without `variables` leaves out a covariate
that enters only the second equation, and `datagrid()` and
`newdata = "mean"` do not work. Name the variable (`variables = "z"`)
and give `newdata` as a data frame.

A fit with concentrated unit effects
([`cpb_fe()`](https://bagozzib.github.io/underdisp/reference/cpb_fe.md),
[`gec_fe()`](https://bagozzib.github.io/underdisp/reference/gec_fe.md),
a two-part CPB with `fe`) or zero-equation unit dummies gets estimates
but no standard errors, because its bootstrap draws do not carry a
unit's own effect; `ame(B = )` gives its average effect an interval. A
CPB fit on the floor support is refused.

The methods are registered when marginaleffects is loaded, and loading
this package adds its classes to the option
`marginaleffects_model_classes`.

## References

Arel-Bundock, V., Greifer, N. and Heiss, A. (2024). How to interpret
statistical models using marginaleffects for R and Python. *Journal of
Statistical Software*, 111(9), 1-32.

## Examples

``` r
set.seed(1); x <- rnorm(300)
d <- data.frame(y = rcpb(300, exp(1 + 0.4 * x), 0.5, truncated = FALSE), x = x)
fit <- count_reg(y ~ x, d, family = "genpois")
marginaleffects::avg_slopes(fit)
#> 
#>  Estimate Std. Error  z Pr(>|z|)     S 2.5 % 97.5 %
#>      1.36     0.0758 18   <0.001 238.3  1.22   1.51
#> 
#> Term: x
#> Type: response
#> Comparison: dY/dX
#> 
ame(fit, "x", d)
#>  term contrast     type estimate lower upper method   n
#>     x    dY/dx response    1.364 1.216 1.513  delta 300
```
