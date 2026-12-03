#' @importFrom rlang .data
NULL

#' Create a bar plot
#'
#' Creates a bar chart to compare categories in a dataset.
#'
#' @param data A data frame containing the data.
#' @param x The name of the categorical variable.
#'
#' @return A ggplot bar chart.
#' @examples
#' create_barplot(mtcars, "cyl")
#' @export
create_barplot <- function(data, x) {
  ggplot2::ggplot(data, ggplot2::aes(x = .data[[x]])) +
    ggplot2::geom_bar(fill = "steelblue") +
    ggplot2::labs(
      title = "Bar Plot",
      x = x,
      y = "Count"
    ) +
    ggplot2::theme_minimal()
}


#' Create a line plot
#'
#' Creates a line graph to display trends between two variables.
#'
#' @param data A data frame containing the data.
#' @param x The variable for the x-axis.
#' @param y The numeric variable for the y-axis.
#'
#' @return A ggplot line chart.
#' @examples
#' create_lineplot(mtcars, "cyl", "mpg")
#' @export
create_lineplot <- function(data, x, y) {
  ggplot2::ggplot(
    data,
    ggplot2::aes(x = .data[[x]], y = .data[[y]], group = 1)
  ) +
    ggplot2::geom_line(color = "steelblue") +
    ggplot2::geom_point() +
    ggplot2::labs(title = "Line Plot", x = x, y = y) +
    ggplot2::theme_minimal()
}


#' Create a scatter plot
#'
#' Creates a scatter plot to show relationships between two variables.
#'
#' @param data A data frame containing the data.
#' @param x The variable for the x-axis.
#' @param y The variable for the y-axis.
#'
#' @return A ggplot scatter plot.
#' @examples
#' create_scatterplot(mtcars, "wt", "mpg")
#' @export
create_scatterplot <- function(data, x, y) {
  ggplot2::ggplot(
    data,
    ggplot2::aes(x = .data[[x]], y = .data[[y]])
  ) +
    ggplot2::geom_point(color = "steelblue", size = 3) +
    ggplot2::labs(title = "Scatter Plot", x = x, y = y) +
    ggplot2::theme_minimal()
}


#' Create a histogram
#'
#' Creates a histogram to display the distribution of numeric data.
#'
#' @param data A data frame containing the data.
#' @param x The numeric variable to display.
#'
#' @return A ggplot histogram.
#' @examples
#' create_histogram(mtcars, "mpg")
#' @export
create_histogram <- function(data, x) {
  ggplot2::ggplot(data, ggplot2::aes(x = .data[[x]])) +
    ggplot2::geom_histogram(
      fill = "steelblue",
      color = "white",
      bins = 10
    ) +
    ggplot2::labs(title = "Histogram", x = x, y = "Frequency") +
    ggplot2::theme_minimal()
}


#' Create a box plot
#'
#' Creates a box plot to compare numeric distributions across categories.
#'
#' @param data A data frame containing the data.
#' @param x The categorical variable.
#' @param y The numeric variable.
#'
#' @return A ggplot box plot.
#' @examples
#' create_boxplot(mtcars, "cyl", "mpg")
#' @export
create_boxplot <- function(data, x, y) {
  ggplot2::ggplot(
    data,
    ggplot2::aes(x = .data[[x]], y = .data[[y]])
  ) +
    ggplot2::geom_boxplot(fill = "steelblue") +
    ggplot2::labs(title = "Box Plot", x = x, y = y) +
    ggplot2::theme_minimal()
}
