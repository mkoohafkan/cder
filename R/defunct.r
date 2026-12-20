#' @title Defunct functions in package \pkg{cder}.
#' @description The functions listed below are defunct.
#'   Alternative functions with similar functionality are mentioned.
#'   Help pages for deprecated functions are available at
#'   \code{help("cder-defunct")}.
#' @name Defunct
#' @aliases cder-defunct
#' @keywords internal
NULL

#' @rdname Defunct
#' @section \code{cder_query}:
#' For \code{cder_query}, use \code{\link{cdec_query}}.
#'
#' @export
cder_query = function(stations, sensors, durations, start.date, end.date) {
  .Defunct("cdec_query")
}
