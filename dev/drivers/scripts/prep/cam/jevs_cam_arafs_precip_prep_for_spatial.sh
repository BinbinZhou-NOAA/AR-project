#PBS -N jevs_cam_arafs_precip_prep
#PBS -j oe
#PBS -q dev
#PBS -S /bin/bash
#PBS -A VERF-DEV
#PBS -l walltime=01:00:00
#PBS -l place=vscatter,select=1:ncpus=88:mem=60GB
#PBS -l debug=true

set -x 

export OMP_NUM_THREADS=1

export NET=evs
export HOMEevs=${HOMEevs:-/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project_repo/AR-project}
source $HOMEevs/versions/run.ver

export STEP=prep
export COMPONENT=cam
export RUN=atmos
export VERIF_CASE=precip
export MODELNAME=arafs
export KEEPDATA=YES
export SENDMAIL=YES

module reset
module load prod_envir/${prod_envir_ver}
source $HOMEevs/dev/modulefiles/$COMPONENT/${COMPONENT}_${STEP}.sh
evs_ver_2d=$(echo $evs_ver | cut -d'.' -f1-2)

export vhr=00

export COMIN=/lfs/h2/emc/vpppg/noscrub/$USER/$NET/$evs_ver_2d
export envir=prod
export COMOUT=/lfs/h2/emc/vpppg/noscrub/$USER/$NET/$evs_ver_2d/$STEP/$COMPONENT
export DATAROOT=/lfs/h2/emc/stmp/${USER}/evs_test/$envir/tmp
export job=${PBS_JOBNAME:-jevs_${MODELNAME}_${VERIF_CASE}_${STEP}}
export jobid=$job.${PBS_JOBID:-$$}
export COMINarafs=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/ARAFS_output/ARAFS_NRT_2025
export COMINgfs=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/ARAFS_output/ARAFS_NRT_2025
export COMINccpa=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/ARAFS_output/ccpa/v4.2

export prepare=yes
export for_stats=no
export for_spatial=yes

export VDATE
export INITDATE=YYYYMMDD
export fcyc=00
yyyy=${INITDATE:0:4}
mm=${INITDATE:4:2}
dd=${INITDATE:6:2}

#NOTE: the total FHR=120, so from INITDATE, there are 5 VDATEs will be prepared.
#VDATE=INITDATE+24fhr, INITDATE+48fhr, INITDATE+72fhr, INITDATE+96fhr, INITDATE+120fhr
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
scripts=$HOMEevs/scripts/prep/cam

do_ccpa=no
do_arafs=yes
do_gfs=yes
#STEP1 prepare ARAFS and GFS input files for prep step
#Get ARAFS original forecast files initiated at INITDATE and retrieve 3hr APCP from the original ARAFS files
if [ $do_arafs = yes ] ; then
  output=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/ARAFS_output/ARAFS_NRT_2025/arafs.${INITDATE}/${fcyc}
  mkdir -p $output
  if [ ! -s /lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/ARAFS_output/ARAFS_NRT_2025/arafs.${INITDATE}/${fcyc}/arafs.${INITDATE}${fcyc}.f120.grb2 ] ; then 
   if [ -s /lfs/h2/emc/ptmp/xingren.wu/ARAFS/arafs.${INITDATE}${fcyc}.f120.grb2 ] ; then
     cp /lfs/h2/emc/ptmp/xingren.wu/ARAFS/*${INITDATE}${fcyc}*.grb2 $output
   else
     #It seems in diver script, can not access HPSS	   
     #$scripts/get_ARAFS_from_HPSS.sh ${INITDATE} ${fcyc} 
     echo ARAFS data files are not available for $INITDATE
     exit
   fi
  fi 
  $scripts/grab_APCP_from_arafs_and_gfs.sh $yyyy $mm $dd $fcyc arafs
fi

#Get GFS original master grib1 files from flux directory, then convert the grib1 files to grib2 files
#      and then convert its PRATE to APCP 
if [ $do_gfs = yes ] ; then
   $scripts/grab_APCP_from_arafs_and_gfs.sh $yyyy $mm $dd $fcyc gfs
fi
#Get CCPA original files for 5 valiation days

if [ $do_ccpa = yes ] ; then
  for VDATE in $vday1 $vday2 $vday3 $vday4 $vday5 ; do
   if [ -d /lfs/h1/ops/prod/com/ccpa/v4.2/ccpa.$VDATE ] ; then
     $scripts/get_ccpa_from_com.sh
   else
     $scripts/get_ccpa_from_hpss.sh 	   
   fi
  done
fi

#STEP2 Run prep driver to get APCP24h for ARAFS and GFS  
for VDATE in $vday1 $vday2 $vday3 $vday4 $vday5 ; do
  ${HOMEevs}/jobs/JEVS_CAM_PREP
done

