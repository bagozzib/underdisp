# Influence of single cases on the CPB's ceiling

The support of the continuous parameter binomial ends at the implied
ceiling \\\lambda_i / (1 - \alpha)\\, and the likelihood admits no count
above it. The cases whose counts equal the largest count their ceiling
admits therefore bound \\\alpha\\ from below: they bind the ceiling, and
one of them can move the dispersion estimate, the ceiling and the fit.
`ceiling_influence()` lists the binding cases and refits the model
without each of them, or without each cluster of `by` that holds one,
and reports how the dispersion parameter, the coefficients and the
largest implied ceiling move.

## Usage

``` r
ceiling_influence(
  object,
  data,
  by = NULL,
  drop = c("binding", "all"),
  slack = 0,
  cores = 1L
)
```

## Arguments

- object:

  A `"cpb"` or `"cpb_fe"` fit on King's support (the default).

- data:

  The data the model was fit to: the rows the fit used, in their order
  (rows with missing values removed).

- by:

  Optional name of a column of `data`: leave out whole clusters (for a
  `"cpb_fe"` fit, usually its unit) instead of single cases.

- drop:

  `"binding"` (the default) leaves out the binding cases, or the
  clusters that hold one; `"all"` every case or cluster.

- slack:

  Cases whose count is within `slack` of the largest count their ceiling
  admits are treated as binding; the default `0` takes those at it.

- cores:

  Worker processes for the refits; see
  [`cpb()`](https://bagozzib.github.io/underdisp/reference/cpb.md).

## Value

An object of class `"ceiling_influence"`: `binding`, a data frame of the
binding cases (`row`, the count `y`, the fitted `rate`, the `ceiling`,
the largest admissible count `max_count`, and `by`'s value); `full`, the
fit's dispersion parameter, coefficients and largest ceiling; and
`drops`, one row for each case or cluster left out, with the refit's
`alpha`, its change `d_alpha`, the coefficients, the largest ceiling
among the remaining rows (`max_ceiling`), and `converged`.

## Details

Each refit is the fit's own call on the remaining rows, with standard
errors off and the model's full search, since leaving out a binding case
opens a part of the support that the case had closed. The run therefore
takes about one fit for each case or cluster left out (see `cores`).
`drop = "all"` leaves out every case or cluster in turn.

A fit whose results change little when its binding cases are left out
does not rest on them. Where one case moves \\\alpha\\ substantially, or
moves it to one (the Poisson limit, no underdispersion), the ceiling and
the dispersion verdict rest on that case, and it should be examined.

## See also

[`implied_ceiling()`](https://bagozzib.github.io/underdisp/reference/implied_ceiling.md),
[`ceiling_exceedance()`](https://bagozzib.github.io/underdisp/reference/ceiling_exceedance.md)

## Examples

``` r
# \donttest{
set.seed(1); x <- rnorm(150)
d <- data.frame(y = rcpb(150, exp(1 + 0.4 * x), 0.5, truncated = FALSE), x = x)
fit <- cpb(y ~ x, d, truncated = FALSE, se = "none")
ceiling_influence(fit, d)
#> Influence on the CPB ceiling: 1 of 150 cases bind it (count at the largest their ceiling admits)
#>   full fit: alpha 0.521, largest ceiling 12.0
#>   binding cases:
#>  row y rate ceiling max_count
#>   24 3 1.39    2.91         3
#>   left out in turn: 1 case(s)
#>   alpha across the refits: 0.517 to 0.517; largest change -0.004 (without 24)
# }
```
