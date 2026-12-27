# Shared helpers for tests/substantive/<id>.R.
# Audit sources this default path. testthat loads it via helper-pkg.R.

source("./compare.R")

study_root <- function() {
  env_root <- Sys.getenv("REPLICATE_STUDY_ROOT", unset = "")
  if (nzchar(env_root) && file.exists(file.path(env_root, "replication.yml"))) {
    return(normalizePath(env_root, winslash = "/", mustWork = TRUE))
  }
  if (requireNamespace("testthat", quietly = TRUE)) {
    candidate <- tryCatch(
      normalizePath(testthat::test_path("..", ".."), winslash = "/", mustWork = FALSE),
      error = function(e) ""
    )
    if (nzchar(candidate) && file.exists(file.path(candidate, "replication.yml"))) {
      return(candidate)
    }
  }
  wd <- normalizePath(getwd(), winslash = "/", mustWork = FALSE)
  if (file.exists(file.path(wd, "replication.yml"))) {
    return(wd)
  }
  stop("Could not resolve study root for substantive helpers.", call. = FALSE)
}

golden_csv <- function(id) {
  utils::read.csv(
    file.path(study_root(), "tests", "goldens", paste0(id, ".csv")),
    stringsAsFactors = FALSE,
    check.names = FALSE,
    fileEncoding = "UTF-8"
  )
}
