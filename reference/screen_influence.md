# Influence of single cases or clusters on the screen's at-risk statistic

The at-risk verdict of
[`ud_screen()`](https://bagozzib.github.io/underdisp/reference/ud_screen.md)
compares one number with a threshold: the Pearson statistic of the
positive counts against the fitted zero-truncated Poisson.
`screen_influence()` recomputes that statistic without each case, or
without each cluster of `by` (a country, a legislator), refitting the
zero-truncated Poisson each time, and reports how far the statistic
moves and whether any single omission changes the verdict.

## Usage

``` r
screen_influence(
  x,
  data,
  by = NULL,
  rethreshold = FALSE,
  B = 199L,
  max_refits = 500L,
  cores = 1L
)
```

## Arguments

- x:

  A `"ud_screen"` object with an at-risk verdict.

- data:

  The data the screen was run on.

- by:

  Optional name of a column of `data`: leave out whole clusters instead
  of single cases.

- rethreshold:

  Draw a new bootstrap threshold for every refit (only for a screen with
  `ztp_threshold = "bootstrap"`); default `FALSE`.

- B:

  Bootstrap replicates per refit when `rethreshold = TRUE`.

- max_refits:

  The largest number of refits (default 500).

- cores:

  Worker processes: for the refits, or with `rethreshold = TRUE` for
  each refit's bootstrap; see
  [`cpb()`](https://bagozzib.github.io/underdisp/reference/cpb.md).

## Value

An object of class `"screen_influence"`: `full` (the screen's statistic,
thresholds, verdict and number of positive counts); `contributions`, one
row per case or cluster with its positive counts `n_pos`, its `share` of
the statistic's sum and its `share_counts`; and `drops`, one row per
refit with the `statistic`, its change `d_statistic`, the `threshold` it
is judged by, the `verdict` (`"under"`, `"equi"`, `"over"`) and whether
that verdict differs from the screen's (`changed`).

## Details

`contributions` needs no refit: it splits the full fit's statistic into
the shares of the cases or clusters, next to the share their number of
positive counts would give under equal contributions. A cluster whose
share is far below its share of the counts pulls the statistic down.

The threshold each refit is judged by follows the screen. Under the
calibrated rule it is that rule at the refit's number of positive
counts. Under a bootstrap threshold it is the screen's own threshold,
drawn on the full data, unless `rethreshold = TRUE`, which draws a new
parametric bootstrap of `B` replicates for every refit and multiplies
the run time by about `B`.

With more cases or clusters than `max_refits`, the refits are made for
the `max_refits` whose omission moves the statistic most by the shares
alone (no refit), and the result says so.

A leave-out statistic is not computed (`NA`) when the refit fails or its
mean model nearly saturates the remaining positive counts, the condition
under which
[`ud_screen()`](https://bagozzib.github.io/underdisp/reference/ud_screen.md)
itself gives no at-risk verdict.

## See also

[`ud_screen()`](https://bagozzib.github.io/underdisp/reference/ud_screen.md),
[`screen_sensitivity()`](https://bagozzib.github.io/underdisp/reference/screen_sensitivity.md),
[`ceiling_influence()`](https://bagozzib.github.io/underdisp/reference/ceiling_influence.md)

## Examples

``` r
set.seed(1); n <- 400; g <- sample(letters[1:10], n, replace = TRUE); x <- rnorm(n)
N <- pmax(round(exp(1.4 + 0.4 * x) / 0.6), 1)
d <- data.frame(y = rbinom(n, N, 0.6), x = x, g = g)
s <- ud_screen(y ~ x, d, run_cpb = FALSE, run_gp = FALSE, run_comp = FALSE)
screen_influence(s, d, by = "g")
#> Influence on the at-risk screen: each cluster of 'g' left out in turn
#>   full data: statistic 0.499 against a threshold of 0.886 (calibrated), underdispersed; 396 positive counts
#>   refits: 10 of 10
#>   statistic across the refits: 0.491 (without g) to 0.513 (without h)
#>   no single omission changes the verdict
```
