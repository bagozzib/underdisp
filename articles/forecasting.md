# Evaluating count forecasts

A model that fits the counts it was estimated on can still forecast
badly. This article takes one panel and three count models through the
package’s forecast evaluation: a validation design that respects time,
scores of the whole predicted distribution, a test that two models
forecast equally well, and checks of calibration.

``` r

library(underdisp)
```

## The panel and the models

`peacekeeping` records, for each state and year from 1990 to 2016, the
number of United Nations peacekeeping operations the state contributed
to. The forecasts here are for the states that contribute, the positive
counts, and each is made from the state’s count of the year before.

``` r

data(peacekeeping)
pk <- subset(peacekeeping, contributions > 0)
lag <- data.frame(iso3 = pk$iso3, year = pk$year + 1L, lag_n = pk$contributions)
pk <- merge(pk, lag, by = c("iso3", "year"))             # contributor-years whose year before was one too
pk <- pk[stats::complete.cases(pk[, c("democracy", "lgdppc", "lpop", "milper")]), ]
pk$trend <- pk$year - 1990L
c(rows = nrow(pk), states = length(unique(pk$iso3)), years = length(unique(pk$year)))
#>   rows states  years 
#>   2402    141     26
```

Three models of a count that is at least one, with the same terms: a
zero-truncated Poisson, a zero-truncated negative binomial, and the
zero-truncated continuous parameter binomial (CPB), which allows the
counts to be less dispersed than a Poisson’s.

``` r

f <- contributions ~ lag_n + democracy + lgdppc + lpop + milper + trend
fit_pois <- function(d) count_reg(f, d, "poisson", truncated = TRUE, se = "none")
fit_nb   <- function(d) count_reg(f, d, "negbin", truncated = TRUE, se = "none")
fit_cpb  <- function(d) cpb(f, d, truncated = TRUE, se = "none")
```

## A design that forecasts

