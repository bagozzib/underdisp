# Cross-validated proper scores for a count model

K-fold cross-validated log score and RPS: the data are split into `k`
folds, the model is refit on each training set via `fitfun`, and its
predicted distribution is scored on the held-out fold. Because the score
is out of sample it penalizes over-parameterization, so it is the
appropriate criterion for comparing models that differ in the number of
parameters (for example a hurdle with per-unit participation fixed
effects against a zero-inflated model). Per-observation held-out scores
are returned so two models fit on the *same* folds can be compared with
a paired, cluster-robust test. A held-out row with a missing value in a
variable of the model is not scored; the result counts such rows
(`n_incomplete`) and a warning gives their number, since two models with
different variables are then scored on different rows. Each fold is
scored as
[`score()`](https://bagozzib.github.io/underdisp/reference/score.md)
scores `newdata`: a unit, or a level of any factor, that the training
folds lack enters at the reference unit, and a unit a two-part fit holds
at a limit is scored at that limit.

## Usage

``` r
cv_score(
  fitfun,
  data,
  k = 5,
  kmax = NULL,
  folds = NULL,
  cores = 1L,
  weights = NULL,
  offset = NULL,
  scores = NULL,
  event = NULL,
  level = 0.9,
  keep_prob = NULL,
  design = c("random", "unit", "period", "rolling"),
  unit = NULL,
  time = NULL,
  horizon = 1L,
  initial = NULL,
  step = 1L,
  window = NULL
)
```

## Arguments

- fitfun:

  A function of one argument (a training data frame) returning a fitted
  `underdisp` model, e.g.
  `function(d) hurdle_cpb(y ~ x, d, participation = ~ z, fe = "unit", se = "none")`.

- data:

  The full data frame.

- k:

  Number of folds (default 5).

- kmax:

  Highest count in the RPS's sum, as in
  [`score()`](https://bagozzib.github.io/underdisp/reference/score.md):
  `NULL` (the default) sums over the whole support, and a number stops
  the sum there.

- folds:

  Optional integer vector of length `nrow(data)` giving a fixed fold
  assignment (so two models can be scored on identical folds). If
  `NULL`, folds are drawn at random.

- cores:

  Worker processes for the fold refits (default 1); see
  [`cpb()`](https://bagozzib.github.io/underdisp/reference/cpb.md).

- weights:

  Optional frequency weights for the held-out scores: a column name of
  `data` or a numeric vector with one value per row. The mean scores are
  then weighted means, so a row of weight w counts as w held-out
  observations (the folds assign whole rows). The fold fits see the
  weights only through `fitfun`, so pass them there as well.

- offset:

  Optional offset (log scale) of the held-out rows: a column name of
  `data` or a numeric vector with one value per row, split with the
  folds. It is needed when `fitfun` gives its fit the offset as a
  vector. The fold fits see the offset only through `fitfun`.

- scores, event, level:

  Further scores of the held-out rows, as in
  [`score()`](https://bagozzib.github.io/underdisp/reference/score.md).

- keep_prob:

  Whether the result keeps the table of held-out predicted
  probabilities. The default, `NULL`, keeps it up to five million cells
  (rows times counts) and says so when it does not; `TRUE` and `FALSE`
  decide it.

- design:

  Which rows train each fit and which it is scored on; see Validation
  designs. `folds`, when given, takes precedence.

- unit, time:

  Names of the columns of `data` that hold the unit and the period:
  `unit` for `design = "unit"`, `time` for `"period"` and `"rolling"`.
  With `unit` given, any design also records which scored rows are of
  units that have no training row.

- horizon:

  For `design = "rolling"`: how many periods after the origin the scored
  period lies (default 1).

- initial:

  For `design = "rolling"`: the position of the first origin, the number
  of periods up to and including it (default: half of the periods,
  rounded up). The first training set holds these periods, or the last
  `window` of them.

- step:

  For `design = "rolling"`: how many periods the origin advances between
  fits (default 1).

- window:

  For `design = "rolling"`: train on the last `window` periods up to the
  origin (a sliding window); `NULL`, the default, trains on all periods
  up to the origin (an expanding window).

## Value

An object of class `"cv_score"`: a list with the mean held-out
`logscore` and `rps`, the per-observation vectors `logscore_i`/`rps_i`,
and the `folds` used (under `"rolling"`, the number of the origin that
scores each row, with the origins' periods in `origin`). With the sum
over the whole support (the default) and fits on King's support it also
holds `forecast`, the forecast table of the held-out rows (class
`"ud_forecast"`, see
[`score()`](https://bagozzib.github.io/underdisp/reference/score.md);
`index` and `fold` give each row's position in `data` and its fold), and
`scores`, the means of the further scores asked for.

## Validation designs

- `"random"`:

  K-fold over rows, the default. On a panel a row's training set then
  holds later rows of its own unit, so the score is not that of a
  forecast.

- `"unit"`:

  Whole units are held out, in `k` groups drawn at random: the score of
  predicting a unit that was not observed. A fixed-effects fit has no
  effect for such a unit and scores it at the reference unit (see
  [`score()`](https://bagozzib.github.io/underdisp/reference/score.md));
  [`mundlak()`](https://bagozzib.github.io/underdisp/reference/mundlak.md)
  is the alternative that carries the unit's covariate means to new
  units.

- `"period"`:

  Whole periods are held out, in `k` contiguous blocks. Each block is
  predicted from the periods before and after it, which measures filling
  in periods, not forecasting them.

- `"rolling"`:

  Rolling origin: each fit is trained on the periods up to an origin and
  scored on the period `horizon` periods after it; the origin then
  advances by `step`. No scored row is in its own training set or
  earlier than it, which is the design of a forecast. Periods are
  counted in the order of the distinct values of `time`, which must be a
  number, a date, or a factor whose levels are in the periods' order
  (text is refused: it sorts "10" before "2"). A period is scored only
  if it lies `horizon` periods after an origin: the periods before the
  first such one are not scored, nor, with `step` above one, those
  between and after. `k` is not used.

The result's `new_unit` and `new_level` mark the scored rows whose unit,
or whose value of a categorical variable of the model (a year dummy
under `"rolling"`), is absent from the rows the fit was estimated on
(the training rows without missing values in the model's variables). A
categorical variable is a fixed-effects variable, a factor or character
column, or a variable a formula wraps in
[`factor()`](https://rdrr.io/r/base/factor.html); other codings
([`cut()`](https://rdrr.io/r/base/cut.html),
[`interaction()`](https://rdrr.io/r/base/interaction.html)) are not
detected. Rows with a new level of a dummy-coded variable are scored by
the reference-unit rule of
[`score()`](https://bagozzib.github.io/underdisp/reference/score.md),
and the print method gives the number of marked rows.

## See also

[`score()`](https://bagozzib.github.io/underdisp/reference/score.md)

## Examples

``` r
# \donttest{
set.seed(1)
d <- data.frame(y = rcpb(500, lambda = 3, alpha = 0.5))
cv <- cv_score(function(tr) cpb(y ~ 1, tr, truncated = FALSE, se = "none"), d, k = 5)
cv$logscore
#> [1] 1.617738
# }
```
