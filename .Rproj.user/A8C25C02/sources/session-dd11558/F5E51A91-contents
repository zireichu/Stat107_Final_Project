run_graduation_tests <- function(data) {
  stem <- data$C150_4[data$STEM_GROUP == "STEM-focused"]
  other <- data$C150_4[data$STEM_GROUP == "Other institutions"]
  if (length(stem) < 2 || length(other) < 2) {
    stop("Both institution groups must contain at least two observations.")
  }
  welch <- stats::t.test(stem, other, alternative = "greater", var.equal = FALSE)
  wilcox <- stats::wilcox.test(stem, other, alternative = "greater", exact = FALSE)
  list(welch = welch, wilcox = wilcox)
}
fit_adjusted_model <- function(data) {
  model_data <- data |>
    dplyr::filter(!is.na(PREDDEG), !is.na(STABBR), !is.na(STEM_BINARY))
  model <- stats::lm(C150_4 ~ STEM_BINARY + PREDDEG, data = model_data)
  robust_vcov <- sandwich::vcovCL(model, cluster = model_data$STABBR, type = "HC1")
  list(
    model = model,
    robust_test = lmtest::coeftest(model, vcov. = robust_vcov),
    confidence_intervals = lmtest::coefci(model, vcov. = robust_vcov)
  )
}
