# One-off: install R dependencies into a user library (run on the login node).
# e.g.  R_LIBS_USER=~/R/library Rscript install-packages.R
lib <- Sys.getenv("R_LIBS_USER")
if (lib != "") dir.create(lib, showWarnings = FALSE, recursive = TRUE)
pkgs <- c("data.table", "remotes")
need <- setdiff(pkgs, rownames(installed.packages()))
if (length(need)) install.packages(need, repos = "https://cloud.r-project.org",
    lib = if (lib != "") lib else .libPaths()[1])
remotes::install_github("pachadotdev/capybara")
