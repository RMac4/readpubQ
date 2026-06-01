#' Load workbook
#'
#' Generates and verifies the file path before loading the specified workbook.
#'
#' @param name A character string containing the workbook file name
#' @param file_path An optional file path to the location of the workbook.
#'  Default is NULL, which will use the website file location.
#'
#' @returns Returns a workbook object to allow extraction of data.
#' @export
#'
#' @examples
#' \dontrun{
#'   workbook <- load_workbook("attainment-statistics-2025.xlsx")
#' }
#'
load_workbook <- function(name, file_path = NULL) {
  path <- .generate_path(.name = name, .file_path = file_path)

  # Load file as a workbook object
  openxlsx2::wb_load(file = path)
}
