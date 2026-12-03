
# mlpkg

Tools for analyzing movie data, including IMDB ratings summaries.

## Installation

You can install mlpkg from GitHub with:

``` r
install.packages("pak")
pak::pak("meganluby/mlpkg")
```

## Example

This package includes the IMDB top 1000 movies dataset and a function to
summarize ratings by genre:

``` r
library(mlpkg)

# Summarize IMDB ratings by genre
summarize_ratings(imdb)
count_missing(imdb)
```
