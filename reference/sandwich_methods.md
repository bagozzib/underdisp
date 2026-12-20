# Score contributions and bread for the sandwich package

`estfun()` and `bread()` methods for
[`count_reg()`](https://bagozzib.github.io/underdisp/reference/count_reg.md)
and
[`zi_count()`](https://bagozzib.github.io/underdisp/reference/zi_count.md)
fits, so that the covariance functions of the sandwich package that work
from these two methods (`sandwich()`, `vcovCL()`, `vcovOPG()`,
`vcovPL()`) can be applied to a fit after it is made. `vcovHC()` and
`vcovBS()` are not among them: `vcovHC()` builds its corrections from a
generalized linear model's working residuals and leverages, which a
family with a dispersion parameter does not have (`sandwich()` gives its
HC0 covariance, and `se = "robust"` at the fit the same), and `vcovBS()`
refits through a `subset` argument the fitting functions do not take.

## Usage

``` r
# S3 method for class 'count_reg'
estfun(x, ...)

# S3 method for class 'zi_count'
estfun(x, ...)

# S3 method for class 'count_reg'
bread(x, ...)

# S3 method for class 'zi_count'
bread(x, ...)
```

## Arguments

- x:

  A `"count_reg"` or `"zi_count"` fit.

- ...:

  Unused.

## Value

`estfun()` an observations-by-parameters matrix; `bread()` a square
matrix over the parameters.

## Details

The parameters are the fit's full vector: the coefficients (of both
equations for a zero-inflated fit) and the dispersion parameter on its
link scale, as the dimnames show. `estfun()` gives one row per
observation, the derivative of its log-likelihood, multiplied by its
weight; `bread()` is the number of observations times the inverse of the
observed information. With frequency weights sandwich squares the
weights in the meat, where the fit's own robust covariance
(`se = "robust"`) counts a row of weight `w` as `w` rows, so the two
differ for a weighted fit.

The methods need a likelihood that is smooth in its parameters. They are
not given for the CPB and the generalized event count, whose inference
is a bootstrap, and they stop for the exponentially weighted Poisson
families. A hurdle fit is two separate fits: apply the functions to its
parts.

## Examples

``` r
set.seed(1); x <- rnorm(300)
d <- data.frame(y = rnbinom(300, mu = exp(1 + 0.4 * x), size = 2), x = x,
                g = sample(30, 300, replace = TRUE))
fit <- count_reg(y ~ x, d, family = "negbin")
sqrt(diag(sandwich::sandwich(fit)))
#> (Intercept)           x  log(theta) 
#>  0.05615791  0.05100937  0.17110691 
sqrt(diag(sandwich::vcovCL(fit, cluster = d$g)))
#> (Intercept)           x  log(theta) 
#>  0.04918092  0.04474136  0.15978106 
```
