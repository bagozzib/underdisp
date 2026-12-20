# Proper scoring rules for a fitted count model

Computes the mean logarithmic score and the ranked probability score
(RPS) of a fitted model's predicted distribution against observed
counts. Lower is better for both, and both are proper, so they are the
natural way to compare the calibration of competing count models.

## Usage

``` r
score(
  fit,
  newdata = NULL,
  kmax = NULL,
  weights = NULL,
  offset = NULL,
  scores = NULL,
  event = NULL,
  level = 0.9,
  detail = FALSE
)
```

## Arguments

- fit:

  A fitted `underdisp` count model (`cpb`, `cpb_fe`, `hurdle_cpb`,
  `zi_cpb`, `count_reg`, `hurdle_count`, `zi_count`, `gec`, `gec_fe`,
  `hurdle_gec`, or `zi_gec`).

- newdata:

  Optional data frame of held-out observations (including the response).
  When supplied, the fitted model's predicted distribution is evaluated
  on these rows. A row with a missing value in a variable of the model
  (either equation's, a fixed-effects column, the offset or the weights)
  is not scored, and a message gives their number. A fixed-effects unit
  the fit has not seen, or a level of any factor its training rows lack
  (a held-out block's own units or years), enters at the reference unit:
  the effect, or the dummies' average, of the units the data identify,
  the reference that
  [`first_difference()`](https://bagozzib.github.io/underdisp/reference/first_difference.md)
  uses (on the floor support, the participation and zero equations of
  [`hurdle_cpb()`](https://bagozzib.github.io/underdisp/reference/hurdle_cpb.md)
  and
  [`zi_cpb()`](https://bagozzib.github.io/underdisp/reference/zi_cpb.md)
  enter such a unit at the mean of all their unit dummies). A unit the
  hurdles or mixtures hold at a limit is scored at that limit: a
  positive count of a unit with no positive count in the fitted data,
  and a hurdle's zero of a unit whose every count was positive, are
  impossible (see
  [`compare_models()`](https://bagozzib.github.io/underdisp/reference/compare_models.md),
  Degrees of freedom). A fit made with an offset reads the rows' offset
  from its own offset column in `newdata`, or from `offset`.

- kmax:

  Highest count in the RPS's sum. The default, `NULL`, sums over the
  whole support: the sum runs until no predicted distribution has more
  than 1e-9 of its probability left, and to the ceiling of a CPB. A
  number stops the sum there (raised to the largest scored count if that
  is higher). A warning reports a sum that had to stop early because the
  distributions' tails were too long to tabulate. Predicted
  probabilities are floored at 1e-12 in the log score, so an observation
  outside a hard-ceiling model's support contributes 27.6 to it.

- weights:

  Frequency weights for the rows of `newdata`: a column name of
  `newdata` or a numeric vector with one value per row. The held-out
  scores are then weighted means, as the in-sample scores of a weighted
  fit are.

- offset:

  Optional offset (log scale) for the rows of `newdata`: a column name
  of `newdata` or a numeric vector with one value per row. A fit whose
  offset was given as a vector needs it here; one given as a column name
  reads that column of `newdata` by default.

- scores:

  Further scores to report after the log score and the RPS, any of
  `"ign"`, `"crps"`, `"dss"`, `"brier"` and `"interval"`, or `"all"`;
  see Further scores. The default, `NULL`, reports none.

- event:

  An event of the count for the Brier score: `"zero"` (a count of zero),
  `">= k"` or `"> k"` for a whole number k, as in `">= 3"`. Choose it
  before looking at the scores.

- level:

  Coverage of the central prediction interval for the interval score
  (default 0.9).

- detail:

  `TRUE` returns the forecast table instead of the mean scores: an
  object of class `"ud_forecast"` with one row per scored count (`rows`:
  the count, its scores, the mean and variance of its predicted
  distribution, the distribution function below and at the count, and
  the probability of the count), the predicted probabilities of the
  counts 0 to `K` (`P`), the mean scores (`means`, with the mean
  predictive standard deviation `sd` as a measure of sharpness), and the
  number of counts outside the model's support (`n_outside`).

## Value

A named numeric vector `c(logscore, rps)`, followed by the scores asked
for in `scores`; with `detail = TRUE`, the forecast table.

## Details

The RPS of an observation is the sum over the counts k = 0, 1, ... of
(F(k) - 1(y \<= k))^2, with F the predicted distribution function.
Summed over the whole support, as it is by default, it is the continuous
ranked probability score of a count forecast (Gneiting and Raftery
2007). Versions before 0.3.0 stopped the sum at the largest observed
count, which left out the forecast's probability beyond it and so
favoured a model with a heavy upper tail by a small amount; `kmax` set
to the largest count gives that sum. The log score does not depend on
`kmax`.

By default the scores are computed **in sample** (against the data the
model was fit to, as means weighted by its frequency weights). Supply
`newdata` to score a fitted model on **held-out** observations, or use
[`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md)
for a cross-validated score; an in-sample log score equals `-logLik/n`
and does not penalize model complexity, so models of different size are
better compared on the held-out or cross-validated score.

## Further scores

For a count y with predicted distribution function F, mean m and
variance v:

- `ign`:

  The ignorance score, the log score in bits (divided by log 2).

- `crps`:

  The continuous ranked probability score, which for a count is the RPS
  over the whole support; the same number as `rps`.

- `dss`:

  The Dawid-Sebastiani score, (y - m)^2 / v + log v, which uses the
  forecast's mean and variance only. A predicted distribution with all
  its probability on one count has no finite score; such rows are left
  out of the mean and counted in the attribute `n_degenerate`, and those
  among them whose count was another one in `n_degenerate_missed`. The
  score does not penalize such a miss, which the log score does, so
  compare two models' means of this score only when neither has one.

- `brier`:

  The Brier score of `event`, the squared difference between the event's
  predicted probability and whether it occurred.

- `interval`:

  The interval score of the central `level` interval \[l, u\], with l
  and u the lower and upper `(1 - level) / 2` quantiles (the smallest
  counts whose distribution function reaches them): (u - l), plus
  `2 / (1 - level)` times the distance by which the count falls outside
  the interval. It is followed by `coverage`, the share of counts inside
  their intervals, and `coverage_claimed`, the mean probability the
  forecasts give their own intervals. A central interval of a count
  covers at least `level` by construction, so the achieved coverage is
  to be set against the claimed one, not against `level`.

All are negatively oriented (lower is better) and proper. The further
scores are for fits on King's support, and are computed from the
predicted distributions over the whole support, so they are not given
with `kmax`.

## References

Gneiting, T. and Raftery, A. E. (2007). Strictly proper scoring rules,
prediction, and estimation. *Journal of the American Statistical
Association* 102(477), 359-378.

Dawid, A. P. and Sebastiani, P. (1999). Coherent dispersion criteria for
optimal experimental design. *The Annals of Statistics* 27(1), 65-81.

Czado, C., Gneiting, T. and Held, L. (2009). Predictive model assessment
for count data. *Biometrics* 65(4), 1254-1261.

## See also

[`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md)

## Examples

``` r
set.seed(1)
y <- rcpb(400, lambda = 3, alpha = 0.5)
fit <- cpb(y ~ 1, data = data.frame(y = y), truncated = FALSE, se = "none")
score(fit)
#>  logscore       rps 
#> 1.6090142 0.6676622 
```
