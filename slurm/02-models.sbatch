#!/bin/bash
#SBATCH --job-name=cv-models
#SBATCH --output=logs/%x-%j.out
#SBATCH --time=24:00:00
#SBATCH --cpus-per-task=8
#SBATCH --mem=4G

source "${SLURM_SUBMIT_DIR:-.}/slurm/common.sh"
export OMP_NUM_THREADS="${SLURM_CPUS_PER_TASK}"
Rscript 02-models.R
