## Resubmission

This is a resubmission of underdisp 0.3.0. The pretest of the first upload
reported:

* Overall checktime 11 min > 10 min on r-devel-windows-x86_64. The 53 slowest
  tests now skip on CRAN; they still run in the full test suite on GitHub
  Actions and locally. On win-builder R-devel the tests now take 82 s (224 s
  before) and the whole check 452 s (587 s before). Nothing else in
  the package changed.
* On Debian, a timeout reaching https://www.gnu.org/licenses/gpl-3.0 (the
  license link in README.md). The same URL check passed on Windows.

## underdisp 0.3.0

This is a feature release. It adds methods for the marginaleffects and
sandwich packages, tools to evaluate held-out forecasts (further scores,
calibration checks, a test that compares two forecasts, and validation designs
for panels), and a sensitivity check for the screening diagnostic. It also
corrects several numerical results, listed in NEWS.md under "Changes to
results".

## Test environments

* local Windows 11, R 4.6.1: R CMD check --as-cran
* win-builder: R-devel, R 4.6.2, R 4.5.3
* GitHub Actions, with NOT_CRAN = true so the full test suite runs: Ubuntu
  24.04 on ARM64 (R release), macOS and Windows (R release), Ubuntu (R devel,
  release and oldrel-1)
* Ubuntu in the R-hub clang-ASAN and clang-UBSAN containers, with the tests,
  examples and vignette searched for sanitizer output

## R CMD check results

0 errors | 0 warnings | 0 notes on win-builder R-devel and R 4.6.2.

0 errors | 0 warnings | 1 note on win-builder R 4.5.3:

* Possibly invalid URL https://orcid.org/0000-0002-6233-6453 (status 403,
  Forbidden), from man/underdisp-package.Rd. This is the maintainer's ORCID iD,
  given in Authors@R as in 0.2.1. The same URL check on R-devel and R 4.6.2
  found no problem.

The full test suite passes on every GitHub Actions runner, ARM64 included
(3,589 expectations, none skipped). The sanitizer runs report no errors.

## Reverse dependencies

None.
