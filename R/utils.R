#' Generate file path
#'
#' Generates a file path to a workbook location and checks if the file exists
#' in that location. It will default to extracting from the Qualifications
#' Scotland website.
#'
#' @param .name A character string containing the workbook file name
#' @param .file_path An optional file path to the location of the workbook.
#'  Default is NULL, which will use the website file location.
#'
#' @returns Returns a file path of the workbook location.
#' @noRd
.generate_path <- function(.name, .file_path = NULL) {
  # If no path provided, use the web path.
  path <- file.path(
    if (is.null(.file_path)) "https://www.sqa.org.uk/sqa/files_ccc" else .file_path,
    .name
  )

  # Check file exists on web or in provided path
  file_exists <- if (startsWith(path, prefix = "https")) {
    !httr2::request(path) |>
      httr2::req_perform() |>
      httr2::resp_is_error()
  } else {
    file.exists(path)
  }

  # If file exists generate the file path otherwise abort
  if (file_exists == TRUE) {
    invisible(path)
  } else {
    cli::cli_abort(
      c("File can't be found, please check the information provided.",
        if (!is.null(.file_path)) c("i" = paste0('\nFile path: "', .file_path, '"')),
        "i" = paste0('\nFile name: "', .name, '"'))
    )
  }
}
