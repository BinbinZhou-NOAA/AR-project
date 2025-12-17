#!/bin/ksh
###################################################################
# Purpose:   Setup some paths and run gfs precip stat ush scripts
#
# Last updated 
#             11/26/2025: First version  by  Binbin Zhou, Lynker@EMC/NCEP
###################################################################

set -x
export machine=${machine:-"WCOSS2"}

#*************************************
#check input data are available:
#*************************************

export WORK=$DATA
cd $WORK
mkdir -p $WORK/scripts
export all_stats=$WORK/all_stats
mkdir -p $all_stats

export verif_precip=${verif_precip:-'yes'}
export prepare=${prepare:-'yes'}
export gather=${gather:-'yes'}
export verify='precip'

export COMGFS=$COMINgfs
export COMCCPA=$COMINccpa

export PRECIP_CONF=$PARMevs/metplus_config/$STEP/$COMPONENT/precip
export GATHER_CONF_PRECIP=$PRECIP_CONF
export MET_CONFIG=${METPLUS_BASE}/parm/met_config
export maskpath=${maskpath:-$HOMEevs/fix/masks}
export vday=$VDATE

#Generate directories For restart files
export COMOUTrestart=$COMOUTsmall/restart
[[ ! -d $COMOUTrestart ]] &&  mkdir -p $COMOUTrestart
[[ ! -d $COMOUTrestart/prepare ]] &&  mkdir -p $COMOUTrestart/prepare
[[ ! -d $COMOUTrestart/precip ]] &&  mkdir -p $COMOUTrestart/precip

#**********************************
# Prepare CCPA data for validation
#**********************************
if [ $prepare = yes ] ; then
 if [ $verif_precip = yes ] ; then
   for precip in ccpa24h apcp24h_conus ; do
    $USHevs/cam/evs_gfs_prepare.sh  $precip
    export err=$?; err_chk
   done
 fi
fi


#***************************************
# Build a POE script to collect sub-jobs
# **************************************

# Build sub-jobs for precip
if [ $verif_precip = yes ] ; then
 $USHevs/global_det/evs_gfs_precip.sh
 export err=$?; err_chk
fi

#*************************************************
# Run the POE script to generate small stat files
#*************************************************
if [ -s ${DATA}/scripts/run_all_gfs_poe.sh ] ; then

  # mpiexec  -n 72 -ppn 72 --cpu-bind verbose,depth cfp ${DATA}/scripts/run_all_gfs_precip_poe.sh
  ${DATA}/scripts/run_all_gfs_poe.sh
   export err=$?; err_chk

fi


#******************************************************************
# Run gather job to combine the small stats to form a big stat file
#******************************************************************
if [ $gather = yes ] && [ -s $all_stats/*/*.stat ] ; then
  $USHevs/global_det/evs_gfs_gather.sh precip
  export err=$?; err_chk
fi

