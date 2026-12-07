process_institution_data <- function(clean_data) {
  state_codes <- c(
    "AL", "AK", "AZ", "AR", "CA", "CO", "CT", "DE", "FL", "GA", "HI", "ID", "IL",
    "IN", "IA", "KS", "KY", "LA", "ME", "MD", "MA", "MI", "MN", "MS", "MO", "MT",
    "NE", "NV", "NH", "NJ", "NM", "NY", "NC", "ND", "OH", "OK", "OR", "PA", "RI",
    "SC", "SD", "TN", "TX", "UT", "VT", "VA", "WA", "WV", "WI", "WY"
  )
  stem_vars <- c("PCIP11", "PCIP14", "PCIP15", "PCIP26", "PCIP27", "PCIP40", "PCIP41")
  missing <- setdiff(stem_vars, names(clean_data))
  if (length(missing) > 0) {
    stop("Missing STEM fields: ", paste(missing, collapse = ", "))
  }

  four_year_data <- clean_data |>
    dplyr::filter(ICLEVEL == 1, STABBR %in% state_codes) |>
    dplyr::mutate(
      STEM_SHARE = dplyr::if_else(
        dplyr::if_all(dplyr::all_of(stem_vars), ~ !is.na(.x)),
        rowSums(dplyr::across(dplyr::all_of(stem_vars))),
        NA_real_
      ),
      STEM_GROUP = dplyr::case_when(
        is.na(STEM_SHARE) ~ NA_character_,
        STEM_SHARE >= 0.50 ~ "STEM-focused",
        TRUE ~ "Other institutions"
      ),
      STEM_BINARY = as.integer(STEM_SHARE >= 0.50),
      PREDDEG = factor(PREDDEG)
    )
  eligible_data <- four_year_data |>
    dplyr::filter(!is.na(STEM_SHARE), !is.na(C150_4))

  group_summary <- eligible_data |>
    dplyr::group_by(STEM_GROUP) |>
    dplyr::summarise(
      n = dplyr::n(),
      mean_graduation = mean(C150_4),
      median_graduation = median(C150_4),
      sd_graduation = sd(C150_4),
      .groups = "drop"
    )

  list(
    four_year_data = four_year_data,
    eligible_data = eligible_data,
    group_summary = group_summary
  )
}
