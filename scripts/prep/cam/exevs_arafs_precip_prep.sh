#!/bin/ksh
###################################################################
# Purpose:   Setup some paths and run arafs precip prep ush scripts
#
# Last updated 
#             11/10/20235: by  Binbin Zhou, Lynker@EMC/NCEP
###################################################################

set -x
export machine=${machine:-"WCOSS2"}

#*************************************
#check input data are available:
#*************************************
export WORK=$DATA
cd $WORK
mkdir -p $WORK/scripts

export prepare=${prepare:-'yes'}

export COMARAFS=$COMINarafs
export COMCCPA=$COMINccpa
export COMGFS=$COMINgfs

export PRECIP_CONF=$PARMevs/metplus_config/$STEP/$COMPONENT/precip
export MET_CONFIG=${METPLUS_BASE}/parm/met_config
export maskpath=$MASKS
export vday=$VDATE

#**********************************
# Prepare CCPA data for validation
#**********************************
if [ $prepare = yes ] ; then
   if [ $for_spatial = yes ] ; then
     for precip in ccpa24h_00z ccpa24h_12z arafs_apcp24h_conus gfs_apcp24h_conus ; do  
     #for precip in arafs_apcp24h_conus gfs_apcp24h_conus ; do  
       $USHevs/cam/evs_arafs_prepare.sh $precip
       export err=$?; err_chk
     done
   elif [ $just_stats = yes ] ; then  
     for precip in ccpa24h_00z ccpa24h_12z gfs_apcp24h_conus ; do
       $USHevs/cam/evs_arafs_prepare.sh  $precip
       export err=$?; err_chk
     done
   fi
fi


