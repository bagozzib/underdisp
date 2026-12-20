# Predicted probabilities of an event of the count

The probability each predicted distribution gives to an event of the
count, and whether the event occurred: a count of zero, a count of k or
more, or a count above k. These are the forecasts that
[`reliability()`](https://bagozzib.github.io/underdisp/reference/reliability.md)
assesses and that the Brier score of
[`score()`](https://bagozzib.github.io/underdisp/reference/score.md)
scores.

## Usage

``` r
event_prob(x, event, newdata = NULL, weights = NULL, offset = NULL)
```

## Arguments

- x:

  A fitted model of the package, a forecast table
  (`score(..., detail = TRUE)`), or a
  [`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md)
  result (its held-out rows). The held-out tools are for fits on King's
  support.

- event:

  `"zero"`, `">= k"` or `"> k"` for a whole number k, as in `">= 3"`.

- newdata, weights, offset:

  For a fitted model: held-out rows and their frequency weights and
  offset, as in
  [`score()`](https://bagozzib.github.io/underdisp/reference/score.md).
  The rows must not be among those the model was fit to. Without
  `newdata` the transform is in sample, where a model looks better
  calibrated than it is.

## Value

A data frame of class `"ud_event_prob"` with one row per scored count:
the event's predicted probability `p`, whether it occurred `outcome` (0
or 1), and the row's frequency weight `weight`.

## See also

[`reliability()`](https://bagozzib.github.io/underdisp/reference/reliability.md),
[`score()`](https://bagozzib.github.io/underdisp/reference/score.md)

## Examples

``` r
set.seed(1); n <- 400; x <- rnorm(n)
d <- data.frame(y = rpois(n, exp(0.2 + 0.5 * x)), x = x)
fit <- count_reg(y ~ x, d[1:300, ], "poisson", se = "none")
head(event_prob(fit, "zero", newdata = d[301:400, ]))
#>            p outcome weight
#> 1 0.16241770       0      1
#> 2 0.44866412       1      1
#> 3 0.05705596       0      1
#> 4 0.34630691       1      1
#> 5 0.08167035       0      1
#> 6 0.09446965       0      1
```
