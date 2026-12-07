make_graduation_histogram <- function(data) {
  ggplot2::ggplot(data, ggplot2::aes(x = C150_4)) +
    ggplot2::geom_histogram(bins = 30, na.rm = TRUE) +
    ggplot2::labs(title = "Graduation rates among four-year institutions",
                  x = "Graduation rate", y = "Institutions") +
    ggplot2::theme_minimal()
}

make_stem_share_histogram <- function(data) {
  ggplot2::ggplot(data, ggplot2::aes(x = STEM_SHARE)) +
    ggplot2::geom_histogram(bins = 30, na.rm = TRUE) +
    ggplot2::geom_vline(xintercept = 0.50, linetype = "dashed") +
    ggplot2::labs(title = "Distribution of selected STEM degree shares",
                  x = "Selected STEM share", y = "Institutions") +
    ggplot2::theme_minimal()
}

make_group_boxplot <- function(data) {
  ggplot2::ggplot(data, ggplot2::aes(x = STEM_GROUP, y = C150_4, fill = STEM_GROUP)) +
    ggplot2::geom_boxplot(show.legend = FALSE) +
    ggplot2::labs(title = "Graduation rates by institutional STEM classification",
                  x = NULL, y = "Graduation rate") +
    ggplot2::theme_minimal()
}
