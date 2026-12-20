# Likelihood-ratio tests between nested fits

Compares two or more nested fits of one count family, or of the CPB, by
the likelihood ratio: twice the gain in log-likelihood of each fit over
the one nested in it, against a chi-squared distribution with the
difference in parameters as degrees of freedom.

## Usage

``` r
# S3 method for class 'count_reg'
anova(object, ...)

# S3 method for class 'zi_count'
anova(object, ...)

# S3 method for class 'hurdle_count'
anova(object, ...)

# S3 method for class 'cpb'
anova(object, ...)
```

## Arguments

- object:

  A `"count_reg"`, `"zi_count"`, `"hurdle_count"` or `"cpb"` fit.

- ...:

  Further fits of the same model, nested with `object`.

## Value

An `"anova"` data frame with one row per fit: its parameters `Df`,
`logLik`, and against the fit before it the difference in parameters,
the statistic `Chisq` and its p-value.

## Details

The fits must be of the same class, family, truncation and link, made to
the same counts, and nested: each contains the columns of the one before
it in every equation. They are ordered by their number of parameters.
The dispersion parameter is free in every fit, so it is not on a
boundary under the hypothesis;
[`dispersion_test()`](https://bagozzib.github.io/underdisp/reference/dispersion_test.md)
tests the dispersion parameter itself and
[`zi_test()`](https://bagozzib.github.io/underdisp/reference/zi_test.md)
zero inflation.

The likelihood of the count families is smooth in the coefficients, and
the chi-squared reference is the standard one. For
[`cpb()`](https://bagozzib.github.io/underdisp/reference/cpb.md) a
restriction on the coefficients moves each case's ceiling, and with it
the support, so the standard theory does not give the reference
distribution. The method for `"cpb"` fits rests on a simulation study of
the test's size instead: 18 designs (200, 500 and 2,000 cases;
\\\alpha\\ of 0.3, 0.5 and 0.8; zero-truncated and not), 1,000
replications each, testing one and two coefficients that are zero. At
the 5 percent level the test rejected in 5.1 percent of the replications
with one coefficient and 4.9 percent with two, and between 4.0 and 6.2
percent in every design. The study covers independent cases without
weights. No method is given for
[`cpb_fe()`](https://bagozzib.github.io/underdisp/reference/cpb_fe.md),
the two-part CPB models or the GEC, which the study did not cover;
[`wald_test()`](https://bagozzib.github.io/underdisp/reference/wald_test.md)
with a bootstrap covariance is available there. Fits on the floor
support are refused.

## See also

[`wald_test()`](https://bagozzib.github.io/underdisp/reference/wald_test.md),
[`compare_models()`](https://bagozzib.github.io/underdisp/reference/compare_models.md)

## Examples

``` r
set.seed(1); n <- 300; x <- rnorm(n); z <- rnorm(n)
d <- data.frame(y = rnbinom(n, mu = exp(1 + 0.4 * x), size = 2), x = x, z = z)
f0 <- count_reg(y ~ x, d, family = "negbin", se = "none")
f1 <- count_reg(y ~ x + z, d, family = "negbin", se = "none")
anova(f0, f1)
#> Likelihood-ratio tests of nested fits
#> 
#> Model 1: y ~ x
#> Model 2: y ~ x + z
#> 
#>         Df  logLik Chi Df  Chisq Pr(>Chisq)  
#> Model 1  3 -637.44                           
#> Model 2  4 -634.76      1 5.3716    0.02047 *
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
```
