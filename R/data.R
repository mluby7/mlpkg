#' IMDB top 1000 movies
#'
#' The 1000 highest-rated movies on IMDB, with their ratings, genre,
#' director, main cast and box-office earnings.
#'
#' @format A data frame with 1000 rows and 16 columns:
#' \describe{
#'   \item{Poster_Link}{Link to the movie poster image on IMDB.}
#'   \item{Series_Title}{Movie title.}
#'   \item{Released_Year}{Year of release, 1920 to 2020, stored as text
#'     (one movie has "PG" instead of a year).}
#'   \item{Certificate}{Age rating (for example "A", "UA", "U"). Empty ("")
#'     for 101 movies.}
#'   \item{Runtime}{Length of the movie, as text (for example "142 min").}
#'   \item{Genre}{One or more genres, separated by commas.}
#'   \item{IMDB_Rating}{Average IMDB user rating, from 7.6 to 9.3.}
#'   \item{Overview}{A short summary of the plot.}
#'   \item{Meta_score}{Critics' score on Metacritic, from 28 to 100. `NA`
#'     for 157 movies.}
#'   \item{Director}{Name of the director.}
#'   \item{Star1,Star2,Star3,Star4}{Names of the four main actors.}
#'   \item{No_of_Votes}{Number of IMDB users who rated the movie.}
#'   \item{Gross}{US box-office earnings in dollars, as text with commas
#'     (for example "28,341,469"). Empty ("") for 169 movies.}
#' }
#' @source Kaggle, "IMDB Movies Dataset" (Top 1000 movies and TV shows),
#'   <https://www.kaggle.com/datasets/harshitshankhdhar/imdb-dataset-of-top-1000-movies-and-tv-shows>
"imdb"

