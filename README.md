# PPML model fitting using a slurm workflow example for Eureka2

PPML example using Glick and Rose (2016) data. The idea of this example is to provide a template
for more complex projects that require to be organized in different parts such as downloading
the datasets, fitting models, and creating output tables.

## Pipeline (run from repo root)

| Step | Script | Output |
|---|---|---|
| 1. download | `01-download.R` | `data/cudata.rds` |
| 2. models | `02-models.R` | `models/mymodel.rds` |
| 3. results | `03-output.R` | `output/mytable.tex` |

## Local

Connect to the VPN

```bash
sudo openconnect --protocol=gp --usergroup=gateway vpn.surrey.ac.uk
```

Transfer the files

```
rsync -av --update ~/Documents/eureka2-slurm-ppml-examples mv00622@eureka2.surrey.ac.uk:~/eureka2-slurm-ppml-examples
```

## Eureka2 (Slurm)

Each step skips if its output exists; `CV_FORCE=1` redoes it. Settings are in `R/config.R`

Login to the cluster

```bash
ssh me@eureka2.surrey.ac.uk
```

Then proceed from the SSH session

```bash
module load GCC/13.3.0
module load R/4.4.2

R_LIBS_USER=~/R/library Rscript install-packages.R # once, on login node

./submit.sh                                        # download -> models -> output, chained

SKIP_DOWNLOAD=1 ./submit.sh                        # if data is already there
```

Edit resources in `slurm/*.sbatch` (the model uses 8 CPUs and 4GB but the other steps are single-threaded).
