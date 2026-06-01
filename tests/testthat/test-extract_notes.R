testthat::test_that("Check notes are extracted", {
  wb <- load_workbook("attainment-statistics-2025.xlsx")

  notes <- extract_notes(wb)

  expected_output <- data.frame(
    note_number = paste0("[note ", 1:11, "]"),
    note_text = c(
      "All figures are rounded to the nearest five. Figures between one and four inclusive have been suppressed to protect against the risk of disclosure of personal information. All percentage figures for a course have been suppressed where values between one and four inclusive have been suppressed. Cells containing suppressed figures are marked up with the shorthand [c].",
      "National Course (National 2 to National 5, Higher, Advanced Higher and Scottish Baccalaureate) statistics relate to information as of 23 October 2025 following the completion of appeals and other post certification procedures. These statistics report overall attainment for whole courses, which may contain multiple forms of assessment including examinations, coursework, and units (internally assessed units enabling learners to demonstrate acquisition of skills).",
      "National 2, National 3 and Skills for Work Courses are a flexible provision. Candidates may complete the courses over more than one academic year. The results are not directly comparable with other courses because of this flexibility.",
      "Attainment information for SQA's Awards, National Certificate and National Progression Award qualifications in 2025 detail the number of successfully certificated entries between 1 August 2024 and 31 July 2025.",
      "Grade D, like grades A to C, is reported on the Scottish Qualifications Certificate as a Course award in its own right. Grade D indicates that the learner has achieved all the National Units for the course at that level (if applicable) and has demonstrated sufficient knowledge to achieve the grade.",
      "With the phased introduction of the Revised National Qualifications, grade D was extended from a notional 45 to 49% to a notional 40 to 49%. No Award was reduced from a notional 0 to 44% to 0 to 39% as a result of this change to grade D. These changes were implemented for National 5 from the 2017 to 2018 academic year, for Higher from the 2018 to 2019 academic year, and for Advanced Higher from the 2019 to 2020 academic year.",
      "A Distinction in The Scottish Baccalaureate requires a grade A in one of the eligible Advanced Higher courses, a further grade A in one other component and a grade B or above in all the remaining components. A Pass is awarded to those who achieve at least a grade C in all mandatory components and who do not meet the criteria for Distinction. Further details on The Scottish Baccalaureate, including eligible courses, can be found on the SQA website.",
      "The stage groups used in the Stage breakdowns table cover third, fourth, fifth, and sixth year school candidates, 'Other School' candidates (which includes first year, second year and adults attending secondary school), Further Education (FE) College, and 'Remaining Candidates' (which covers candidates who are not affiliated to a school or college, for example workplace learners).",
      "Qualifications with no entries in the reporting period are not included.",
      "Refer to the background information document for additional information.",
      "We welcome your feedback on our publications. Should you have any comments on this information release and how to improve it in order to meet your needs please contact us using data.analytics@sqa.org.uk.")
  )

  testthat::expect_equal(notes, expected_output)
})
