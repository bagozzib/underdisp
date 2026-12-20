# Sensitivity of the at-risk screen to a misspecified mean

The at-risk statistic of
[`ud_screen()`](https://bagozzib.github.io/underdisp/reference/ud_screen.md)
compares the positive counts with a zero-truncated Poisson at the fitted
means, so a value below one can come from underdispersion or, when the
true rates are widely spread, from a misspecified mean under an
equidispersed truth. `screen_sensitivity()` asks how far below one a
misspecified mean alone could put the statistic in the data at hand.

## Usage

``` r
screen_sensitivity(
  x,
  starts = 30L,
  validate = TRUE,
  n_val = 200000L,
  w_min = 0.02,
  ones_tol = 0.02,
  seed = 1L
)
```

## Arguments

- x:

  A `"ud_screen"` object whose at-risk arm ran.

- starts:

  Random starts of each search.

- validate:

  Logical; simulate the statistic on each reported design.

- n_val:

  Simulated positive counts per validation sample (three samples are
  averaged).

- w_min:

  The smallest weight of a design point.

- ones_tol:

  The tolerance on the share of ones in the second search.

- seed:

  A seed for the searches and the validation, so that a result can be
  reproduced; the random-number stream is restored afterwards. `NULL`
  uses the current stream.

## Value

An object of class `"ud_screen_sensitivity"`: the observed statistic,
its threshold, the rate range and share of ones, and for each search
(`rates_only`, `rates_ones`) the deepest limit (`plim`), its simulated
value (`sim`), the implied share of ones and the design; `gap`, the
deepest matched limit minus the observed statistic in null standard
deviations (the null's standard deviation taken from the threshold as a
5th percentile); `accounted`, `TRUE` when the observed statistic is not
below that limit; and `matched`, `FALSE` when no design has the observed
share of ones. The share of ones of a zero-truncated Poisson falls as
its rate rises, so truths with rates in the searched range have a share
within `ones_attainable`; an observed share outside it cannot be
matched, the second search is not made, and `accounted` is `FALSE`. The
range searched (`rates`) is the fitted 1st to 99th percentile, with the
lower end at least 0.001 and the upper at least 1.5 times the lower.

## Details

Under a zero-truncated Poisson truth with rates the fitted model
misspecifies, the statistic converges to \\E\[v_F / v^\*\] + E\[(m_F -
m^\*)^2 / v^\*\]\\, with \\m_F, v_F\\ the true mean and variance and
\\m^\*, v^\*\\ those of the pseudo-true fit. The function searches
covariate designs of three and four points, the fitted mean log-linear
in the design variable, for the lowest such limit when every true rate
lies between the 1st and 99th percentiles of the screen's fitted at-risk
rates. It searches a second time with the design's implied share of ones
among the positive counts held within `ones_tol` of the observed share,
which restricts the search to truths that agree with the data on that
margin. Every design point carries at least `w_min` of the weight, since
a limit driven by a point too light to appear in a sample says nothing
about one, and with `validate = TRUE` each reported design is checked by
computing the statistic on `n_val` simulated counts.

Read the result against the observed statistic. If the observed
statistic lies below the deepest limit found with the share of ones
matched, a misspecified mean of this kind does not account for it, and
`gap` gives the distance in standard deviations of the screen's null. If
it lies above, the screen's verdict rests on the mean model being right.
The searches are not exhaustive: they report the deepest limit found
among three- and four-point designs, from `starts` random starts each.
In the companion paper's applications the limit with the share of ones
matched was the same from every seed tried, while the limit with the
rates alone moved with the seed (0.52 to 0.61 in one screen), so read
the latter as an upper bound on the deepest limit and raise `starts` to
tighten it.

The run takes about a minute at the defaults.

## References

Bagozzi, B. E. (2026). Revisiting Underdispersion in Political Science:
Diagnostics and a Typology for Count Data. Companion manuscript,
Appendix A.

## See also

[`ud_screen()`](https://bagozzib.github.io/underdisp/reference/ud_screen.md)

## Examples

``` r
# \donttest{
data("peacekeeping", package = "underdisp")
s <- ud_screen(contributions ~ factor(iso3), data = peacekeeping, run_cpb = FALSE,
               run_gp = FALSE, run_comp = FALSE)
screen_sensitivity(s, starts = 5, n_val = 20000)
#> Sensitivity of the at-risk statistic to a misspecified mean
#>   observed statistic 0.942 on 2602 positive counts (calibrated threshold 0.955)
#>   fitted at-risk rates, 1st to 99th percentile: 0.00 to 11.25; share of ones 0.175
#>   deepest limit of the statistic found under an equidispersed truth:
#>     rates in the fitted range          0.639, simulated 0.635  (implied share of ones 0.602)
#>     and the share of ones matched      0.819, simulated 0.824  (implied share of ones 0.195)
#>   The observed statistic is not below the deepest limit with the share of ones matched: a misspecified
#>   mean with equidispersed counts could produce it, so the verdict rests on the mean model.
#>   (three- and four-point designs, 5 starts each; the search is not exhaustive)
# }
```
