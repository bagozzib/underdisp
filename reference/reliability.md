# Reliability diagram of event forecasts

Assesses the predicted probabilities of an event of the count against
what happened, by the CORP approach of Dimitriadis, Gneiting and Jordan
(2021): the recalibrated probabilities are the isotonic regression of
the outcomes on the predicted probabilities, which needs no choice of
bins. For calibrated forecasts the recalibrated probabilities are close
to the predicted ones, the diagonal of the diagram.

## Usage

``` r
reliability(
  x,
  event = NULL,
  newdata = NULL,
  weights = NULL,
  offset = NULL,
  bands = TRUE,
  B = 400L,
  level = 0.9,
  seed = 1L
)
```

## Arguments

- x:

  Event forecasts from
  [`event_prob()`](https://bagozzib.github.io/underdisp/reference/event_prob.md),
  or anything it takes (a fitted model with `newdata`, a forecast table,
  a
  [`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md)
  result) together with `event`.

- event:

  The event, when `x` is not already an
  [`event_prob()`](https://bagozzib.github.io/underdisp/reference/event_prob.md)
  result.

- newdata, weights, offset:

  As in
  [`event_prob()`](https://bagozzib.github.io/underdisp/reference/event_prob.md).

- bands:

  Whether to compute the consistency band (default `TRUE`).

- B:

  Redraws for the band (default 400); at least `2 / (1 - level)`.

- level:

  Coverage of the band at each predicted probability (default 0.9).

- seed:

  Seed of the redraws; the random-number state is restored afterwards.

## Value

An object of class `"ud_reliability"`: `curve`, a data frame of the
distinct predicted probabilities `p`, their recalibrated probabilities
`recalibrated`, the weight at each `weight`, and the band `lower`,
`upper`; `brier`, the mean Brier score; `decomposition`, the named
vector `c(MCB, DSC, UNC)`; the event's observed share `base_rate`; and
the number of counts `n`. Its
[`plot()`](https://rdrr.io/r/graphics/plot.default.html) method draws
the diagram.

## Details

The mean Brier score splits exactly into three parts, \$\$S = MCB -
DSC + UNC:\$\$ the miscalibration `MCB`, by how much the score would
fall if the forecasts were recalibrated; the discrimination `DSC`, by
how much the recalibrated forecasts beat the constant forecast at the
event's observed share; and the uncertainty `UNC`, the score of that
constant forecast.

The consistency band shows where the recalibration curve of calibrated
forecasts would fall. The predicted probabilities are kept as they are,
the outcomes are redrawn from them `B` times and the curve refitted, and
the band holds the central `level` of the redrawn curves at each
predicted probability, one probability at a time (the band of the
paper's software also redraws the forecasts). The redraws are
independent across rows, so the band does not allow for the dependence
of a panel's rows. In simulations with calibrated forecasts of
independent counts, 8 to 10 percent of the forecasts fall outside a 90
percent band, as they should; with counts correlated within clusters of
ten, 12 to 15 percent do, so on a panel the band is too narrow.
Frequency weights that are whole numbers are redrawn as that many
counts; with other weights each row is redrawn once.

Fix the event before looking at the forecasts. In sample the diagram
flatters a model; it is meant for held-out counts. With very many
distinct probabilities the band takes time; `bands = FALSE` leaves it
out.

## References

Dimitriadis, T., Gneiting, T. and Jordan, A. I. (2021). Stable
reliability diagrams for probabilistic classifiers. *Proceedings of the
National Academy of Sciences* 118(8), e2016191118.

## See also

[`event_prob()`](https://bagozzib.github.io/underdisp/reference/event_prob.md),
[`score()`](https://bagozzib.github.io/underdisp/reference/score.md),
[`pit()`](https://bagozzib.github.io/underdisp/reference/pit.md)

## Examples

``` r
set.seed(1); n <- 800; x <- rnorm(n)
d <- data.frame(y = rpois(n, exp(0.2 + 0.5 * x)), x = x)
fit <- count_reg(y ~ x, d[1:400, ], "poisson", se = "none")
r <- reliability(fit, "zero", newdata = d[401:800, ])
r
#> Reliability of the forecasts of the event y = 0 (400 held-out counts; the event occurred in 0.3625)
#>   mean Brier score 0.2090 = miscalibration 0.0118 - discrimination 0.0339 + uncertainty 0.2311
#>   share of the forecasts whose recalibrated probability lies outside the 90% consistency band: 0.3200
#>   (the band takes the rows as independent, and holds at each probability taken alone)
plot(r)
```
