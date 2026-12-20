# cder coverage - 74.49%

| File | Lines | Covered | Coverage |
| --- | ---: | ---: | ---: |
| [R/deprecated.r](#rdeprecatedr) | 2 | 0 | 0.00% |
| [R/list.r](#rlistr) | 6 | 4 | 66.67% |
| [R/query.r](#rqueryr) | 88 | 67 | 76.14% |
| Total | 96 | 71 | 73.96% |

## R/deprecated.r

| Line | Coverage | Source |
| ---: | :--- | :--- |
| 1 |  | *`#' @title Deprecated functions in package \pkg{cder}.`* |
| 2 |  | *`#' @description The functions listed below are deprecated. Alternative `* |
| 3 |  | *`#'   functions with similar`* |
| 4 |  | *`#'   functionality are mentioned. Help pages for deprecated functions are`* |
| 5 |  | *`#'   available at \code{help("cder-deprecated")}.`* |
| 6 |  | *`#' @name Deprecated`* |
| 7 |  | *`#' @aliases cder-deprecated`* |
| 8 |  | *`#' @keywords internal`* |
| 9 |  | `NULL` |
| 10 |  |  |
| 11 |  | *`#' @rdname Deprecated`* |
| 12 |  | *`#' @section \code{cder_query}:`* |
| 13 |  | *`#' For \code{cder_query}, use \code{\link{cdec_query}}.`* |
| 14 |  | *`#'`* |
| 15 |  | *`#' @export`* |
| 16 |  | `cder_query = function(stations, sensors, durations, start.date, end.date) {` |
| **17** | **!** | **`.Deprecated("cdec_query")`** |
| **18** | **!** | **`cdec_query(stations, sensors, durations, start.date, end.date)`** |
| 19 |  | `}` |

## R/list.r

| Line | Coverage | Source |
| ---: | :--- | :--- |
| 1 |  | `sensor_url = "https://cdec.water.ca.gov/reportapp/javareports?name=SensList"` |
| 2 |  | `groups_url = "https://cdec.water.ca.gov/dynamicapp/queryGroup?s=&get_list=y"` |
| 3 |  | `flags_url = "https://cdec.water.ca.gov/reportapp/javareports?name=FlagList"` |
| 4 |  | `stations_url = "https://cdec.water.ca.gov/dynamicapp/staSearch"` |
| 5 |  | `map_url = "https://ferix.water.ca.gov/webgisslm/?appid=cdecstation"` |
| 6 |  | `meta_url = "https://cdec.water.ca.gov/dynamicapp/staMeta"` |
| 7 |  |  |
| 8 |  | *`#' CDEC Station Metadata`* |
| 9 |  | *`#'`* |
| 10 |  | *`#' Open the Metadata page for a station.`* |
| 11 |  | *`#' @param station The three-letter station code.`* |
| 12 |  | *``#' @param ... Additional arguments to pass to `browseURL`.``* |
| 13 |  | *`#'`* |
| 14 |  | *`#' @importFrom glue glue`* |
| 15 |  | *`#' @export`* |
| 16 |  | `cdec_meta = function(station, ...) {` |
| 17 | 1x | `browseURL(url = glue("{meta_url}?station_id={station}"), ...)` |
| 18 |  | `}` |
| 19 |  |  |
| 20 |  | *`#' CDEC Sensor Information`* |
| 21 |  | *`#'`* |
| 22 |  | *`#' Open the Sensor listing page.`* |
| 23 |  | *``#' @param ... Additional arguments to pass to `browseURL`.``* |
| 24 |  | *`#'`* |
| 25 |  | *`#' @export`* |
| 26 |  | `cdec_sensors = function(...) {` |
| **27** | **!** | **`browseURL(url = sensor_url, ...)`** |
| 28 |  | `}` |
| 29 |  |  |
| 30 |  | *`#' CDEC Data Flag Information`* |
| 31 |  | *`#'`* |
| 32 |  | *`#' Open the data flag listing page.`* |
| 33 |  | *``#' @param ... Additional arguments to pass to `browseURL`.``* |
| 34 |  | *`#'`* |
| 35 |  | *`#' @export`* |
| 36 |  | `cdec_data_flags = function(...) {` |
| **37** | **!** | **`browseURL(url = flags_url, ...)`** |
| 38 |  | `}` |
| 39 |  |  |
| 40 |  | *`#' CDEC Search Pages`* |
| 41 |  | *`#' Open the CDEC station/group search page or map interface.`* |
| 42 |  | *`#' @name cdec-search`* |
| 43 |  | `NULL` |
| 44 |  |  |
| 45 |  | *`#' @describeIn cdec-search CDEC Group search page.`* |
| 46 |  | *`#' @inheritParams cdec_meta`* |
| 47 |  | *`#' @importFrom utils browseURL`* |
| 48 |  | *`#' @export`* |
| 49 |  | `cdec_search_groups = function(...) {` |
| 50 | 1x | `browseURL(url = groups_url, ...)` |
| 51 |  | `}` |
| 52 |  |  |
| 53 |  | *`#' @describeIn cdec-search CDEC Station search page.`* |
| 54 |  | *`#' @export`* |
| 55 |  | `cdec_search_stations = function(...) {` |
| 56 | 1x | `browseURL(url = stations_url, ...)` |
| 57 |  | `}` |
| 58 |  |  |
| 59 |  | *`#' @describeIn cdec-search CDEC Map locator page.`* |
| 60 |  | *`#' @export`* |
| 61 |  | `cdec_map = function(...) {` |
| 62 | 1x | `browseURL(url = map_url, ...)` |
| 63 |  | `}` |

## R/query.r

| Line | Coverage | Source |
| ---: | :--- | :--- |
| 1 |  | `cdec.tz = "US/Pacific"` |
| 2 |  | `valid.durations = c("E", "H", "D", "M")` |
| 3 |  |  |
| 4 |  | `single_query_url = "https://cdec.water.ca.gov/dynamicapp/req/CSVDataServlet"` |
| 5 |  | `group_query_url = "http://cdec.water.ca.gov/dynamicapp/req/CSVGroupServlet"` |
| 6 |  |  |
| 7 |  | *`#' @importFrom readr problems`* |
| 8 |  | *`#' @export`* |
| 9 |  | `readr::problems` |
| 10 |  |  |
| 11 |  |  |
| 12 |  | *`#' Query CDEC`* |
| 13 |  | *`#'`* |
| 14 |  | *`#' Query data from the CDEC web services.`* |
| 15 |  | *`#'`* |
| 16 |  | *`#' @param stations A vector of station codes.`* |
| 17 |  | *`#' @param sensors A vector of sensor numbers.`* |
| 18 |  | *`#' @param durations A vector of durations. Possible duration codes are`* |
| 19 |  | *``#'   `"E"` (event), `"H"` (hourly), `"D"` (daily), and `"M"` (monthly).``* |
| 20 |  | *`#' @param start.date The start date of the query.`* |
| 21 |  | *`#' @param end.date The end date of the query.`* |
| 22 |  | *`#' @param ... Not used.`* |
| 23 |  | *`#' @return A tibble.`* |
| 24 |  | *`#'`* |
| 25 |  | *`#' @details Note that CDEC timestamps are in Pacific Time and`* |
| 26 |  | *`#'   Daylight Savings adjustments are reflected. In R, this is`* |
| 27 |  | *`#'   equivalent to the timezone "US/Pacific".`* |
| 28 |  | *`#'`* |
| 29 |  | *`#' @examples`* |
| 30 |  | *`#' if(interactive()){`* |
| 31 |  | *`#'   cdec_query("NSL", 100, "E", Sys.Date() - 5, Sys.Date())`* |
| 32 |  | *`#' }`* |
| 33 |  | *`#'`* |
| 34 |  | *`#' @importFrom dplyr rename`* |
| 35 |  | *`#' @importFrom stringr str_c str_to_upper str_sub`* |
| 36 |  | *`#' @importFrom lubridate as_date`* |
| 37 |  | *`#' @importFrom glue glue`* |
| 38 |  | *`#' @export`* |
| 39 |  | `cdec_query = function(stations, sensors, durations, start.date, end.date, ...) {` |
| 40 | 3x | `if (missing(stations)) {` |
| **41** | **!** | **`stop("No stations provided.", call. = FALSE)`** |
| 42 |  | `} else {` |
| 43 | 3x | `station.comp = glue("Stations={str_c(str_to_upper(stations), collapse = '%2C')}")` |
| 44 |  | `}` |
| 45 | 3x | `if (missing(sensors)) {` |
| **46** | **!** | **`sensor.comp = ""`** |
| 47 |  | `} else {` |
| 48 | 3x | `sensor.comp = glue("&SensorNums={str_c(sensors, collapse = '%2C')}")` |
| 49 |  | `}` |
| 50 | 3x | `if (missing(durations)) {` |
| **51** | **!** | **`duration.comp = ""`** |
| 52 |  | `} else {` |
| 53 | 3x | `durations = str_to_upper(str_sub(durations, 1, 1))` |
| 54 | 3x | `if (!all(durations %in% valid.durations)) {` |
| **55** | **!** | **`stop("Invalid duration codes detected: ",`** |
| **56** | **!** | **`paste(setdiff(durations, valid.durations), collapse = ", "))`** |
| 57 |  | `}` |
| 58 | 3x | `duration.comp = glue("&dur_code={str_c(durations, collapse = '%2C')}")` |
| 59 |  | `}` |
| 60 | 3x | `if (missing(start.date)) {` |
| **61** | **!** | **`start.comp = ""`** |
| 62 |  | `} else {` |
| 63 | 3x | `start.date = as_date(start.date)` |
| 64 | 3x | `start.comp = glue("&Start={start.date}")` |
| 65 |  | `}` |
| 66 | 3x | `if (missing(end.date)) {` |
| **67** | **!** | **`end.comp = ""`** |
| 68 |  | `} else {` |
| 69 | 3x | `end.date = as_date(end.date)` |
| 70 | 3x | `end.comp = glue("&End={end.date}")` |
| 71 |  | `}` |
| 72 |  | *`# query`* |
| 73 | 3x | `result = basic_query(` |
| 74 | 3x | `glue("{single_query_url}?",` |
| 75 | 3x | `"{station.comp}", "{sensor.comp}", "{duration.comp}",` |
| 76 | 3x | `"{start.comp}", "{end.comp}"),` |
| 77 | 3x | `station.spec` |
| 78 |  | `)` |
| 79 | 3x | `rename(result,` |
| 80 | 3x | `StationID = "STATION_ID",` |
| 81 | 3x | `DateTime = "DATE TIME",` |
| 82 | 3x | `SensorType = "SENSOR_TYPE",` |
| 83 | 3x | `Value = "VALUE",` |
| 84 | 3x | `DataFlag = "DATA_FLAG",` |
| 85 | 3x | `SensorUnits = "UNITS",` |
| 86 | 3x | `SensorNumber = "SENSOR_NUMBER",` |
| 87 | 3x | `Duration = "DURATION",` |
| 88 | 3x | `ObsDate = "OBS DATE"` |
| 89 |  | `)` |
| 90 |  | `}` |
| 91 |  |  |
| 92 |  | *`#' Query CDEC Group`* |
| 93 |  | *`#'`* |
| 94 |  | *`#' Query group data from the CDEC web services.`* |
| 95 |  | *`#'`* |
| 96 |  | *`#' @param groups A vector of group codes.`* |
| 97 |  | *`#' @inheritParams cdec_query`* |
| 98 |  | *`#' @return A tibble.`* |
| 99 |  | *`#'`* |
| 100 |  | *`#' @details Note that CDEC timestamps are in Pacific Time and`* |
| 101 |  | *`#'   Daylight Savings adjustments are reflected. In R, this is`* |
| 102 |  | *`#'   equivalent to the timezone "US/Pacific".`* |
| 103 |  | *`#'`* |
| 104 |  | *`#' @examples`* |
| 105 |  | *`#' if(interactive()){`* |
| 106 |  | *`#'   cdec_query_group("SR1", Sys.Date() - 5, Sys.Date())`* |
| 107 |  | *`#' }`* |
| 108 |  | *`#'`* |
| 109 |  | *`#' @importFrom dplyr rename`* |
| 110 |  | *`#' @importFrom stringr str_c str_to_upper str_sub`* |
| 111 |  | *`#' @importFrom lubridate as_date`* |
| 112 |  | *`#' @importFrom glue glue`* |
| 113 |  | *`#' @export`* |
| 114 |  | `cdec_query_group = function(groups, start.date, end.date, ...) {` |
| 115 | 1x | `if (missing(groups)) {` |
| **116** | **!** | **`stop("No groups provided.", call. = FALSE)`** |
| 117 |  | `} else {` |
| 118 | 1x | `group.comp = glue("GroupIds={str_c(str_to_upper(groups), collapse = '%2C')}")` |
| 119 |  | `}` |
| 120 | 1x | `if (missing(start.date)) {` |
| **121** | **!** | **`start.comp = ""`** |
| 122 |  | `} else {` |
| 123 | 1x | `start.date = as_date(start.date)` |
| 124 | 1x | `start.comp = glue("&Start={start.date}")` |
| 125 |  | `}` |
| 126 | 1x | `if (missing(end.date)) {` |
| **127** | **!** | **`end.comp = ""`** |
| 128 |  | `} else {` |
| 129 | 1x | `end.date = as_date(end.date)` |
| 130 | 1x | `end.comp = glue("&End={end.date}")` |
| 131 |  | `}` |
| 132 |  | *`# query`* |
| 133 | 1x | `result = basic_query(` |
| 134 | 1x | `glue("{group_query_url}?",` |
| 135 | 1x | `"{group.comp}", "{start.comp}", "{end.comp}"),` |
| 136 | 1x | `group.spec` |
| 137 |  | `)` |
| 138 | 1x | `rename(result,` |
| 139 | 1x | `StationID = "STATION_ID",` |
| 140 | 1x | `DateTime = "ACTUAL_DATE",` |
| 141 | 1x | `SensorType = "SENSOR_TYPE",` |
| 142 | 1x | `Value = "VALUE",` |
| 143 | 1x | `DataFlag = "DATA_FLAG",` |
| 144 | 1x | `SensorUnits = "UNITS",` |
| 145 | 1x | `SensorNumber = "SENSOR_NUM",` |
| 146 | 1x | `Duration = "DUR_CODE",` |
| 147 | 1x | `ObsDate = "OBS_DATE"` |
| 148 |  | `)` |
| 149 |  | `}` |
| 150 |  |  |
| 151 |  | *`#' Basic Query`* |
| 152 |  | *`#'`* |
| 153 |  | *`#' Helper function for CDEC query handling.`* |
| 154 |  | *`#'`* |
| 155 |  | *`#' @param url The query URL.`* |
| 156 |  | *`#' @return A dataframe.`* |
| 157 |  | *`#'`* |
| 158 |  | *`#' @importFrom curl curl_fetch_memory parse_headers`* |
| 159 |  | *`#' @importFrom readr locale read_csv problems`* |
| 160 |  | *`#' @importFrom stringr str_split`* |
| 161 |  | *`#' @keywords internal`* |
| 162 |  | `basic_query = function(url, col.spec) {` |
| 163 | 4x | `result = curl_fetch_memory(url, handle = cder_handle())` |
| 164 | 4x | `if (result$status_code != 200L)` |
| **165** | **!** | **`stop("CDEC query failed with status ",`** |
| **166** | **!** | **`parse_headers(result$headers)[1], "\n",`** |
| **167** | **!** | **`parse(text = rawToChar(result$content)), "\n",`** |
| **168** | **!** | **`"URL request: ", result$url,`** |
| **169** | **!** | **`call. = FALSE)`** |
| 170 | 4x | `value = rawToChar(result$content)` |
| 171 | 4x | `Encoding(value) = "UTF-8"` |
| 172 | 4x | `res = withCallingHandlers(` |
| 173 | 4x | `read_csv(I(value), locale = locale(tz = cdec.tz),` |
| 174 | 4x | `na = "---", col_types = col.spec),` |
| 175 | 4x | `warning = function(w)` |
| 176 | 4x | `if (inherits(w, "vroom_parse_issue"))` |
| 177 | 4x | `invokeRestart("muffleWarning")` |
| 178 |  | `)` |
| 179 | 4x | `if (nrow(problems(res)) > 0L) {` |
| **180** | **!** | **`problem_tf = tempfile(fileext = ".csv")`** |
| **181** | **!** | **`problem_rows = str_split(value, "\r\n",`** |
| **182** | **!** | **`simplify = TRUE)[c(1, problems(res)$row)]`** |
| **183** | **!** | **`writeLines(problem_rows, problem_tf)`** |
| **184** | **!** | **`warning("Parsing problems detected. Output written to ",`** |
| **185** | **!** | **`problem_tf, call. = FALSE)`** |
| 186 |  | `}` |
| 187 | 4x | `res` |
| 188 |  | `}` |
| 189 |  |  |
| 190 |  | *`#' cder curl handle`* |
| 191 |  | *`#'`* |
| 192 |  | *`#' Get the handle for curl URL handling in cder.`* |
| 193 |  | *`#'`* |
| 194 |  | *`#' @importFrom curl new_handle handle_setopt handle_setheaders`* |
| 195 |  | *`#' @keywords internal`* |
| 196 |  | `cder_handle = function() {` |
| 197 | 4x | `h = new_handle()` |
| 198 | 4x | `handle_setopt(h, connecttimeout = getOption("cder.timeout"))` |
| 199 | 4x | `handle_setheaders(h, Accept = "application/json")` |
| 200 | 4x | `h` |
| 201 |  | `}` |
| 202 |  |  |
| 203 |  | *`#' Column specification for station data queries.`* |
| 204 |  | *`#'`* |
| 205 |  | *`#' @importFrom readr cols col_character col_integer col_datetime col_double`* |
| 206 |  | *`#' @keywords internal`* |
| 207 |  | `station.spec = cols(` |
| 208 |  | `STATION_ID = col_character(), DURATION = col_character(),` |
| 209 |  | `SENSOR_NUMBER = col_integer(), SENSOR_TYPE = col_character(),` |
| 210 |  | ```DATE TIME` = col_datetime(), `OBS DATE` = col_datetime(),`` |
| 211 |  | `VALUE = col_double(), DATA_FLAG = col_character(),` |
| 212 |  | `UNITS = col_character())` |
| 213 |  |  |
| 214 |  | *`#' Column specification for group data queries.`* |
| 215 |  | *`#'`* |
| 216 |  | *`#' @importFrom readr cols col_character col_integer col_datetime col_double`* |
| 217 |  | *`#' @keywords internal`* |
| 218 |  | `group.spec = cols(` |
| 219 |  | `STATION_ID = col_character(), DUR_CODE = col_character(),` |
| 220 |  | `SENSOR_NUM = col_integer(), SENSOR_TYPE = col_character(),` |
| 221 |  | `ACTUAL_DATE = col_datetime(), OBS_DATE = col_datetime(),` |
| 222 |  | `VALUE = col_double(), DATA_FLAG = col_character(),` |
| 223 |  | `UNITS = col_character()` |
| 224 |  | `)` |
