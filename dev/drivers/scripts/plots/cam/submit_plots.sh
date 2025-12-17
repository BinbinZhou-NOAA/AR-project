#/bin/bash

TODAY=`$NDATE`
INITDATE=${TODAY:0:8}

HOMEevs=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project_repo/AR-project

#For retrospective runs: need to open following for-done loop 
#for INITDATE in 20251111 20251112 20251113 20251114 20251115 20251116 20251117 20251118 20251119 20251120 ; do
  sed -e "s!YYYYMMDD!$INITDATE!g" $HOMEevs/dev/drivers/scripts/plots/cam/jevs_cam_arafs_precip_spatial_plots.sh > job.$INITDATE
  chmod +x job.$INITDATE
  qsub job.$INITDATE
#done  
