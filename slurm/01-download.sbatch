#!/bin/bash
#SBATCH --job-name=cv-download
#SBATCH --output=logs/%x-%j.out
#SBATCH --time=06:00:00
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
# Needs internet; if compute nodes are offline run `Rscript 01-download.R` on the login node.

source "${SLURM_SUBMIT_DIR:-.}/slurm/common.sh"
Rscript 01-download.R
