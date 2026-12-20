# Joint Wald test that a set of coefficients is zero

Tests whether a block of covariates belongs in a model: the hypothesis
that the coefficients of the given terms are all zero, by the Wald
statistic \\\hat\theta_S' V\_{SS}^{-1} \hat\theta_S\\ against a
chi-squared distribution with as many degrees of freedom as coefficients
tested.

## Usage

``` r
wald_test(object, terms = NULL, coefs = NULL)
```

## Arguments

- object:

  A fitted model of any class of the package.

- terms:

  Term labels of the count equation.

- coefs:

  Parameter names, instead of `terms`.

## Value

An object of class `"ud_wald"`: the `statistic`, its degrees of freedom
`df`, the `p.value`, and the tested `coefficients`.

## Details

The covariance is the fit's own: analytic, robust or clustered for the
count families as chosen at the fit, and the covariance of the stored
bootstrap draws for a fit whose inference is a bootstrap
([`cpb()`](https://bagozzib.github.io/underdisp/reference/cpb.md),
[`gec()`](https://bagozzib.github.io/underdisp/reference/gec.md) and
their two-part models, which then need `se = "bootstrap"`). A test from
a clustered covariance is valid with many clusters; with as many
coefficients tested as clusters, or more, the covariance of the block is
singular and the test stops.

`terms` names terms of the count equation (a factor's term tests all of
its dummies together). `coefs` names parameters directly, as
[`names()`](https://rdrr.io/r/base/names.html) of the result's
`coefficients` show them, and reaches the second equation of a two-part
fit (`"zero:z"`, `"participation:z"`).

## See also

[`anova.count_reg()`](https://bagozzib.github.io/underdisp/reference/anova.count_reg.md)
for likelihood-ratio tests between nested fits;
[`dispersion_test()`](https://bagozzib.github.io/underdisp/reference/dispersion_test.md)
and
[`zi_test()`](https://bagozzib.github.io/underdisp/reference/zi_test.md)
for the dispersion parameter and zero inflation.

## Examples

``` r
set.seed(1); n <- 300; x <- rnorm(n); z <- rnorm(n)
g <- factor(sample(c("a", "b", "c"), n, replace = TRUE))
d <- data.frame(y = rnbinom(n, mu = exp(1 + 0.4 * x), size = 2), x = x, z = z, g = g)
fit <- count_reg(y ~ x + z + g, d, family = "negbin")
wald_test(fit, terms = c("z", "g"))
#> Joint Wald test that 3 coefficients are zero
#>   z, gb, gc
#>   chi-squared = 2.269 on 3 df, p = 0.5184
```
