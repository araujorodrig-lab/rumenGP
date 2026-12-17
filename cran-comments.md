
## Test environments

* Local: Windows 11, R 4.5.1

## R CMD check results

Local: 0 errors | 0 warnings | 0 notes

The local check was performed with system-clock verification
disabled because external time verification was unavailable.

## Previous win-builder results

Version 0.2.1 was checked on Windows using R-devel.

The check reported one WARNING related to the package version
and one NOTE concerning example execution times.

The version warning was addressed by incrementing the package
version to 0.2.2.

The example execution-time NOTE affected fit_custom(),
fit_burr_xii(), and summary.burr_xii_fit().

## Comments

This submission updates rumenGP from version 0.2.1 to 0.2.2.

The update includes the following improvements:

* Added optional blank-bottle correction to process_ankom()
  for ANKOM RF gas-production data.
* Improved handling of observations collected at time zero.
* Clarified the mathematical equivalence among the Groot,
  Generalized Michaelis-Menten, and Log-logistic models.
* Improved model-specific fitting behavior to ensure
  consistency with documented mathematical equations.
* Expanded visualization capabilities for treatment-level
  analyses, fitted curves, residual diagnostics, model
  comparisons, and dual-pool decomposition.
* Updated the example dataset to a representative 24-hour
  ANKOM RF experiment with multiple dietary treatments
  and blank bottles.
* Revised documentation, vignettes, and the package website.
* Standardized mathematical notation and parameter
  definitions across model documentation.
* Added automated tests using testthat edition 3 to verify
  the availability of all 15 predefined model-fitting
  functions and fit_custom().
