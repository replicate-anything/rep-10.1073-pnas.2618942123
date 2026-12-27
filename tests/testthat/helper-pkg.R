local_pkg <- "C:/WZB Dropbox/Macartan Humphreys/5_github/replicate_everything/replicateEverything"
here_ok <- tryCatch(
  replicateEverything:::is_local_doi_query("here"),
  error = function(e) FALSE
)
if (!isTRUE(here_ok)) {
  pkgload::load_all(local_pkg, quiet = TRUE)
}
options(replicateEverything.quiet_run = TRUE)

run_step <- function(id, given = "parents", format = FALSE) {
  root <- study_root()
  old <- getwd()
  setwd(root)
  on.exit(setwd(old), add = TRUE)
  replicateEverything::run_replication("here", id, given = given, format = format)
}

local({
  substantive_dir <- normalizePath(
    file.path(testthat::test_path(".."), "substantive"),
    winslash = "/",
    mustWork = TRUE
  )
  old <- getwd()
  setwd(substantive_dir)
  on.exit(setwd(old), add = TRUE)
  source("helpers.R")
})
