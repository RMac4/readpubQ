testthat::test_that("Check no error occurs when file exists", {
  testthat::expect_no_error(load_workbook("attainment-statistics-2025.xlsx"))
})

testthat::test_that("Check workbook object", {
  wb <- load_workbook("attainment-statistics-2025.xlsx")
  testthat::expect_s3_class(wb, "wbWorkbook")
})

testthat::test_that("Check error occurs when file doesn't exist", {
  testthat::expect_error(load_workbook("attain-statistics-2025.xlsx"))
})
