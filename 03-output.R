source("R/config.R")

library(capybara)

finp <- "models/mymodel.rds"
fout <- "output/mytable.tex"

try(dir.create(dirname(fout)))

if (file.exists(fout) && !FORCE) {
  message(fout, " already present - skipping model fitting.")
  quit(save = "no", status = 0)
}

mymodel <- readRDS(finp)

mysummary <- summary_table(mymodel, latex = TRUE)

writeLines(as.character(mysummary), fout)

message("Saved ", fout)
