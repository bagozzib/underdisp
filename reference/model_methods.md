# Formula, terms, model frame and design matrix of a fitted model

The standard accessors for every fit class of the package, so that
[`stats::update()`](https://rdrr.io/r/stats/update.html) and packages
that work from these methods can use a fit.

## Usage

``` r
# S3 method for class 'cpb'
terms(x, ...)

# S3 method for class 'cpb_fe'
terms(x, ...)

# S3 method for class 'gec'
terms(x, ...)

# S3 method for class 'count_reg'
terms(x, ...)

# S3 method for class 'hurdle_cpb'
terms(x, model = "count", ...)

# S3 method for class 'hurdle_gec'
terms(x, model = "count", ...)

# S3 method for class 'hurdle_count'
terms(x, model = "count", ...)

# S3 method for class 'zi_cpb'
terms(x, model = "count", ...)

# S3 method for class 'zi_gec'
terms(x, model = "count", ...)

# S3 method for class 'zi_count'
terms(x, model = "count", ...)

# S3 method for class 'hurdle_cpb'
formula(x, model = "count", ...)

# S3 method for class 'hurdle_gec'
formula(x, model = "count", ...)

# S3 method for class 'hurdle_count'
formula(x, model = "count", ...)

# S3 method for class 'zi_cpb'
formula(x, model = "count", ...)

# S3 method for class 'zi_gec'
formula(x, model = "count", ...)

# S3 method for class 'zi_count'
formula(x, model = "count", ...)

# S3 method for class 'cpb'
model.frame(formula, ...)

# S3 method for class 'cpb_fe'
model.frame(formula, ...)

# S3 method for class 'gec'
model.frame(formula, ...)

# S3 method for class 'count_reg'
model.frame(formula, ...)

# S3 method for class 'hurdle_cpb'
model.frame(formula, model = "count", ...)

# S3 method for class 'hurdle_gec'
model.frame(formula, model = "count", ...)

# S3 method for class 'hurdle_count'
model.frame(formula, model = "count", ...)

# S3 method for class 'zi_cpb'
model.frame(formula, model = "count", ...)

# S3 method for class 'zi_gec'
model.frame(formula, model = "count", ...)

# S3 method for class 'zi_count'
model.frame(formula, model = "count", ...)

# S3 method for class 'cpb'
model.matrix(object, ...)

# S3 method for class 'cpb_fe'
model.matrix(object, ...)

# S3 method for class 'gec'
model.matrix(object, ...)

# S3 method for class 'count_reg'
model.matrix(object, ...)

# S3 method for class 'hurdle_cpb'
model.matrix(object, model = "count", ...)

# S3 method for class 'hurdle_gec'
model.matrix(object, model = "count", ...)

# S3 method for class 'hurdle_count'
model.matrix(object, model = "count", ...)

# S3 method for class 'zi_cpb'
model.matrix(object, model = "count", ...)

# S3 method for class 'zi_gec'
model.matrix(object, model = "count", ...)

# S3 method for class 'zi_count'
model.matrix(object, model = "count", ...)
```

## Arguments

- x, formula, object:

  A fitted `underdisp` model.

- ...:

  Unused.

- model:

  The equation: `"count"` (the default), or `"participation"` (hurdles)
  or `"zero"` (zero-inflated mixtures).

## Value

A formula, a `terms` object, a data frame, or a matrix.

## Details

A two-part fit has two equations, chosen by `model`: `"count"` is the
count equation, `"participation"` the hurdles' binary equation, and
`"zero"` the zero-inflation equation of the mixtures. The second
equation's formula is one-sided.

The fits do not store their model frame.
[`model.frame()`](https://rdrr.io/r/stats/model.frame.html) evaluates
the fit's `data` argument again, in the environment of its formula, and
returns the rows the fit used; it stops if the data cannot be found or
no longer match the fitted response. The frame holds the equation's
variables, not the offset, the weights, or a fixed-effects or clustering
variable given by name.

[`model.matrix()`](https://rdrr.io/r/stats/model.matrix.html) returns
the design matrix the fit used. With unit fixed effects given through
`fe`, `part_fe` or `zero_fe`, the unit effects are estimated apart from
the matrix where the fit concentrates them out, so they are not among
its columns there. For a hurdle's count equation the matrix covers every
row, zeros included, although the count equation is fitted to the
positive counts.

[`stats::update()`](https://rdrr.io/r/stats/update.html) refits from the
stored call; its formula argument changes the count equation, and the
second equation changes through the `participation` or `zero` argument.

## Examples

``` r
set.seed(1); x <- rnorm(200)
d <- data.frame(y = rcpb(200, exp(1 + 0.4 * x), 0.5, truncated = FALSE), x = x)
fit <- cpb(y ~ x, d, truncated = FALSE, se = "none")
formula(fit)
#> y ~ x
#> <environment: 0x557fcf3f2a38>
head(model.matrix(fit))
#>   (Intercept)          x
#> 1           1 -0.6264538
#> 2           1  0.1836433
#> 3           1 -0.8356286
#> 4           1  1.5952808
#> 5           1  0.3295078
#> 6           1 -0.8204684
head(model.frame(fit))
#>   y          x
#> 1 1 -0.6264538
#> 2 3  0.1836433
#> 3 4 -0.8356286
#> 4 8  1.5952808
#> 5 1  0.3295078
#> 6 3 -0.8204684
update(fit, . ~ 1)
#> Warning: alpha-hat (1) is at the CPB's equidispersed limit: the fit is the Poisson, and the data show no underdispersion (gec() lets the dispersion go either way).
#> Continuous Parameter Binomial regression (untruncated) 
#> Call:  cpb(formula = y ~ 1, data = d, truncated = FALSE, se = "none")
#> 
#> Coefficients:
#> (Intercept) 
#>       1.149 
#> 
#> alpha (Var/Mean at an integer ceiling): 1   median largest feasible count: 1.747707e+12 
```
