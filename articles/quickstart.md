# Quick Start with CDER

The R package `cder` provides a simple interface to the CDEC Webservice.
Getting CDEC data with `cder` is easy, just pass a station code to
[`cdec_query()`](https://hydroecology.net/cder/reference/cdec_query.md):

``` r

# get data for CDEC station NSL
cdec_query("NSL")
```

The CDEC web service uses some default values for the duration code,
sensor number, and start/end dates. However, these default values vary
from station to station, and sometimes a station will return no data by
default. It’s generally a good idea to specify these yourself:

``` r

station = "NSL"
duration = "event" # or "E"
sensor = 100 # electrical conductivity
start.date = "2023-01-01"
end.date = "2023-01-05"

cdec_query(station, sensor, duration, start.date, end.date)
#> # A tibble: 385 × 9
#>    StationID Duration SensorNumber SensorType DateTime           
#>    <chr>     <chr>           <int> <chr>      <dttm>             
#>  1 NSL       E                 100 EL COND    2023-01-01 00:00:00
#>  2 NSL       E                 100 EL COND    2023-01-01 00:15:00
#>  3 NSL       E                 100 EL COND    2023-01-01 00:30:00
#>  4 NSL       E                 100 EL COND    2023-01-01 00:45:00
#>  5 NSL       E                 100 EL COND    2023-01-01 01:00:00
#>  6 NSL       E                 100 EL COND    2023-01-01 01:15:00
#>  7 NSL       E                 100 EL COND    2023-01-01 01:30:00
#>  8 NSL       E                 100 EL COND    2023-01-01 01:45:00
#>  9 NSL       E                 100 EL COND    2023-01-01 02:00:00
#> 10 NSL       E                 100 EL COND    2023-01-01 02:15:00
#> # ℹ 375 more rows
#> # ℹ 4 more variables: ObsDate <dttm>, Value <dbl>, DataFlag <chr>,
#> #   SensorUnits <chr>
```

The web service supports multiple stations and sensors:

``` r

# get data for CDEC stations NSL and HUN
stations = c("NSL", "HUN")
# get electrical conductivity and stage
sensors = c(100, 1)
start.date = "2023-01-01"
end.date = "2023-01-05"

cdec_query(stations, sensors, "hourly", start.date, end.date)
#> # A tibble: 388 × 9
#>    StationID Duration SensorNumber SensorType DateTime           
#>    <chr>     <chr>           <int> <chr>      <dttm>             
#>  1 NSL       H                 100 EL COND    2023-01-01 00:00:00
#>  2 NSL       H                 100 EL COND    2023-01-01 01:00:00
#>  3 NSL       H                 100 EL COND    2023-01-01 02:00:00
#>  4 NSL       H                 100 EL COND    2023-01-01 03:00:00
#>  5 NSL       H                 100 EL COND    2023-01-01 04:00:00
#>  6 NSL       H                 100 EL COND    2023-01-01 05:00:00
#>  7 NSL       H                 100 EL COND    2023-01-01 06:00:00
#>  8 NSL       H                 100 EL COND    2023-01-01 07:00:00
#>  9 NSL       H                 100 EL COND    2023-01-01 08:00:00
#> 10 NSL       H                 100 EL COND    2023-01-01 09:00:00
#> # ℹ 378 more rows
#> # ℹ 4 more variables: ObsDate <dttm>, Value <dbl>, DataFlag <chr>,
#> #   SensorUnits <chr>
```

Certain CDEC stations may store non-numeric data flags in the Value
column instead of in the DataFlag column, resulting in parsing issues.
For example, flow data at SGN (Sugar Creek near Callahan) will sometimes
use the codes “ART” and “BRT” to signify discharge at stages above or
below the available rating table. `cder` reexports
[`readr::problems()`](https://readr.tidyverse.org/reference/problems.html)
to allow you to view these parsing problems, and additionally writes the
problematic rows to a temporary file to facilitate further
investigation.

``` r

sgn = cdec_query('SGN', 20, start.date = "2022-07-02",
  end.date = "2022-07-03")
#> Warning: Parsing problems detected. Output written to
#> C:\Users\micha\AppData\Local\Temp\RtmpWYfpgV\file69a850c3640f.csv
problems(sgn)
#> # A tibble: 1 × 5
#>     row   col expected actual file                                              
#>   <int> <int> <chr>    <chr>  <chr>                                             
#> 1    26     7 a double BRT    C:/Users/micha/AppData/Local/Temp/RtmpWYfpgV/vroo…
```

That’s it! The CDEC Webservice currently does not support querying
station metadata. To browse station data, use the [Station Search
tool](https://cdec.water.ca.gov/dynamicapp/staSearch) or [Locator
Map](https://ferix.water.ca.gov/webgisslm/?appid=cdecstation). These
URLs can also be accessed by calling
[`cdec_search_stations()`](https://hydroecology.net/cder/reference/cdec-search.md)
and
[`cdec_map()`](https://hydroecology.net/cder/reference/cdec-search.md),
respectively. See
[`help("cdec-search")`](https://hydroecology.net/cder/reference/cdec-search.md)
for more information.To access the metadata page for a particular
station, use
[`cdec_meta()`](https://hydroecology.net/cder/reference/cdec_meta.md).
