#' Extract notes from workbook
#'
#' Extracts notes contained in the notes worksheet of a Qualifications
#' Scotland statistical publication workbook where available. [view_contents()]
#' function will show if a notes page is contained in the workbook.
#'
#' @param wb A workbook object created from [load_workbook()].
#'
#' @returns Returns a table of notes contained in the workbook.
#' @export
#'
#' @examples
#' \dontrun{
#'   # Create workbook object
#'   workbook <- load_workbook("attainment-statistics-2025.xlsx")
#'
#'   # Extract notes from workbook
#'   notes <- workbook |>
#'     extract_notes()
#' }
#'
extract_notes <- function(wb) {
  notes_check <- stringr::str_detect(string = wb$sheet_names, pattern = "Notes")
  sheet_name <- wb$sheet_names[notes_check]

  if (length(sheet_name) == 0) {
    cli::cli_abort("Could not find a 'Notes' worksheet in this workbook.")
  }

  table_note_check <- openxlsx2::read_xlsx(
    file = wb,
    sheet = sheet_name,
    rows = 2,
    col_names = FALSE) |>
    dplyr::pull(A) |>
    stringr::str_detect(pattern = "This worksheet contains one table")

  notes <- openxlsx2::read_xlsx(
    file = wb,
    sheet = sheet_name,
    start_row = 2 + table_note_check,
    skip_empty_rows = TRUE,
    col_names = TRUE) |>
    janitor::clean_names() |>
    dplyr::filter_out(is.na(note_text)) |>
    tibble::as_tibble()

  cli::cli_alert_info("Publication notes have been extracted.")
  return(notes)
}
