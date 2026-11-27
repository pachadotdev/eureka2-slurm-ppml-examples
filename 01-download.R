# The data is derived from
# Glick, Reuven, and Andrew K. Rose. "Currency unions and trade: A post-EMU reassessment."
# European Economic Review 87 (2016): 78-91.

source("R/config.R")

url <- "https://github.com/pachadotdev/capybara/raw/refs/heads/main/dev/alpaca-int-ext-margins/cudata.rds"

dest <- "data/cudata.rds"

try(dir.create(dirname(dest)))

if (file.exists(dest) && !FORCE) {
  message("cudata.rds already present - skipping download.")
  quit(save = "no", status = 0)
}

try(download.file(url, dest))

message("Saved ", dest)
