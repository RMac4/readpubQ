#' View worksheets in workbook
#'
#' Displays an ordered list of the worksheets contained within the workbook.
#'
#' @param wb A workbook object created from [load_workbook()].
#'
#' @returns Nothing is returned, it informs the user of the worksheets contained
#'  in the workbook.
#' @export
#'
#' @examples
#' \dontrun{
#'   # Create workbook object
#'   workbook <- load_workbook("attainment-statistics-2025.xlsx")
#'
#'   # View worksheets contained in workbook
#'   workbook |>
#'     view_contents()
#' }
#'
view_contents <- function(wb) {
  # Get the number of sheets in file
  sheets <- data.frame(sheets = wb$sheet_names)

  cli::cli_alert_info(c(
    "There are ",
    nrow(sheets),
    " worksheets contained in the file:\n",
    paste("-", sheets$sheets, "\n")
  ))
}
