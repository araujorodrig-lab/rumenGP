
## Test environments

* Local: Windows 11, R 4.5.1
* R-hub:
  * Linux
  * macOS
  * Windows
* win-builder:
  * R-devel (Windows)

## R CMD check results

Local: 0 errors | 0 warnings | 0 notes

The local check was performed with system-clock verification
disabled because external time verification was unavailable.

R-hub: [Insert verified results]
win-builder: [Insert verified results]

## Comments

This submission updates rumenGP from version 0.2.1
to version 0.2.2.

Changes in this version include:

* Added optional blank-bottle correction to process_ankom()
  for ANKOM RF gas-production data.
* Improved handling of observations collected at time zero.
* Clarified the mathematical equivalence among the Groot,
  Generalized Michaelis-Menten, and Log-logistic models.
* Corrected model-specific fitting behavior to ensure
  consistency with documented equations.
* Expanded visualization capabilities for treatment-level
  analyses, fitted curves, residual diagnostics, model
  comparisons, and dual-pool decomposition.
* Updated the example dataset to a representative 24-hour
  ANKOM RF experiment with multiple dietary treatments
  and blank bottles.
* Revised documentation, vignettes, and the package website.
* Standardized mathematical notation and parameter
  definitions across model documentation.
  
