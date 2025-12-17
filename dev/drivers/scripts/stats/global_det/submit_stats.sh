#!/bin/bash

yyyy=2025
mm=11

export HOMEevs=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project_repo/AR-project
for dd in 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 ; do 
export VDATE=$yyyy$mm$dd
 $HOMEevs/dev/drivers/scripts/stats/global_detjevs_global_det_precip_stats.sh $VDATE
 echo $VDATE is finished ....
done
