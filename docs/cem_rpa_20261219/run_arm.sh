#!/bin/bash
# usage: run_arm.sh STATE MIN_DONORS ARMTAG [extra run_projection args]
S=$1; MD=$2; TAG=$3; shift 3
export R_LIBS=$HOME/R/library FIA_DATA_DIR=$HOME/jobs/cem_rpa_20261219/fiadata FCEM_MIN_DONORS=$MD
cd ~/repos-mirror/fia-cem-maine
Rscript run_projection.R --state $S --n_sims 5 --cycles 10 --output ~/jobs/cem_rpa_20261219/out_${TAG}_$S --tag $TAG --skip_report_figs --skip_supply "$@"
