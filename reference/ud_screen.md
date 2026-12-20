# Screen a count outcome for underdispersion

Applies the diagnostic sequence developed in Bagozzi (2026): a
*marginal* verdict from the conditional Pearson statistic and a
through-origin score regression (which gives the direction of
dispersion), a negative-binomial-versus-Poisson test for the
overdispersion call, and—most importantly—an *at-risk* verdict on the
positive counts (the units at risk of the event, in a hurdle's reading
those that participate), benchmarked against a **zero-truncated
Poisson**. The last step is what separates genuine underdispersion from
the artifact of conditioning on \\Y\>0\\. When the data are not
zero-dominated it also fits the CPB, and it fits a generalized-Poisson
soft-tail comparator. (The CPB's bound is tested on held-out counts with
[`ceiling_exceedance()`](https://bagozzib.github.io/underdisp/reference/ceiling_exceedance.md);
in sample every feasible fit respects it.)

## Usage

``` r
ud_screen(
  formula,
  data,
  run_cpb = TRUE,
  cpb_max_n = 3000,
  run_gp = TRUE,
  run_comp = TRUE,
  comp_max_par = 30,
  comp_max_n = 5000,
  ztp_threshold = c("calibrated", "bootstrap"),
  ztp_boot_B = 199L,
  cores = 1L,
  digits = 3,
  nb_boot = NULL,
  support = c("ceiling", "floor")
)
```

## Arguments

- formula:

  A model formula.

- data:

  A data frame.

- run_cpb:

  Logical; fit the CPB when the data are not zero-dominated (default
  `TRUE`).

- cpb_max_n:

  Skip the CPB fit above this sample size (default 3000).

- run_gp:

  Logical; fit the generalized-Poisson comparator (default `TRUE`);
  gated by `comp_max_par` and `comp_max_n` like the COM-Poisson.

- run_comp:

  Logical; fit the native COM-Poisson comparator (default `TRUE`).
  Skipped when the mean model carries more than `comp_max_par`
  parameters (the COM-Poisson has no concentrated fixed-effects path, so
  dummy-heavy screens would be slow) or when `n` exceeds `comp_max_n`.

- comp_max_par, comp_max_n:

  Parameter and sample-size gates for the generalized-Poisson and
  COM-Poisson comparators (defaults 30 and 5000).

- ztp_threshold:

  How to set the at-risk test's underdispersion cutoff. `"calibrated"`
  (default) uses the simulation-calibrated rule \\1 -
  2.27/\sqrt{n\_+}\\, whose constant is a scale matched to the simulated
  null's 5% quantile on one calibration design (no fixed effects, and
  that design's rate profile); `"bootstrap"` calibrates the cutoff on
  the data at hand by a parametric bootstrap of the fitted
  zero-truncated Poisson null (simulate `ztp_boot_B` at-risk panels at
  the fitted rates, refit, and take the empirical 5% quantile of the
  statistic). The calibrated rule is anti-conservative in two separable
  regimes: when the mean model's parameter count is a nontrivial share
  of the positive observations (dummy-heavy fixed-effects screens, where
  the null's center drifts with the parameter share), and when the
  fitted rates concentrate at small values (roughly \\\lambda\\ below 2,
  and the more severely the smaller the rates), where the null's spread
  exceeds the fitted constant even without fixed effects (simulated size
  roughly 0.07–0.10 against the nominal 0.05). The bootstrap absorbs
  both departures by construction and is the recommended choice in
  either regime.

- ztp_boot_B:

  Number of parametric-bootstrap replicates (default 199).

- cores:

  Worker processes for the parametric-bootstrap replicates (default 1);
  see [`cpb()`](https://bagozzib.github.io/underdisp/reference/cpb.md).

- digits:

  Printing precision.

- nb_boot:

  Whether the NB-vs-Poisson p-value is a parametric bootstrap under the
  fitted Poisson (`ztp_boot_B` replicates over `cores`), the package
  default at a boundary null (see
  [`dispersion_test()`](https://bagozzib.github.io/underdisp/reference/dispersion_test.md)).
  `NULL` (default) bootstraps it when `ztp_threshold = "bootstrap"` and
  the mean model is within `comp_max_par` and `comp_max_n`; otherwise
  the p-value is the asymptotic boundary mixture. The bootstrap restores
  the random-number state, so every other result is the same with or
  without it.

- support:

  The CPB's support, `"ceiling"` (King's CPB, the default) or `"floor"`;
  see [`cpb()`](https://bagozzib.github.io/underdisp/reference/cpb.md).

## Value

An object of class `"ud_screen"` with `verdict_marginal`,
`verdict_atrisk`, the conditional and at-risk (ZTP-benchmarked) Pearson
statistics, the NB-vs-Poisson LR test (`p_nb_method` records how its
p-value was computed), a log-likelihood comparison, (when fit) the CPB
alpha, and the over-conditioning guard state: `atrisk_skipped` (`TRUE`
when the mean model nearly saturates the positive counts, so the at-risk
statistic is not computed and the printout says why), `sat_ratio` (the
fitted parameter share of the positives), and `overconditioned` (`TRUE`
when that share reaches 0.10, the region where the calibrated threshold
is anti-conservative; the printout then flags the verdict as diagnostic
rather than probative and recommends `ztp_threshold = "bootstrap"`).
`atrisk_rates` and `atrisk_ones` hold the 1st and 99th percentiles of
the fitted at-risk rates and the share of ones among the positive
counts, which
[`screen_sensitivity()`](https://bagozzib.github.io/underdisp/reference/screen_sensitivity.md)
uses.

## Details

Runtime: the marginal and at-risk arms take seconds.
`ztp_threshold = "bootstrap"` refits the zero-truncated Poisson
`ztp_boot_B` times (use `cores`); the CPB comparator is fit only up to
`cpb_max_n` rows, and the generalized-Poisson and COM-Poisson
comparators only when the mean model carries at most `comp_max_par`
parameters and at most `comp_max_n` rows, beyond which their rows print
`NA`; each is a full model fit (the two soft-tail families have no
concentrated fixed-effects path, so a dummy-heavy screen would take
minutes).

## References

King, G. (1989). Variance specification in event count models: From
restrictive assumptions to a generalized estimator. *AJPS*
33(3):762-784.

Bagozzi, B. E. (2026). Revisiting Underdispersion in Political Science:
Diagnostics and a Typology for Count Data. Companion manuscript.

## See also

[`cpb()`](https://bagozzib.github.io/underdisp/reference/cpb.md),
[`compare_dispersion()`](https://bagozzib.github.io/underdisp/reference/compare_dispersion.md),
[`screen_sensitivity()`](https://bagozzib.github.io/underdisp/reference/screen_sensitivity.md),
[`screen_influence()`](https://bagozzib.github.io/underdisp/reference/screen_influence.md)

## Examples

``` r
set.seed(1); x <- rnorm(250)
N <- pmax(round(exp(1.4 + 0.4 * x) / 0.6), 1); y <- rbinom(250, N, 0.6)
ud_screen(y ~ x, data = data.frame(y = y, x = x))
#> 
#> === Underdispersion screen ===
#> Formula: y ~ x 
#> N=250  mean=4.328  max=14  %zero=0.0  (unconditional var/mean=1.07)
#> 
#> MARGINAL verdict: UNDERDISPERSED 
#>    Pearson=0.370  prop.slope=-0.627 (p=<2e-16)
#>    NB vs Poisson LR = 0, at the Poisson boundary (p= 0.5 asymptotic boundary mixture )
#> 
#> AT-RISK (y>0) verdict:UNDERDISPERSED  [n_pos=250]
#>    ZTP-Pearson = 0.429  (underdispersed if < 0.856, the calibrated 5% threshold)
#> 
#> Model comparison (log-lik):
#>  Poisson       NB       GP     COMP      CPB 
#> -450.900 -450.901 -403.130 -404.542 -403.592 
#> 
#> COM-Poisson (full data): nu = 2.91  (> 1 = underdispersed, soft tail)
#> 
#> CPB (full data): alpha = 0.390
#> 
```
