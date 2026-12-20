test_that("query works", {
  skip_if_offline("cdec.water.ca.gov")

  expect_warning(cdec_query("NSL", 100, "E", 2018-10-01, 2018-10-05), NA)
  expect_warning(cdec_query_group("SR1", 2018-10-01, 2018-10-05), NA)
})


test_that("single station result has the expected structure and column types", {
  skip_if_offline("cdec.water.ca.gov")

  station = "NSL"
  duration = "event" # or "E"
  sensor = 100 # electrical conductivity
  start.date = "2023-01-01"
  end.date = "2023-01-15"
  result = cdec_query(station, sensor, duration, start.date, end.date)

  expect_s3_class(result, "tbl_df")
  expect_s3_class(result, "data.frame")

  expect_named(result, c(
    "StationID", "Duration", "SensorNumber", "SensorType",
    "DateTime", "ObsDate", "Value", "DataFlag", "SensorUnits"
  ))

  expect_type(result$StationID, "character")
  expect_type(result$Duration, "character")
  expect_type(result$SensorNumber, "integer")
  expect_type(result$SensorType, "character")
  expect_s3_class(result$DateTime, "POSIXct")
  expect_s3_class(result$ObsDate, "POSIXct")
  expect_type(result$Value, "double")
  expect_type(result$DataFlag, "character")
  expect_type(result$SensorUnits, "character")

  expect_all_true(result$StationID == station)
  expect_all_true(result$SensorNumber == sensor)

})


test_that("multi station result has the expected structure and column types", {
  skip_if_offline("cdec.water.ca.gov")

  stations = c("NSL", "HUN")
  sensors = c(100, 1)
  duration = "hourly"
  start.date = "2023-01-01"
  end.date = "2023-01-05"

  result = cdec_query(stations, sensors, duration, start.date, end.date)

  expect_setequal(result$StationID, stations)
  expect_setequal(result$SensorNumber, sensors)

})


test_that("cdec_query accepts omitted durations", {
  skip_if_offline("cdec.water.ca.gov")

  result <- cdec_query(
    stations = "NSL",
    start.date = "2023-01-01",
    end.date = "2023-01-05"
  )

  expect_named(result, c(
    "StationID", "Duration", "SensorNumber", "SensorType",
    "DateTime", "ObsDate", "Value", "DataFlag", "SensorUnits"
  ))
})


test_that("cdec_query_group returns the documented columns", {
  skip_if_offline()

  result <- cdec_query_group(
    groups = "SR1",
    start.date = "2023-08-01",
    end.date = "2023-08-01"
  )

  expect_named(
    result,
    c("StationID", "Duration", "SensorNumber", "SensorType",
      "DateTime", "ObsDate", "Value", "DataFlag", "SensorUnits")
  )
})


test_that("queries validate required arguments and duration codes", {
  expect_error(
    cdec_query(sensors = 100),
    "No stations provided"
  )
  expect_error(
    cdec_query_group(),
    "No groups provided"
  )
  expect_error(
    cdec_query("NSL", durations = "invalid"),
    "Invalid duration codes detected"
  )
})
