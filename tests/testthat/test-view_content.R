testthat::test_that("Check contents are produced as message", {
  wb <- load_workbook("attainment-statistics-2025.xlsx")

  testthat::expect_message(view_contents(wb), regexp = "There are 14 worksheets")
})
