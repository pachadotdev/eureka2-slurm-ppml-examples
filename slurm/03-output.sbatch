#!/bin/bash
#SBATCH --job-name=cv-output
#SBATCH --output=logs/%x-%j.out
#SBATCH --time=00:30:00
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G

source "${SLURM_SUBMIT_DIR:-.}/slurm/common.sh"
Rscript 03-output.R
