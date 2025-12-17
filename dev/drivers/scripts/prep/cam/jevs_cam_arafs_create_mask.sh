#!/bin/bash
set -x 

export HOMEevs=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project_repo/AR-project
source $HOMEevs/versions/run.ver

export STEP=prep
export COMPONENT=cam
export RUN=atmos
export VERIF_CASE=precip

module reset
module load prod_envir/${prod_envir_ver}
source $HOMEevs/dev/modulefiles/cam/cam_prep.sh

$HOMEevs/scripts/masks/create_CA_mask.sh
