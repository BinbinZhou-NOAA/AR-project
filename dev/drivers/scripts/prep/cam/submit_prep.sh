#!/bin/bash

TODAY=`$NDATE`
INITDATE=${TODAY:0:8}

export HOMEevs=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project_repo/AR-project
$MOMEevs/scripts/prep/cam/get_ARAFS_from_HPSS.sh $INITDATE 00

#Following is for reptrospective runs: need to open the for-done loop to specify the initial dates 
#for INITDATE in 20251111 20251112 20251113 20251114 20251115 20251116 20251117 20251118 20251119 20251120 ; do
 sed -e "s!YYYYMMDD!$INITDATE!g" $HOMEevs/dev/drivers/scripts/prep/cam/jevs_cam_arafs_precip_prep_for_spatial.sh > job.$INITDATE
 qsub job.$INITDATE
#done
