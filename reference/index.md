# Package index

## Package overview

- [`underdisp`](https://bagozzib.github.io/underdisp/reference/underdisp-package.md)
  [`underdisp-package`](https://bagozzib.github.io/underdisp/reference/underdisp-package.md)
  : underdisp: Diagnostics and Models for Underdispersed Count Data

## Screening and diagnostics

- [`screen_sensitivity()`](https://bagozzib.github.io/underdisp/reference/screen_sensitivity.md)
  : Sensitivity of the at-risk screen to a misspecified mean
- [`ceiling_influence()`](https://bagozzib.github.io/underdisp/reference/ceiling_influence.md)
  : Influence of single cases on the CPB's ceiling
- [`screen_influence()`](https://bagozzib.github.io/underdisp/reference/screen_influence.md)
  : Influence of single cases or clusters on the screen's at-risk
  statistic
- [`ud_screen()`](https://bagozzib.github.io/underdisp/reference/ud_screen.md)
  : Screen a count outcome for underdispersion
- [`compare_dispersion()`](https://bagozzib.github.io/underdisp/reference/compare_dispersion.md)
  : Compare count-model dispersion across the model family
- [`dispersion_test()`](https://bagozzib.github.io/underdisp/reference/dispersion_test.md)
  : Regression-adjusted test of equidispersion
- [`dispersion_profile()`](https://bagozzib.github.io/underdisp/reference/dispersion_profile.md)
  [`plot(`*`<dispersion_profile>`*`)`](https://bagozzib.github.io/underdisp/reference/dispersion_profile.md)
  : Dispersion profile: variance-to-mean ratio against the fitted mean
- [`zi_test()`](https://bagozzib.github.io/underdisp/reference/zi_test.md)
  : Boundary-corrected test for zero-inflation (CPB vs ZI-CPB)
- [`rootogram()`](https://bagozzib.github.io/underdisp/reference/rootogram.md)
  : Hanging rootogram for a fitted count model
- [`pit_hist()`](https://bagozzib.github.io/underdisp/reference/pit_hist.md)
  : Non-randomized PIT histogram for a fitted count model

## Estimators

One formula interface, one class per model, one set of methods.

- [`cpb()`](https://bagozzib.github.io/underdisp/reference/cpb.md) : Fit
  a Continuous Parameter Binomial (CPB) regression
- [`gec()`](https://bagozzib.github.io/underdisp/reference/gec.md) :
  Generalized event count (Katz-family) regression
- [`count_reg()`](https://bagozzib.github.io/underdisp/reference/count_reg.md)
  : Matched count regressions: Poisson, negative binomial, COM-Poisson,
  generalized Poisson, gamma-count, double Poisson, hyper-Poisson,
  exponentially weighted Poisson

## High-dimensional fixed effects

- [`cpb_fe()`](https://bagozzib.github.io/underdisp/reference/cpb_fe.md)
  : CPB regression with high-dimensional unit fixed effects
- [`gec_fe()`](https://bagozzib.github.io/underdisp/reference/gec_fe.md)
  : GEC (Katz-family) regression with high-dimensional unit fixed
  effects

## Hurdle models

- [`hurdle_cpb()`](https://bagozzib.github.io/underdisp/reference/hurdle_cpb.md)
  : Hurdle continuous parameter binomial regression
- [`hurdle_gec()`](https://bagozzib.github.io/underdisp/reference/hurdle_gec.md)
  : Hurdle GEC (Katz-family) regression
- [`hurdle_count()`](https://bagozzib.github.io/underdisp/reference/hurdle_count.md)
  : Hurdle count regression for the matched count families

## Zero-inflated models

- [`zi_cpb()`](https://bagozzib.github.io/underdisp/reference/zi_cpb.md)
  : Zero-inflated continuous parameter binomial regression
- [`zi_gec()`](https://bagozzib.github.io/underdisp/reference/zi_gec.md)
  : Zero-inflated GEC (Katz-family) regression
- [`zi_count()`](https://bagozzib.github.io/underdisp/reference/zi_count.md)
  : Zero-inflated count regression for the matched count families

## Inference and summaries

- [`summary(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/summary.cpb.md)
  : Summarize a CPB fit
- [`confint(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/confint.cpb.md)
  : Confidence intervals for a CPB fit
- [`confint(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/confint.underdisp.md)
  [`confint(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/confint.underdisp.md)
  [`confint(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/confint.underdisp.md)
  [`confint(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/confint.underdisp.md)
  [`confint(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/confint.underdisp.md)
  [`confint(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/confint.underdisp.md)
  [`confint(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/confint.underdisp.md)
  [`confint(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/confint.underdisp.md)
  [`confint(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/confint.underdisp.md)
  : Confidence intervals for every model class
- [`alpha_confint()`](https://bagozzib.github.io/underdisp/reference/alpha_confint.md)
  : Profile-likelihood interval for the dispersion parameter alpha
- [`calibrate_alpha()`](https://bagozzib.github.io/underdisp/reference/calibrate_alpha.md)
  : Calibrate the interval for the CPB dispersion parameter
- [`vcov(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/vcov.cpb_fe.md)
  : Bootstrap covariance for a fixed-effects CPB fit
- [`fitted(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/fitted.underdisp.md)
  [`fitted(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/fitted.underdisp.md)
  [`fitted(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/fitted.underdisp.md)
  [`fitted(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/fitted.underdisp.md)
  [`fitted(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/fitted.underdisp.md)
  [`fitted(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/fitted.underdisp.md)
  [`fitted(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/fitted.underdisp.md)
  : Fitted means for the two-part and fixed-effects classes
- [`residuals(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/residuals.underdisp.md)
  [`residuals(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/residuals.underdisp.md)
  [`residuals(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/residuals.underdisp.md)
  : Residuals of a fitted model
- [`terms(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`terms(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`terms(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`terms(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`terms(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`terms(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`terms(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`terms(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`terms(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`terms(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`formula(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`formula(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`formula(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`formula(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`formula(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`formula(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.frame(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.frame(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.frame(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.frame(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.frame(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.frame(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.frame(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.frame(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.frame(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.frame(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.matrix(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.matrix(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.matrix(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.matrix(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.matrix(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.matrix(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.matrix(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.matrix(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.matrix(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  [`model.matrix(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/model_methods.md)
  : Formula, terms, model frame and design matrix of a fitted model

## Predictions

- [`predict(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/predict.cpb.md)
  : Predictions from a CPB fit
- [`predict(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/predict.cpb_fe.md)
  : Predictions from a fixed-effects CPB fit
- [`predict(`*`<gec_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/predict.gec_fe.md)
  : Predictions from a fixed-effects GEC fit
- [`predict(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/predict.gec.md)
  : Predictions from a generalized event count fit
- [`predict(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/predict.count_reg.md)
  : Predictions from a matched count-family fit
- [`predict(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/predict.hurdle_cpb.md)
  : Predict from a hurdle-CPB fit
- [`predict(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/predict.hurdle_gec.md)
  : Predict from a hurdle-GEC fit
- [`predict(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/predict.hurdle_count.md)
  : Predict from a hurdle Poisson/NB fit
- [`predict(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/predict.zi_cpb.md)
  : Predict from a zi_cpb fit
- [`predict(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/predict.zi_gec.md)
  : Predict from a zi_gec fit
- [`predict(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/predict.zi_count.md)
  : Predict from a zero-inflated Poisson/NB fit

## Quantities of interest

- [`first_difference()`](https://bagozzib.github.io/underdisp/reference/first_difference.md)
  : First difference for a CPB fit
- [`first_difference(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/first_difference.count.md)
  [`first_difference(`*`<gec_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/first_difference.count.md)
  [`first_difference(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/first_difference.count.md)
  [`first_difference(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/first_difference.count.md)
  [`first_difference(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/first_difference.count.md)
  [`first_difference(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/first_difference.count.md)
  [`first_difference(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/first_difference.count.md)
  [`first_difference(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/first_difference.count.md)
  : First differences for the matched count families
- [`first_difference(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/first_difference.hurdle_cpb.md)
  [`first_difference(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/first_difference.hurdle_cpb.md)
  : Extensive/intensive first-difference decomposition for a hurdle- or
  ZI-CPB
- [`ame()`](https://bagozzib.github.io/underdisp/reference/ame.md) :
  Average marginal effects
- [`implied_ceiling()`](https://bagozzib.github.io/underdisp/reference/implied_ceiling.md)
  : Implied ceiling, and the ceiling at the limits of alpha's interval
- [`irr()`](https://bagozzib.github.io/underdisp/reference/irr.md) :
  Incidence rate ratios for a CPB fit
- [`irr(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/irr.count.md)
  [`irr(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/irr.count.md)
  [`irr(`*`<gec_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/irr.count.md)
  [`irr(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/irr.count.md)
  [`irr(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/irr.count.md)
  [`irr(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/irr.count.md)
  [`irr(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/irr.count.md)
  [`irr(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/irr.count.md)
  : Rate and odds ratios for the matched count families

## Model comparison and scoring

- [`wald_test()`](https://bagozzib.github.io/underdisp/reference/wald_test.md)
  : Joint Wald test that a set of coefficients is zero
- [`anova(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/anova.count_reg.md)
  [`anova(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/anova.count_reg.md)
  [`anova(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/anova.count_reg.md)
  [`anova(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/anova.count_reg.md)
  : Likelihood-ratio tests between nested fits
- [`compare_models()`](https://bagozzib.github.io/underdisp/reference/compare_models.md)
  : Compare fitted underdispersed-count models
- [`score()`](https://bagozzib.github.io/underdisp/reference/score.md) :
  Proper scoring rules for a fitted count model
- [`cv_score()`](https://bagozzib.github.io/underdisp/reference/cv_score.md)
  : Cross-validated proper scores for a count model
- [`pit()`](https://bagozzib.github.io/underdisp/reference/pit.md) : The
  non-randomized probability integral transform of count forecasts
- [`marginal_calibration()`](https://bagozzib.github.io/underdisp/reference/marginal_calibration.md)
  : Marginal calibration of count forecasts
- [`calibration_test()`](https://bagozzib.github.io/underdisp/reference/calibration_test.md)
  : Test of the calibration of held-out count forecasts
- [`score_test()`](https://bagozzib.github.io/underdisp/reference/score_test.md)
  : Test that two forecasts of the same counts score equally
- [`event_prob()`](https://bagozzib.github.io/underdisp/reference/event_prob.md)
  : Predicted probabilities of an event of the count
- [`reliability()`](https://bagozzib.github.io/underdisp/reference/reliability.md)
  : Reliability diagram of event forecasts
- [`ceiling_exceedance()`](https://bagozzib.github.io/underdisp/reference/ceiling_exceedance.md)
  : Held-out ceiling exceedance of a CPB fit

## Panel tools

- [`mundlak()`](https://bagozzib.github.io/underdisp/reference/mundlak.md)
  : Mundlak (correlated random effects) device

## Simulation and distribution functions

- [`simulate(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/simulate.underdisp.md)
  [`simulate(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/simulate.underdisp.md)
  [`simulate(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/simulate.underdisp.md)
  [`simulate(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/simulate.underdisp.md)
  [`simulate(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/simulate.underdisp.md)
  [`simulate(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/simulate.underdisp.md)
  [`simulate(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/simulate.underdisp.md)
  [`simulate(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/simulate.underdisp.md)
  [`simulate(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/simulate.underdisp.md)
  [`simulate(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/simulate.underdisp.md)
  : Simulate responses from a fitted underdisp model
- [`dcpb()`](https://bagozzib.github.io/underdisp/reference/cpb-distribution.md)
  [`pcpb()`](https://bagozzib.github.io/underdisp/reference/cpb-distribution.md)
  [`qcpb()`](https://bagozzib.github.io/underdisp/reference/cpb-distribution.md)
  : Continuous parameter binomial distribution functions
- [`rcpb()`](https://bagozzib.github.io/underdisp/reference/rcpb.md) :
  Simulate from the continuous parameter binomial
- [`rhurdle_cpb()`](https://bagozzib.github.io/underdisp/reference/rhurdle_cpb.md)
  : Simulate from the hurdle continuous parameter binomial
- [`rzicpb()`](https://bagozzib.github.io/underdisp/reference/rzicpb.md)
  : Simulate from the zero-inflated continuous parameter binomial
- [`dgec()`](https://bagozzib.github.io/underdisp/reference/gec-distribution.md)
  [`pgec()`](https://bagozzib.github.io/underdisp/reference/gec-distribution.md)
  [`qgec()`](https://bagozzib.github.io/underdisp/reference/gec-distribution.md)
  [`rgec()`](https://bagozzib.github.io/underdisp/reference/gec-distribution.md)
  : Generalized event count (Katz) distribution functions
- [`dcompois()`](https://bagozzib.github.io/underdisp/reference/compois-distribution.md)
  [`pcompois()`](https://bagozzib.github.io/underdisp/reference/compois-distribution.md)
  [`qcompois()`](https://bagozzib.github.io/underdisp/reference/compois-distribution.md)
  [`rcompois()`](https://bagozzib.github.io/underdisp/reference/compois-distribution.md)
  : Conway–Maxwell–Poisson distribution functions
- [`dgammacount()`](https://bagozzib.github.io/underdisp/reference/gammacount-distribution.md)
  [`pgammacount()`](https://bagozzib.github.io/underdisp/reference/gammacount-distribution.md)
  [`qgammacount()`](https://bagozzib.github.io/underdisp/reference/gammacount-distribution.md)
  [`rgammacount()`](https://bagozzib.github.io/underdisp/reference/gammacount-distribution.md)
  : Gamma-count distribution functions
- [`ddoublepois()`](https://bagozzib.github.io/underdisp/reference/doublepois-distribution.md)
  [`pdoublepois()`](https://bagozzib.github.io/underdisp/reference/doublepois-distribution.md)
  [`qdoublepois()`](https://bagozzib.github.io/underdisp/reference/doublepois-distribution.md)
  [`rdoublepois()`](https://bagozzib.github.io/underdisp/reference/doublepois-distribution.md)
  : Double Poisson distribution functions
- [`dgenpois()`](https://bagozzib.github.io/underdisp/reference/genpois-distribution.md)
  [`pgenpois()`](https://bagozzib.github.io/underdisp/reference/genpois-distribution.md)
  [`qgenpois()`](https://bagozzib.github.io/underdisp/reference/genpois-distribution.md)
  [`rgenpois()`](https://bagozzib.github.io/underdisp/reference/genpois-distribution.md)
  : Generalized Poisson distribution functions
- [`dhyperpois()`](https://bagozzib.github.io/underdisp/reference/hyperpois-distribution.md)
  [`phyperpois()`](https://bagozzib.github.io/underdisp/reference/hyperpois-distribution.md)
  [`qhyperpois()`](https://bagozzib.github.io/underdisp/reference/hyperpois-distribution.md)
  [`rhyperpois()`](https://bagozzib.github.io/underdisp/reference/hyperpois-distribution.md)
  : Hyper-Poisson distribution functions
- [`dewp()`](https://bagozzib.github.io/underdisp/reference/ewp-distribution.md)
  [`pewp()`](https://bagozzib.github.io/underdisp/reference/ewp-distribution.md)
  [`qewp()`](https://bagozzib.github.io/underdisp/reference/ewp-distribution.md)
  [`rewp()`](https://bagozzib.github.io/underdisp/reference/ewp-distribution.md)
  : Exponentially weighted Poisson distribution functions

## broom methods

- [`tidy(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/tidy.cpb.md)
  [`tidy(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/tidy.cpb.md)
  [`tidy(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/tidy.cpb.md)
  [`tidy(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/tidy.cpb.md)
  [`tidy(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/tidy.cpb.md)
  [`tidy(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/tidy.cpb.md)
  [`tidy(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/tidy.cpb.md)
  [`tidy(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/tidy.cpb.md)
  [`tidy(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/tidy.cpb.md)
  [`tidy(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/tidy.cpb.md)
  : Tidy a fitted model (broom method)
- [`glance(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/glance.cpb.md)
  [`glance(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/glance.cpb.md)
  [`glance(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/glance.cpb.md)
  [`glance(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/glance.cpb.md)
  [`glance(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/glance.cpb.md)
  [`glance(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/glance.cpb.md)
  [`glance(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/glance.cpb.md)
  [`glance(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/glance.cpb.md)
  [`glance(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/glance.cpb.md)
  [`glance(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/glance.cpb.md)
  : Glance at a fitted model (broom method)
- [`augment(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/augment.cpb.md)
  : Augment data with CPB fitted values (broom method)

## marginaleffects and sandwich methods

- [`get_coef(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_coef(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_coef(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_coef(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_coef(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_coef(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_coef(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_coef(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_coef(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_coef(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`set_coef(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`set_coef(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`set_coef(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`set_coef(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`set_coef(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`set_coef(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`set_coef(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`set_coef(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`set_coef(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`set_coef(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_vcov(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_vcov(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_vcov(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_vcov(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_vcov(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_vcov(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_vcov(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_vcov(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_vcov(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_vcov(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_predict(`*`<cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_predict(`*`<cpb_fe>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_predict(`*`<gec>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_predict(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_predict(`*`<hurdle_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_predict(`*`<hurdle_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_predict(`*`<hurdle_count>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_predict(`*`<zi_cpb>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_predict(`*`<zi_gec>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  [`get_predict(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/marginaleffects_methods.md)
  : marginaleffects methods
- [`estfun(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/sandwich_methods.md)
  [`estfun(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/sandwich_methods.md)
  [`bread(`*`<count_reg>`*`)`](https://bagozzib.github.io/underdisp/reference/sandwich_methods.md)
  [`bread(`*`<zi_count>`*`)`](https://bagozzib.github.io/underdisp/reference/sandwich_methods.md)
  : Score contributions and bread for the sandwich package

## Data

- [`peacekeeping`](https://bagozzib.github.io/underdisp/reference/peacekeeping.md)
  : UN peacekeeping contributions, state-years
