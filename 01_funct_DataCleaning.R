clean_institution_data <- function(source_file) {
  required <- c(
    "UNITID", "OPEID", "OPEID6", "INSTNM", "STABBR", "ICLEVEL", "PREDDEG", "C150_4",
    "OMENRYP_PELL_ALL", "OMENRAP_PELL_ALL", "OMAWDP8_PELL_ALL", "OMENRUP_PELL_ALL"
  )
  header <- names(readr::read_csv(source_file, n_max = 0, show_col_types = FALSE))
  missing <- setdiff(required, header)
  if (length(missing) > 0) {
    stop("Missing required columns: ", paste(missing, collapse = ", "))
  }
  pcip <- grep("^PCIP", header, value = TRUE)
  readr::read_csv(
    source_file,
    col_select = dplyr::all_of(c(required, pcip)),
    show_col_types = FALSE,
    guess_max = 10000
  )
}
