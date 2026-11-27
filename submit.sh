#!/bin/bash
# Submit the whole pipeline as a dependency chain: download -> models -> output.
# Usage: ./submit.sh                 (all steps)
#        SKIP_DOWNLOAD=1 ./submit.sh (data already in place)
set -e
mkdir -p logs
if [ -z "$SKIP_DOWNLOAD" ]; then
  j1=$(sbatch --parsable slurm/01-download.sbatch)
  j2=$(sbatch --parsable --dependency=afterok:$j1 slurm/02-models.sbatch)
else
  j2=$(sbatch --parsable slurm/02-models.sbatch)
fi
j3=$(sbatch --parsable --dependency=afterok:$j2 slurm/03-output.sbatch)
echo "submitted: models=$j2 output=$j3 ${j1:+download=$j1}"
