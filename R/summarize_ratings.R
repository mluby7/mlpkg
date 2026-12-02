#' Summarize IMDB ratings by genre
#'
#' Returns summary statistics (mean, median, min, max) of IMDB ratings
#' for each genre in the dataset. Movies with multiple genres are counted
#' in each genre separately.
#'
#' @param data A data frame containing at least `Genre` and `IMDB_Rating` columns.
#' @return A data frame with columns: Genre, Mean, Median, Min, Max, Count.
#' @export
#' @examples
#' summarize_ratings(imdb)
summarize_ratings <- function(data) {
  if (!is.data.frame(data)) {
    stop("`data` must be a data frame.", call. = FALSE)
  }

  if (!all(c("Genre", "IMDB_Rating") %in% names(data))) {
    stop("`data` must contain 'Genre' and 'IMDB_Rating' columns.", call. = FALSE)
  }

  # Split genres and create a long format
  genre_list <- strsplit(data$Genre, ", ")
  genres <- unlist(genre_list)
  ratings <- rep(data$IMDB_Rating, sapply(genre_list, length))

  # Get unique genres
  unique_genres <- unique(genres)

  # Calculate statistics for each genre
  results <- data.frame(
    Genre = character(),
    Mean = numeric(),
    Median = numeric(),
    Min = numeric(),
    Max = numeric(),
    Count = integer(),
    stringsAsFactors = FALSE
  )

  for (g in unique_genres) {
    genre_ratings <- ratings[genres == g]
    results <- rbind(results, data.frame(
      Genre = g,
      Mean = round(mean(genre_ratings, na.rm = TRUE), 2),
      Median = stats::median(genre_ratings, na.rm = TRUE),
      Min = min(genre_ratings, na.rm = TRUE),
      Max = max(genre_ratings, na.rm = TRUE),
      Count = length(genre_ratings),
      stringsAsFactors = FALSE
    ))
  }

  # Sort by mean rating descending
  results[order(-results$Mean), ]
}

