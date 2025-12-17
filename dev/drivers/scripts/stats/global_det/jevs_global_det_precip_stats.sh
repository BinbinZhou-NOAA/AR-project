#PBS -N jevs_global_det_precip_stats
#PBS -j oe
#PBS -q dev
#PBS -S /bin/bash
#PBS -A VERF-DEV
#PBS -l walltime=00:50:00
#PBS -l place=vscatter,select=1:ncpus=72:mem=100GB
#PBS -l debug=true

set -x 

export OMP_NUM_THREADS=1

## 3x7 conus(ccpa) + 3x7 alaska(mrms) + 2 snow = 44 jobs 

export NET=evs
export HOMEevs=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project_repo/AR-project
source $HOMEevs/versions/run.ver

export STEP=stats
export COMPONENT=global_det
export RUN=atmos
export VERIF_CASE=precip
export MODELNAME=gfs
export KEEPDATA=YES
export SENDMAIL=YES

module reset
module load prod_envir/${prod_envir_ver}
source $HOMEevs/dev/modulefiles/$COMPONENT/${COMPONENT}_${STEP}.sh
evs_ver_2d=$(echo $evs_ver | cut -d'.' -f1-2)

export vhr=00

export COMIN=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/evs/v2.0/prep/gfs
export envir=prod
export COMOUT=/lfs/h2/emc/vpppg/noscrub/$USER/$NET/$evs_ver_2d/$STEP/$COMPONENT
export DATAROOT=/lfs/h2/emc/stmp/${USER}/evs_test/$envir/tmp
export job=${PBS_JOBNAME:-jevs_${MODELNAME}_${VERIF_CASE}_${STEP}}
export jobid=$job.${PBS_JOBID:-$$}
export COMINgfs=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/evs/v2.0/prep/gfs
export COMINccpa=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/evs/v2.0/prep/ccpa

export VDATE=$1

export prepare=no
export verif_precip=yes
export verif_snowfall=no

export gather=yes

export MAILTO='binbin.zhou@noaa.gov'

if [ -z "$MAILTO" ]; then

   echo "MAILTO variable is not defined. Exiting without continuing."

else
  ${HOMEevs}/jobs/JEVS_GLOBAL_DET_STATS
fi

