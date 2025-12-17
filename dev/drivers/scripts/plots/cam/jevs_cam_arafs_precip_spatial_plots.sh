#PBS -N jevs_cam_arafs_precip_spatial_plots
#PBS -j oe
#PBS -q dev
#PBS -S /bin/bash
#PBS -A VERF-DEV
#PBS -l walltime=02:45:00
#PBS -l place=vscatter,select=1:ncpus=1:mem=5GB
#PBS -l debug=true

set -x

export OMP_NUM_THREADS=1

export NET=evs
export HOMEevs=${HOMEevs:-/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project_repo/AR-project}

source $HOMEevs/versions/run.ver

export envir=prod

export STEP=plots
export COMPONENT=cam
export RUN=atmos
export VERIF_CASE=precip_spatial
export MODELNAME=arafs

module reset
module load prod_envir/${prod_envir_ver}
source $HOMEevs/dev/modulefiles/$COMPONENT/${COMPONENT}_${STEP}.sh
evs_ver_2d=$(echo $evs_ver | cut -d'.' -f1-2)

export KEEPDATA=YES
export SENDMAIL=YES
export SENDDBN=NO

export vhr=00

export COMIN=/lfs/h2/emc/vpppg/noscrub/$USER/$NET/$evs_ver_2d
export COMOUT=/lfs/h2/emc/vpppg/noscrub/$USER/$NET/$evs_ver_2d/plots/arafs
export DATAROOT=/lfs/h2/emc/stmp/${USER}/evs_test/$envir/tmp
export job=${PBS_JOBNAME:-jevs_${MODELNAME}_${VERIF_CASE}_${STEP}}
export jobid=$job.${PBS_JOBID:-$$}
export export DATA=${DATAROOT}/${jobid}

export START_FHR
export END_FHR
export VDATE
export vcyc
export fcyc

export INITDATE=YYYYMMDD
d1=`$NDATE +24 ${INITDATE}00`
d2=`$NDATE +48 ${INITDATE}00`
d3=`$NDATE +72 ${INITDATE}00`
d4=`$NDATE +96 ${INITDATE}00`
d5=`$NDATE +120 ${INITDATE}00`
vday1=${d1:0:8}
vday2=${d2:0:8}
vday3=${d3:0:8}
vday4=${d4:0:8}
vday5=${d5:0:8}

#Generate spatical plots
for fcyc in 00 ; do 
  for VDATE in $vday1 $vday2 $vday3 $vday4 $vday5 ; do
    for vcyc in 00 12 ; do
      START_FHR=`$NHOUR $VDATE$vcyc $INITDATE$fcyc`
      END_FHR=$START_FHR  
      echo VDATE, START_FHR, END_FHR = $VDATE $START_FHR $END_FHR
      ${HOMEevs}/jobs/JEVS_CAM_PLOTS
    done
 done
done

#Rename the output plot filenames
export ALL_VDATE="$vday1 $vday2 $vday3 $vday4 $vday5"
for domain in conus conus_west akconus ; do
 for fcyc in 00 ; do
   $HOMEevs/scripts/plots/cam/rename_image_names.sh $domain
 done
done

#Send plots to  /home/www/emc/htdocs/users/Binbin.Zhou on rzdm
