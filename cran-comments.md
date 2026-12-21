## Test environments

* Local: Windows 11, R 4.5.1
* Windows R-devel: pending verification

## R CMD check results

Local: 0 errors | 0 warnings | 0 notes

The local check was performed with system-clock verification
disabled because external time verification was unavailable.

## Resubmission

This is a revised submission of rumenGP following the
automated CRAN incoming checks for version 0.2.2.

The previous submission produced one NOTE on Windows R-devel
because two documentation examples exceeded 10 seconds:

* fit_custom(): 12.17 seconds
* fit_burr_xii(): 11.17 seconds

The examples were revised to reduce execution time by
limiting model fitting to a representative bottle and
removing unnecessary repeated model fitting.

These changes preserve the essential demonstrations of
model fitting, summaries, and diagnostics.

No changes were made to the underlying model-fitting
algorithms.

The previous Debian R-devel check completed successfully.

## Changes

The update also includes improvements to:

* Optional blank-bottle correction for ANKOM RF data.
* Handling of time-zero observations.
* Mathematical consistency among nonlinear gas-production models.
* Documentation of equivalent model parameterizations.
* Treatment-level visualization and model diagnostics.
* Example datasets, documentation, and vignettes.
* Automated testing using testthat edition 3.
