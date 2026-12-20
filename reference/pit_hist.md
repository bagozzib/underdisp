# Non-randomized PIT histogram for a fitted count model

Draws the non-randomized probability integral transform histogram of
Czado, Gneiting, and Held (2009). A well-calibrated model yields a flat
histogram at height one (the reference line). A hump means the data are
less dispersed than the fitted model predicts (underdispersed relative
to it, as a Poisson fit to underdispersed counts shows), and a U shape
means they are more dispersed.

## Usage

``` r
pit_hist(
  fit,
  bins = 10,
  main = "PIT histogram",
  xlab = "PIT",
  ylab = "Relative frequency",
  ...,
  newdata = NULL,
  weights = NULL,
  offset = NULL
)
```

## Arguments

- fit:

  A fitted `underdisp` count model (any class
  [`score()`](https://bagozzib.github.io/underdisp/reference/score.md)
  takes); a fit with frequency weights counts each row as many times as
  its weight. Also a forecast table (`score(..., detail = TRUE)`) or a
  [`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md)
  result, for the histogram of its held-out counts.

- bins:

  Number of histogram bins.

- main, xlab, ylab:

  Plot labels.

- ...:

  Passed to
  [`graphics::barplot()`](https://rdrr.io/r/graphics/barplot.html).

- newdata, weights, offset:

  Optional held-out rows for a fitted model, with their frequency
  weights and offset, as in
  [`score()`](https://bagozzib.github.io/underdisp/reference/score.md);
  for fits on King's support.

## Value

Invisibly, the vector of bin heights (normalized so that a calibrated
model gives heights near one).

## Details

In sample a model looks better calibrated than it is, since its
parameters were tuned to the counts shown. Give `newdata`, or a
[`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md)
result, for the histogram of held-out counts. A held-out count to which
the model gives no probability falls in the last bin if it is above the
model's support (above a CPB's ceiling) and in the first if it is below
it.

## Examples

``` r
set.seed(1)
y <- rcpb(400, lambda = 3, alpha = 0.5)
fit <- cpb(y ~ 1, data = data.frame(y = y), truncated = FALSE, se = "none")
pit_hist(fit)
```
