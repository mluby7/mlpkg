#' Count missing values in each column
#'
#' @param data A data frame.
#' @return A named numeric vector: the number of `NA` values in each column.
#' @export
#' @examples
#' count_missing(imdb)
count_missing <- function(data) {
  if (!is.data.frame(data)) {
    stop("`data` must be a data frame.", call. = FALSE)
  }
  colSums(is.na(data))
}

