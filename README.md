readpubQ
================

## Overview

This `readpubQ` package contains a collection of R functions that read
published statistical tables directly into R, ready for processing. It
contains a function to load the workbook object and further functions to
view contents of thw workbook and extract the notes and tables.

## Background

Qualifications Scotland [publish official statistics and other
information](https://www.sqa.org.uk/sqa/48269.html) on a regular basis.
In line with the [Code of Practice for
Statistics](https://code.statisticsauthority.gov.uk/), a rolling
12-month [publication schedule](https://www.sqa.org.uk/sqa/48513.html)
is available, with an exact date of publication provided at least four
weeks in advance of publication. Further information is [available on
the Qualifications Scotland
website.](https://www.sqa.org.uk/sqa/92537.html)

This code extracts the data contained within the data tables to allow
for analysis by users.

## Limitations

The code will work for Qualifications Scotland statistical publication
series from 2022 onwards.

## R Packages

The following R packages are required to be installed:

- cli
- dplyr
- httr2
- knitr
- openxlsx2
- purrr
- stringr
- tibble