Random K-fold on a panel trains each fit on later years of the very
states it then predicts. A rolling origin does what a forecaster does:
estimate on the years up to an origin, predict the next year, move the
origin on.
[`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md)
does this with `design = "rolling"`. Here the first fit uses the first
fifteen years, 1991 to 2005, and each of the years 2006 to 2016 is
predicted from the years before it.

``` r

roll <- function(fit) cv_score(fit, pk, design = "rolling", time = "year", unit = "iso3",
                               initial = 15, scores = c("dss", "brier", "interval"),
                               event = ">= 3", level = 0.9)
r_pois <- roll(fit_pois)
r_nb   <- roll(fit_nb)
r_cpb  <- roll(fit_cpb)
r_cpb
#> Rolling-origin scores, 11 origins, 1 period ahead (1268 of 2402 obs scored)
#>   held-out log score: 1.8140
#>   held-out RPS:       0.8425
#>   23 scored rows are of units with no training row
#>   held-out Dawid-Sebastiani: 1.8559
#>   held-out Brier: 0.0764
#>   held-out interval score: 6.1916
#>   held-out interval coverage: 0.9882
#>   held-out coverage claimed: 0.9514
```

The result holds the scores of every predicted count, and the predicted
distributions themselves (`$forecast`), which every tool below reads.
The print also says how many predicted rows belong to states that had no
row in the training years.

## Scores

All the scores are negatively oriented: lower is better. The log score
and the ranked probability score (the CRPS of a count forecast) assess
the whole predicted distribution. The Dawid-Sebastiani score uses its
mean and variance. The Brier score here is that of the event “three
operations or more”. The interval score rewards narrow 90 percent
intervals that still hold the count; with it come the share of counts
inside their intervals and the share the forecasts claim, which for a
count can exceed 90 percent.

``` r

tab <- function(r) c(logscore = r$logscore, rps = r$rps, r$scores)
round(rbind(Poisson = tab(r_pois), `Negative binomial` = tab(r_nb), CPB = tab(r_cpb)), 3)
#>                   logscore   rps   dss brier interval coverage coverage_claimed
#> Poisson              1.905 0.892 2.048 0.078    7.354    0.999            0.948
#> Negative binomial    1.905 0.892 2.048 0.078    7.354    0.999            0.948
#> CPB                  1.814 0.842 1.856 0.076    6.192    0.988            0.951
```

The negative binomial’s row is the Poisson’s: these counts have no
overdispersion for it to fit, so its forecasts reduce to the Poisson’s.
The CPB scores lower on each of them.

## Do two models forecast equally well?

[`score_test()`](https://bagozzib.github.io/underdisp/reference/score_test.md)
tests that two forecasts of the same counts have the same mean score. A
state’s forecast errors are alike from year to year, so the variance is
taken between states.

``` r

score_test(r_cpb, r_pois, score = "rps", vcov = "unit")
#> Test that two forecasts have the same mean ranked probability score (1268 held-out counts)
#>   first 0.8425, second 0.8921; difference -0.0496 (se 0.0047)
#>   t = -10.628 on 132 df, p = < 2.2e-16 (two-sided; clustered by unit, 133 clusters)
score_test(r_cpb, r_nb, score = "rps", vcov = "unit")
#> Test that two forecasts have the same mean ranked probability score (1268 held-out counts)
#>   first 0.8425, second 0.8920; difference -0.0496 (se 0.0047)
#>   t = -10.629 on 132 df, p = < 2.2e-16 (two-sided; clustered by unit, 133 clusters)
```

A negative difference favours the first forecast. Two cautions from the
help page apply to any such comparison. The negative binomial nests the
Poisson, and a test between nested models that are both estimated is not
exact. And a difference in mean score says which model forecasts better
on this score, not that either is calibrated.

## Calibration

A forecast is calibrated when the counts behave as draws from their
predicted distributions. The probability integral transform of a count
is the interval from F(y - 1) to F(y); its histogram is flat for
calibrated forecasts, humped when the predicted distributions are too
wide, and U-shaped when they are too narrow.

``` r

op <- par(mfrow = c(1, 3), mar = c(4, 4, 2, 1))
pit_hist(r_pois, main = "Poisson")
pit_hist(r_nb, main = "Negative binomial")
pit_hist(r_cpb, main = "CPB")
```

![](forecasting_files/figure-html/pit-1.png)

``` r

par(op)
```

The marginal calibration diagram sets the average predicted probability
of each count beside the share of counts that took that value.

``` r

marginal_calibration(r_cpb, kmax = 8)
#> Marginal calibration of 1268 held-out counts: average predicted probability and observed share of each count
#>  count predicted observed difference
#>      0    0.0000   0.0000     0.0000
#>      1    0.0536   0.1396    -0.0860
#>      2    0.1097   0.0710     0.0387
#>      3    0.1435   0.0694     0.0741
#>      4    0.1433   0.0797     0.0637
#>      5    0.1248   0.1080     0.0167
#>      6    0.1017   0.1199    -0.0181
#>      7    0.0794   0.1151    -0.0358
#>      8    0.0599   0.0836    -0.0237
#>     9+    0.1842   0.2137    -0.0295
#>   largest difference 0.086; sharpness (mean predictive standard deviation) 1.815
```

[`calibration_test()`](https://bagozzib.github.io/underdisp/reference/calibration_test.md)
asks whether the realized scores are those the forecasts would earn if
the counts were drawn from them. Its reference distribution takes the
forecasts as known, which holds best when the scored counts are few
beside the training rows; the result reports that ratio. The clusters
are the states.

``` r

calibration_test(r_pois, cluster = "unit")
#> Calibration test of 1268 held-out counts (ranked probability score, statistic Z, 133 clusters)
#>   mean score 0.8921; 1.2559 if the counts were drawn from the forecasts
#>   t = -14.485, p = < 2.2e-16 (two-sided)
#>   0.07 scored counts per training count, fit by fit; the reference distribution takes the forecasts as known,
#>   which holds the better the smaller this ratio
calibration_test(r_cpb, cluster = "unit")
#> Calibration test of 1268 held-out counts (ranked probability score, statistic Z, 133 clusters)
#>   mean score 0.8425; 1.0132 if the counts were drawn from the forecasts
#>   t = -7.756, p = 2.106e-12 (two-sided)
#>   0.07 scored counts per training count, fit by fit; the reference distribution takes the forecasts as known,
#>   which holds the better the smaller this ratio
```

Both statistics are negative: the realized scores are better than the
forecasts would earn from their own draws, which is what predicted
distributions that are too wide produce. The CPB’s are less so than the
Poisson’s, and still not calibrated.

## An event

Many forecasts that matter are of an event: here, that a state
contributes to three operations or more.
[`reliability()`](https://bagozzib.github.io/underdisp/reference/reliability.md)
sets the predicted probabilities of the event against what happened,
without binning, and splits the Brier score into miscalibration,
discrimination and uncertainty. The grey band is where the curve of
calibrated forecasts would fall if the rows were independent; a panel’s
rows are not, so read the band as too narrow.

``` r

rel_pois <- reliability(r_pois, ">= 3")
rel_cpb  <- reliability(r_cpb, ">= 3")
rel_cpb
#> Reliability of the forecasts of the event y >= 3 (1268 held-out counts; the event occurred in 0.7894)
#>   mean Brier score 0.0764 = miscalibration 0.0429 - discrimination 0.1327 + uncertainty 0.1662
#>   share of the forecasts whose recalibrated probability lies outside the 90% consistency band: 0.6238
#>   (the band takes the rows as independent, and holds at each probability taken alone)
op <- par(mfrow = c(1, 2), mar = c(4, 4, 2, 1))
plot(rel_pois, main = "Poisson"); plot(rel_cpb, main = "CPB")
```

![](forecasting_files/figure-html/reliability-1.png)

``` r

par(op)
```

## Other designs

`design = "unit"` holds out whole states, which scores the prediction of
a state that was never observed; `design = "period"` holds out blocks of
years, which measures filling in, not forecasting. `horizon`, `step` and
`window` change how far ahead the rolling origin predicts, how often it
is moved, and whether the training window slides. See
[`?cv_score`](https://bagozzib.github.io/underdisp/reference/cv_score.md).
