# Changelog

## rumenGP 0.2.3

### CRAN Maintenance

- Optimized the
  [`fit_custom()`](https://araujorodrig-lab.github.io/rumenGP/reference/fit_custom.md)
  documentation example by using a representative bottle and removing
  unnecessary repeated model fitting.
- Optimized the
  [`fit_burr_xii()`](https://araujorodrig-lab.github.io/rumenGP/reference/fit_burr_xii.md)
  documentation example by reducing the number of fitted bottles and
  model evaluations.
- Reduced computational overhead in package examples to improve
  execution times during CRAN checks.
- Preserved demonstrations of nonlinear model fitting, parameter
  initialization, summaries, and diagnostics.
- No changes were made to the underlying model-fitting algorithms or
  their mathematical formulations.

## rumenGP 0.2.2

### Maintenance

- Incremented the package version to 0.2.2 for CRAN submission.
- Updated package metadata and release documentation.
- Retained the data-processing, model-fitting, and visualization
  improvements introduced in version 0.2.1.
- Added automated tests using `testthat` (edition 3) to verify the
  availability of all 15 predefined kinetic-model fitting functions and
  [`fit_custom()`](https://araujorodrig-lab.github.io/rumenGP/reference/fit_custom.md).

## rumenGP 0.2.1

CRAN release: 2026-10-07

### New Features

#### ANKOM RF Blank Correction

- Added optional blank-bottle correction to
  [`process_ankom()`](https://araujorodrig-lab.github.io/rumenGP/reference/process_ankom.md).
- Supports subtraction of gas production from blank bottles during ANKOM
  RF data processing.
- Improves preprocessing workflows and facilitates standardized
  correction procedures for in vitro fermentation experiments.

------------------------------------------------------------------------

### Improvements

#### Data Processing

- Improved handling of observations collected at `Time = 0`.
- Increased robustness of model fitting when time-zero observations are
  present.
- Improved consistency across supported gas-production models.

#### Model Fitting

- Reviewed and corrected model-specific fitting behavior to ensure
  consistency with documented mathematical formulations.
- Clarified the mathematical equivalence among:
  - Groot
  - Generalized Michaelis-Menten
  - Log-logistic
- Documented parameter correspondence among equivalent
  parameterizations:
  - `VF = A = VF`
  - `b = K = 1/r`
  - `k = c = a`
- Clarified differences in the treatment of time-zero observations among
  equivalent formulations.

------------------------------------------------------------------------

### Visualization

Visualization functionality was substantially expanded.

#### Raw Data Visualization

- Added treatment-level plotting options.
- Added mean-treatment plotting options.
- Improved support for exploratory visualization of fermentation data.

#### Model Visualization

- Expanded visualization of fitted model curves.
- Improved treatment-level interpretation of model predictions.
- Enhanced model-comparison graphics.

#### Residual Diagnostics

- Expanded residual plotting capabilities.
- Improved diagnostic visualizations for model assessment.

#### Dual-Pool Models

- Added improved visualization of dual-pool decomposition analyses.
- Enhanced interpretation of rapidly and slowly fermentable fractions.

------------------------------------------------------------------------

### Example Dataset

- Replaced the previous example dataset.
- Added a representative 24-hour ANKOM RF dataset.
- Included multiple dietary treatments.
- Included blank bottles to demonstrate blank-correction workflows.

------------------------------------------------------------------------

### Documentation

Documentation was comprehensively revised throughout the package.

#### Mathematical Documentation

- Standardized notation across all kinetic model descriptions.
- Replaced [`exp()`](https://rdrr.io/r/base/Log.html) notation with
  equivalent Euler notation (`e^{x}`) where appropriate.
- Harmonized parameter definitions across models.
- Improved consistency and readability of model equations.

#### Package Documentation

- Updated README documentation.
- Updated function help files.
- Updated vignettes.
- Updated pkgdown website content.
- Expanded model interpretation guidance.
- Expanded model-comparison guidance.

------------------------------------------------------------------------

### Quality Assurance

- Regenerated package documentation using `roxygen2`.
- Updated package examples.
- Updated package website content.
- Maintained compatibility with existing workflows.
- No breaking API changes introduced.

#### R CMD check

- 0 errors
- 0 warnings
- 0 notes
