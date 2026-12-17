# This file is part of the standard setup for testthat.
# It is recommended that you do not modify it.
#
# Where should you do additional test configuration?
# Learn more about the roles of various files in:
# * https://r-pkgs.org/testing-design.html#sec-tests-files-overview
# * https://testthat.r-lib.org/articles/special-files.html

library(testthat)
library(rumenGP)

test_check("rumenGP")

test_that("kinetic model functions are available", {

  functions <- c(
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

  for (fn in functions) {
    expect_true(
      is.function(getExportedValue("rumenGP", fn)),
      info = paste("Missing exported function:", fn)
    )
  }

})
