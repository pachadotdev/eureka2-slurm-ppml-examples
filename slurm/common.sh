#!/bin/bash
# Sourced by the job scripts. Edit the module line for your Eureka2 R install
# (check `module avail R`), and optionally set R_LIBS_USER / CV_* variables.
cd "${SLURM_SUBMIT_DIR:-.}" || exit 1
mkdir -p logs

# Defaults GCC/13.3.0 + R/4.4.2; override with GCC_MODULE / R_MODULE.
if ! command -v Rscript >/dev/null 2>&1; then
  [ -f /etc/profile.d/modules.sh ] && source /etc/profile.d/modules.sh
  module load "${GCC_MODULE:-GCC/13.3.0}" || exit 1
  module load "${R_MODULE:-R/4.4.2}" || { echo "module load ${R_MODULE:-R/4.4.2} failed; run 'module avail R'" >&2; exit 1; }
fi
command -v Rscript >/dev/null 2>&1 || { echo "Rscript not found after module load" >&2; exit 1; }
export R_LIBS_USER="${R_LIBS_USER:-$HOME/R/library}"
