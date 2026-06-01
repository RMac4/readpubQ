#' Extract table data from workbook
#'
#' Extracts table data contained in the table worksheets of a Qualifications
#' Scotland statistical publication workbook. It will not extract data from the
#' 'Contents' or 'Notes' worksheets.
#'
#' @param wb A workbook object created from [load_workbook()].
#' @param raw A logical value indicating if the tables should be unmodified or
#'  modified to replace shorthand, percentage symbols and commas and convert to
#'  numeric. Default is FALSE, so tables will be modified. Note that decimal
#'  places for numerical values stored as strings can appear unusual in the
#'  unmodified output.
#'
#' @returns Returns the table data contained in the workbook.
#' @export
#'
#' @examples
#' \dontrun{
#'   # Create workbook object
#'   workbook <- load_workbook("attainment-statistics-2025.xlsx")
#'
#'   # Extract table data from workbook
#'   tables <- workbook |>
#'     extract_tables()
#' }
#'
extract_tables <- function(wb, raw = FALSE) {
  # Get start row
  ## Look at cell A2 in first data table sheet for specific text used for number of tables note to identify start of data table
  sheet_notes <- openxlsx2::read_xlsx(
    file = wb,
    sheet = 3,
    rows = 2:5,
    cols = 1,
    col_names = FALSE
  )

  start_row <- 2 + stringr::str_which(sheet_notes$A, pattern = "shorthand")

  # List of data sheets
  sheets <- data.frame(sheets = wb$sheet_names) |>
    dplyr::filter(!sheets %in% c("Contents", "Notes"))

  # Read all tables into a list
  ## Set name for each element of list to associated table number
  tables_raw <- purrr::map(
    .x = sheets$sheets,
    .f = ~ openxlsx2::read_xlsx(
      file = wb,
      sheet = .x,
      start_row = start_row) |>
      janitor::clean_names() |>
      {\(x) dplyr::filter_out(x, .data[[names(x)[1]]] == "Return to contents.")}() |>
      tibble::as_tibble()
    )

  if (!raw) {
    # Replace shorthand and convert to number
    ## Flag any columns with a percentage symbol so these can be altered
    percent_flag <- purrr::map(
      .x = 1:length(tables_raw),
      .f = ~ tables_raw[[.x]] |>
        dplyr::summarise_all(~ any(grepl("%", .))) |>
        dplyr::select(dplyr::where(~ . == TRUE)) |>
        colnames()
    )

    ## Replace suppressed values with -1, not applicable with -2 and low with -3
    ## If percentage symbol is present, remove and values should be divided by 100
    tables <- purrr::map(
      .x = 1:length(tables_raw),
      .f = ~ tables_raw[[.x]] |>
        dplyr::mutate(
          ### Replace shorthand and remove commas and percentage symbols
          ### Convert character number columns to numeric values
          dplyr::across(
            !dplyr::matches(
              c("Subject", "Level", "Qualification", "^Year", "Component_[0-9]_Name",
                "Category", "Arrangements", "Centre_Type", "Education_Authority",
                "Sex", "SIMD_Quintile", "SIMD_Decile", "Age_Category",
                "Urban_Rural_Classification", "Ethnicity", "Characteristic",
                "National_[2-5]_(Title|Subject)",
                "[Higher|Advanced_Higher]_(Title|Subject)",
                "[National_5|Higher]_Grade")
            ),
            ~ stringr::str_replace_all(string = .x,
                                       pattern = "\\[c\\]",
                                       replacement = "-1") |>
              stringr::str_replace_all(pattern = "\\[z\\]",
                                       replacement = "-2") |>
              stringr::str_replace_all(pattern = "\\[low\\]",
                                       replacement = "-3") |>
              stringr::str_remove_all(pattern = "%") |>
              stringr::str_remove_all(pattern = ",") |>
              as.numeric()
          ),
          ### Change percentages to their decimal value
          dplyr::across(
            dplyr::matches(percent_flag[[.x]]),
            ~ifelse(test = . < 0,
                    yes = .,
                    no = . / 100)
          )
        )
    ) |>
      setNames(sheets |> dplyr::pull(sheets))
  } else {
    tables <- tables_raw |>
      setNames(sheets |> dplyr::pull(sheets))
  }

  ## Text to notify user that table data has been extracted and, where applicable, shorthand values have been replaced
  cli::cli_alert_info(
    c("Table data has been extracted.\n",
      if (!raw) {
        c("\nShorthand has been replaced as follows:",
          "\n- [c] with -1 (suppressed)",
          "\n- [z] with -2 (not applicable)",
          "\n- [low] with -3\n")
      }
    )
  )

  return(tables)
}
