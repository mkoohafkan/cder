# Changelog

## cder 0.4

- Update URL for station group search.
- Improved messaging when parse errors are encountered.
- Old function names are now defunct.

## cder 0.3-1

CRAN release: 2023-02-22

- This patch version fixes an issue in package tests that cause CRAN
  checks to occasionally fail.

## cder 0.3-0

CRAN release: 2023-02-12

### Minor changes

- `cder` now reexports
  [`readr::problems()`](https://readr.tidyverse.org/reference/problems.html)
  so that users can review parsing issues without loading `readr`.
- `cder` now writes the unparsed lines to a tempfile when problems are
  encountered so that the user can review and reprocess using an
  alternate approach if needed.

## cder 0.2-2

CRAN release: 2020-01-24

### Bug Fixes

CDEC actually accounts for daylight savings time as documented in
<https://info.water.ca.gov/misc/sql_dates.html>. The correct timezone
timezone “US/Pacific” is now used.

## cder 0.2-1

CRAN release: 2020-01-13

### Bug Fixes

The CDEC timezone was incorrectly specified as “Etc/GMT-8”. The correct
timezone “Etc/GMT+8” is now used.

## cder 0.2-0

CRAN release: 2019-08-07

### Backend Changes

The CDEC Web Services underwent changes over the period of August 2-7
which modified the data output format. Functions in this package were
updated to accomodate this new format.

### Minor Changes

Some functions were renamed and arguments were added to support drop-in
replacement of cder for the now-removed package ‘CDECRetrieve’. Old
function names have been soft-deprecated.

### New functions

New functions `cdec_search_*()` were added to support the exploration of
metadata on CDEC. These are largely just wrappers around
[`browseURL()`](https://rdrr.io/r/utils/browseURL.html), since the CDEC
web services do not currently support metadata searches.
