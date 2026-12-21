# Fit Custom Nonlinear Model

Fits a user-defined nonlinear model to each bottle in a `rumen_gp`
dataset.

## Usage

``` r
fit_custom(
  data,
  formula,
  start,
  lower = NULL,
  upper = NULL,
  model_name = "Custom"
)
```

## Arguments

- data:

  A `rumen_gp` object.

- formula:

  A nonlinear model formula.

- start:

  Named list of starting values.

- lower:

  Optional named numeric vector of lower parameter bounds.

- upper:

  Optional named numeric vector of upper parameter bounds.

- model_name:

  Character string used to label the fitted model.

## Value

A `custom_fit` object containing:

- Model name

- Formula

- Starting values

- Parameter bounds

- Parameter estimates

- Model diagnostics

- Predicted values

- Residuals

## Details

### Overview

This function allows researchers to fit custom nonlinear kinetic
equations using
[`minpack.lm::nlsLM()`](https://rdrr.io/pkg/minpack.lm/man/nlsLM.html).

Custom models integrate directly with:

- [`summary()`](https://rdrr.io/r/base/summary.html)

- [`plot_fit()`](https://araujorodrig-lab.github.io/rumenGP/reference/plot_fit.md)

- [`plot_residuals()`](https://araujorodrig-lab.github.io/rumenGP/reference/plot_residuals.md)

- [`compare_models()`](https://araujorodrig-lab.github.io/rumenGP/reference/compare_models.md)

- [`rank_models()`](https://araujorodrig-lab.github.io/rumenGP/reference/rank_models.md)

making them fully compatible with the rumenGP modeling framework.

### Formula Requirements

The model formula must:

- Use `Gas_mL` as the response variable

- Use `Time_h` as the time variable

- Include all parameters listed in `start`

Example:

    Gas_mL ~
      A *
      (
        Time_h /
        (
          Time_h + K
        )
      )

### Starting Values

Starting values are supplied through `start`.

Example:

    start = list(
      A = 150,
      K = 10
    )

Good starting values often improve convergence and reduce fitting
failures.

### Parameter Bounds

Optional lower and upper bounds may be supplied.

Example:

    lower = c(
      A = 0,
      K = 0
    )

    upper = c(
      A = 500,
      K = 100
    )

Bounds can improve stability and prevent biologically unrealistic
parameter estimates.

### Best Practices

- Start with biologically meaningful equations

- Use reasonable starting values

- Apply parameter bounds when appropriate

- Inspect convergence diagnostics

- Compare custom models against built-in models

- Evaluate both fit quality and parameter interpretability

## See also

[`fit_groot`](https://araujorodrig-lab.github.io/rumenGP/reference/fit_groot.md),
[`fit_mm`](https://araujorodrig-lab.github.io/rumenGP/reference/fit_mm.md),
[`fit_burr_xii`](https://araujorodrig-lab.github.io/rumenGP/reference/fit_burr_xii.md),
[`compare_models`](https://araujorodrig-lab.github.io/rumenGP/reference/compare_models.md),
[`plot_fit`](https://araujorodrig-lab.github.io/rumenGP/reference/plot_fit.md),
[`plot_residuals`](https://araujorodrig-lab.github.io/rumenGP/reference/plot_residuals.md)

## Examples

``` r

files <- example_data()

raw_data <- read_ankom(files$ankom)
metadata <- read_metadata(files$metadata)

gp <- process_ankom(
  raw_data,
  metadata,
  headspace_ml = 210,
  temperature_c = 39
)

# Use one bottle to keep the example computationally efficient
gp_small <- gp[as.character(gp$Head) == "10", ]

# Fit a user-defined hyperbolic model
custom_fit <- fit_custom(
  data = gp_small,
  formula = Gas_mL ~ A * (Time_h / (Time_h + K)),
  start = list(
    A = 150,
    K = 10
  ),
  lower = c(
    A = 0,
    K = 0
  ),
  model_name = "Hyperbolic"
)
#> rumenGP data validation passed.
#> Observations: 145
#> Heads: 1
#> Treatments: 1

# Summarize model results
summary(custom_fit)
#> 
#> Custom model summary
#> --------------------
#> Model name: Hyperbolic
#> 
#> Formula:
#> Gas_mL ~ A * (Time_h/(Time_h + K))
#> 
#> Total bottles: 1
#> Successful fits: 1
#> Failed fits: 0
#> Mean R-squared: 0.9979
#> Mean RMSE: 1.1986
#> Mean AIC: 470.0278
#> Mean BIC: 478.958
#> 

# Inspect fitting diagnostics
custom_fit$diagnostics
#>   Head Bottle Rep Treatment Converged Status      RSS        R2     RMSE
#> 1   10     10   2       Low      TRUE     OK 208.3143 0.9978951 1.198604
#>        AIC     BIC
#> 1 470.0278 478.958

# Visualize the fitted curve and residuals
if (any(custom_fit$diagnostics$Converged, na.rm = TRUE)) {

  successful_head <- as.character(
    custom_fit$diagnostics$Head[
      which(custom_fit$diagnostics$Converged)[1]
    ]
  )

  plot_fit(
    custom_fit,
    head = successful_head
  )

  plot_residuals(
    custom_fit,
    head = successful_head
  )
}
#> `geom_smooth()` using formula = 'y ~ x'

```
