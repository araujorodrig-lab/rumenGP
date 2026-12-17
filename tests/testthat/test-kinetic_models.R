test_that("all kinetic model functions are exported", {

  models <- c(
    "fit_brody",
    "fit_burr_xii",
    "fit_dual_logistic",
    "fit_exp0",
    "fit_expl",
    "fit_gompertz",
    "fit_groot",
    "fit_inverse_paralogistic",
    "fit_le0",
    "fit_lel",
    "fit_logistic",
    "fit_loglogistic",
    "fit_mitscherlich",
    "fit_mm",
    "fit_orskov",
    "fit_custom"
  )

  exports <- getNamespaceExports("rumenGP")

  for (model in models) {
    expect_true(
      model %in% exports,
      info = paste("Function not exported:", model)
    )
  }

})
