# readpubQ 0.1.0 (2026-06-02)

This is the first packaging of the functions required to read Qualifications Scotland statistical publication workbooks into the R environment.

## New features

* `load_workbook()` loads a Qualifications Scotland statistical publication workbook into the R environment as an openxlsx2 workbook object.

* `view_contents()` informs the user of the worksheets contained within a loaded workbook.

* `extract_notes()` extract the notes from the 'Notes' worksheet within a loaded workbook.

* `extract_tables()` extract the table data contained from the worksheets within a loaded workbook. This will not extract information from the 'Contents' and 'Notes' worksheets.

## Breaking changes

* None

## Bug fixes

* None
