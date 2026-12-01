## Test environments

* Windows 11, R 4.5.1

* R-hub:
  * Linux
  * macOS
  * Windows

* win-builder:
  * R-devel (Windows)

## R CMD check results

0 errors | 0 warnings | 0 notes

## Comments

This is a resubmission of rumenGP.

Changes in version 0.2.1 include:

* Added optional blank-bottle correction in `process_ankom()` for ANKOM RF gas production data.
* Improved handling of observations collected at Time = 0.
* Clarified the mathematical equivalence among the Groot, Generalized Michaelis-Menten, and Log-logistic models.
* Reviewed and corrected model-specific fitting behavior to ensure consistency with documented equations.
* Expanded visualization functions to support treatment-level and mean-treatment displays for raw data, model fits, residuals, model comparisons, and dual-pool decomposition analyses.
* Replaced the example dataset with a representative 24-hour ANKOM RF dataset containing multiple dietary treatments and blank bottles.
* Revised package documentation, vignettes, help pages, and pkgdown website.
* Standardized mathematical notation and parameter descriptions across model documentation.

The package was tested locally, on R-hub, and on win-builder.

Current check results:

0 errors | 0 warnings | 0 notes
