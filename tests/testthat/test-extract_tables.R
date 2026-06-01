testthat::test_that("Check message is produced", {
  wb <- load_workbook("attainment-statistics-2025.xlsx")

  testthat::expect_message(extract_tables(wb), regexp = "Table data has been extracted.")
})

testthat::test_that("Check tables are extracted", {
  wb <- load_workbook("attainment-statistics-2025.xlsx")

  tables <- extract_tables(wb) |>
    suppressMessages()

  testthat::expect_equal(length(tables), 12)

  testthat::expect_equal(names(tables),
                         c("National_2", "National_3", "National_4", "National_5",
                           "Higher", "Advanced_Higher", "Scottish_Baccalaureate",
                           "Skills_for_Work", "Awards", "National_Progression_Awards",
                           "National_Certificates", "Stage_Breakdowns"))
})
