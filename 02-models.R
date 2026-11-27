source("R/config.R")

library(data.table)
library(capybara)

finp <- "data/cudata.rds"
fout <- "models/mymodel.rds"

try(dir.create(dirname(fout)))

if (file.exists(fout) && !FORCE) {
  message(fout, " already present - skipping model fitting.")
  quit(save = "no", status = 0)
}

cudata <- readRDS(finp)

mod <- fepoisson(exp1to2 ~ emu + cuwoo + cuau + cucf + cuec + cufr + cugb + cuin + cuus + regional + curcol |
  exp.time + imp.time + pairid | cty1 + cty2 + year, cudata)

saveRDS(mod, fout, compress = "xz")

message("Saved ", fout)
