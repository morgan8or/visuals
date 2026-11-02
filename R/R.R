create_barplot <- function(data, x, y) {
  ggplot2::ggplot(data, ggplot2::aes(x = {{x}}, y = {{y}})) +
    ggplot2::geom_col()
}
