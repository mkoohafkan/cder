# Query CDEC

Query data from the CDEC web services.

## Usage

``` r
cdec_query(stations, sensors, durations, start.date, end.date, ...)
```

## Arguments

- stations:

  A vector of station codes.

- sensors:

  A vector of sensor numbers.

- durations:

  A vector of durations. Possible duration codes are `"E"` (event),
  `"H"` (hourly), `"D"` (daily), and `"M"` (monthly).

- start.date:

  The start date of the query.

- end.date:

  The end date of the query.

- ...:

  Not used.

## Value

A tibble.

## Details

Note that CDEC timestamps are in Pacific Time and Daylight Savings
adjustments are reflected. In R, this is equivalent to the timezone
"US/Pacific".

## Examples

``` r
if(interactive()){
  cdec_query("NSL", 100, "E", Sys.Date() - 5, Sys.Date())
}
```
