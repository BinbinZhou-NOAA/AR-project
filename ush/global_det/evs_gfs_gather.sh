#!/bin/ksh
#************************************************************
# Purpose: collet small stat files to form a big stat file
#   Input parameter: verify - verification case (VERIF_CASE)
# Last update: 12/02/2025, by Binbin Zhou Lynker@EMC/NCEP
#************************************************************

set -x 
export regrid='NONE'

modnam=gfs
verify=$1

if [ $verify = precip ] ; then
  MODELS='GFS'
fi 

#****************************************
# Build a POE script to collect sub-jobs
#****************************************
>run_gather_all_poe.sh
for MODL in $MODELS ; do

    modl=`echo $MODL | tr '[A-Z]' '[a-z]'`

#************************************************
# Build sub-jobs
#***********************************************
cd $DATA/scripts
>run_gather_${verify}_${MODL}.sh
    
    echo  "set -x" >> run_gather_${verify}_${MODL}.sh
    echo  "export output_base=${WORK}/gather/run_gather_${verify}_${MODL}" >> run_gather_${verify}_${MODL}.sh 
    echo  "export verify=$verify" >> run_gather_${verify}_${MODL}.sh 


    echo  "export vbeg=00" >> run_gather_${verify}_${MODL}.sh
    echo  "export vend=00" >> run_gather_${verify}_${MODL}.sh
    echo  "export valid_increment=3600" >>  run_gather_${verify}_${MODL}.sh
    echo  "export model=$modnam" >> run_gather_${verify}_${MODL}.sh
    echo  "export stat_file_dir=${WORK}/all_stats" >> run_gather_${verify}_${MODL}.sh
    echo  "export gather_output_dir=\$output_base " >> run_gather_${verify}_${MODL}.sh
    echo  "export MODEL=${MODL}" >> run_gather_${verify}_${MODL}.sh
    echo  "export modl=$modl" >> run_gather_${verify}_${MODL}.sh

    if [ $verify = precip ] ; then
      echo  "${METPLUS_PATH}/ush/run_metplus.py -c ${PARMevs}/metplus_config/machine.conf -c ${PRECIP_CONF}/StatAnlysis_fcstGFS_obsAnalysis_GatherByDay.conf " >> run_gather_${verify}_${MODL}.sh
      echo  "export err=$?; err_chk" >>  run_gather_${verify}_${MODL}.sh
    fi

    if [ \$output_base/GFS_PRECIP24h_${vday}.stat ] ; then  
    echo "cp -v \$output_base/GFS_PRECIP24h_${vday}.stat  $COMOUTfinal/evs.stats.${modl}.${verify}.v${vday}.stat" >> run_gather_${verify}_${MODL}.sh
    fi 
    chmod +x run_gather_${verify}_${MODL}.sh
 
    echo "${DATA}/scripts/run_gather_${verify}_${MODL}.sh" >> run_gather_all_poe.sh    
   
done

chmod 775 run_gather_all_poe.sh

#*****************************
#  Run the POE script
#*****************************
#   mpiexec -np 7 -ppn 7 --cpu-bind verbose,depth cfp ${DATA}/scripts/run_gather_all_poe.sh
${DATA}/scripts/run_gather_all_poe.sh
export err=$?; err_chk
