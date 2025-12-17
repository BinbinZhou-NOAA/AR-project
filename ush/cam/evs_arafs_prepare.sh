#!/bin/ksh
#**************************************************************************
#  Purpose: Prepare required input forecast and validation data files
#           for arafs prep jobs
#  Last update: 
#              11/10/2025, by Binbin Zhou Lynker@EMC/NCEP
#************************************************************************
set -x

#**************************
# data:    requested data 
#**************************
data=$1
domain=$2

export vday=$VDATE

nextday=`$NDATE +24 ${vday}09 |cut -c1-8`
prevday=`$NDATE -24 ${vday}09 |cut -c1-8`

#********************************************************************
# For 1hr and 3hr CCPA data, directly copy from ccpa production files
# First check if this task has been completed in the previous run
#    if no, continue this task
#    otherwise, copy all prepbufr nc files from restart directory
#
#
# *******************************************************************


#*******************************************************
# For 24hr ccpa data
# by using 6hr ccpa to derived from MET pcpcombine tool
# ******************************************************
if [ "$data" = "ccpa24h_12z" ] ; then

   export output_base=${WORK}/ccpa.${vday}
   export ccpadir=${WORK}/ccpa.${vday}
   export ccpa24=$ccpadir/ccpa24
   mkdir -p $ccpa24

   export vhours="12"
   for vhr in $vhours ; do
      if [ -s ${COMCCPA}/ccpa.${vday}/12/ccpa.t12z.06h.hrap.conus.gb2 ]; then
         cp ${COMCCPA}/ccpa.${vday}/12/ccpa.t12z.06h.hrap.conus.gb2 $ccpa24/ccpa1
      else
	     echo "Missing file is ${COMCCPA}/ccpa.${vday}/12/ccpa.t12z.06h.hrap.conus.gb2\n" >> $DATA/job${data}${domain}_missing_24hrccpa_list
      fi
      if [ -s ${COMCCPA}/ccpa.${vday}/06/ccpa.t06z.06h.hrap.conus.gb2 ]; then
         cp ${COMCCPA}/ccpa.${vday}/06/ccpa.t06z.06h.hrap.conus.gb2 $ccpa24/ccpa2
      else
	     echo "Missing file is ${COMCCPA}/ccpa.${vday}/06/ccpa.t06z.06h.hrap.conus.gb2\n" >> $DATA/job${data}${domain}_missing_24hrccpa_list
      fi
      if [ -s ${COMCCPA}/ccpa.${vday}/00/ccpa.t00z.06h.hrap.conus.gb2 ]; then
         cp ${COMCCPA}/ccpa.${vday}/00/ccpa.t00z.06h.hrap.conus.gb2 $ccpa24/ccpa3
      else
	     echo "Missing file is ${COMCCPA}/ccpa.${vday}/00/ccpa.t00z.06h.hrap.conus.gb2\n" >> $DATA/job${data}${domain}_missing_24hrccpa_list
      fi
      if [ -s ${COMCCPA}/ccpa.${prevday}/18/ccpa.t18z.06h.hrap.conus.gb2 ]; then
         cp ${COMCCPA}/ccpa.${prevday}/18/ccpa.t18z.06h.hrap.conus.gb2 $ccpa24/ccpa4
      else
	     echo "Missing file is ${COMCCPA}/ccpa.${prevday}/18/ccpa.t18z.06h.hrap.conus.gb2\n" >> $DATA/job${data}${domain}_missing_24hrccpa_list
      fi
      if [ -s $ccpa24/ccpa1 ] && [ -s $ccpa24/ccpa2 ] && [ -s $ccpa24/ccpa3 ] && [ -s $ccpa24/ccpa4 ] ; then
         ${METPLUS_PATH}/ush/run_metplus.py -c ${PARMevs}/metplus_config/machine.conf -c ${PRECIP_CONF}/PcpCombine_obsCCPA24h_12z.conf
         export err=$?; err_chk
         [[ ! -d ${COMOUTsmall}/precip_mean24 ]] && mkdir -p ${COMOUTsmall}/precip_mean24
	 if [ -s ${WORK}/ccpa.${vday}/ccpa24h.t12z.G240.nc ] && [ $SENDCOM = YES ] ; then
           cp ${WORK}/ccpa.${vday}/ccpa24h.t12z.G240.nc ${COMOUTsmall}/precip_mean24
         fi 

      else
	 echo "WARNING: At least one of ccpa06h files $ccpa24/ccpa? is missing for EVS ${COMPONENT}"
         if [ "$SENDMAIL" = "YES" ] ; then
            export subject="06h CCPA Data Missing for 24h CCPA generation"
            echo "WARNING: At least one of ccpa06h files is missing  for ${VDATE}" > mailmsg
            echo -e "`cat $DATA/job${data}${domain}_missing_24hrccpa_list`" >> mailmsg
            echo "Job ID: $jobid" >> mailmsg
            cat mailmsg | mail -s "$subject" $MAILTO
         fi
      fi
   done

fi

if [ "$data" = "ccpa24h_00z" ] ; then

   export output_base=${WORK}/ccpa.${vday}
   export ccpadir=${WORK}/ccpa.${vday}
   export ccpa24=$ccpadir/ccpa24
   mkdir -p $ccpa24

   export vhours="00"
   for vhr in $vhours ; do
      if [ -s ${COMCCPA}/ccpa.${vday}/00/ccpa.t00z.06h.hrap.conus.gb2 ]; then
         cp ${COMCCPA}/ccpa.${vday}/00/ccpa.t00z.06h.hrap.conus.gb2 $ccpa24/ccpa.f06.grib2
      else
             echo "Missing file is ${COMCCPA}/ccpa.${vday}/00/ccpa.t00z.06h.hrap.conus.gb2\n" >> $DATA/job${data}${domain}_missing_24hrccpa_list
      fi
      if [ -s ${COMCCPA}/ccpa.${prevday}/06/ccpa.t06z.06h.hrap.conus.gb2 ]; then
         cp ${COMCCPA}/ccpa.${prevday}/06/ccpa.t06z.06h.hrap.conus.gb2 $ccpa24/ccpa.f24.grib2
      else
             echo "Missing file is ${COMCCPA}/ccpa.${prevday}/06/ccpa.t06z.06h.hrap.conus.gb2\n" >> $DATA/job${data}${domain}_missing_24hrccpa_list
      fi
      if [ -s ${COMCCPA}/ccpa.${prevday}/12/ccpa.t12z.06h.hrap.conus.gb2 ]; then
         cp ${COMCCPA}/ccpa.${prevday}/12/ccpa.t12z.06h.hrap.conus.gb2 $ccpa24/ccpa.f18.grib2
      else
             echo "Missing file is ${COMCCPA}/ccpa.${prevday}/12/ccpa.t12z.06h.hrap.conus.gb2\n" >> $DATA/job${data}${domain}_missing_24hrccpa_list
      fi
      if [ -s ${COMCCPA}/ccpa.${prevday}/18/ccpa.t18z.06h.hrap.conus.gb2 ]; then
         cp ${COMCCPA}/ccpa.${prevday}/18/ccpa.t18z.06h.hrap.conus.gb2 $ccpa24/ccpa.f12.grib2
      else
             echo "Missing file is ${COMCCPA}/ccpa.${prevday}/18/ccpa.t18z.06h.hrap.conus.gb2\n" >> $DATA/job${data}${domain}_missing_24hrccpa_list
      fi
      if [ -s $ccpa24/ccpa.f06.grib2 ] && [ -s $ccpa24/ccpa.f12.grib2 ] && [ -s $ccpa24/ccpa.f18.grib2 ] && [ -s $ccpa24/ccpa.f24.grib2 ] ; then
         ${METPLUS_PATH}/ush/run_metplus.py -c ${PARMevs}/metplus_config/machine.conf -c ${PRECIP_CONF}/PcpCombine_obsCCPA24h_00z.conf
         export err=$?; err_chk
         [[ ! -d ${COMOUTsmall}/precip_mean24 ]] && mkdir -p ${COMOUTsmall}/precip_mean24
         if [ -s ${WORK}/ccpa.${vday}/ccpa24h.t00z.G240.nc ] && [ $SENDCOM = YES ] ; then
           cp ${WORK}/ccpa.${vday}/ccpa24h.t00z.G240.nc ${COMOUTsmall}/precip_mean24
         fi
      else
         echo "WARNING: At least one of ccpa06h files $ccpa24/ccpa? is missing for EVS ${COMPONENT}"
         if [ "$SENDMAIL" = "YES" ] ; then
            export subject="06h CCPA Data Missing for 24h CCPA generation"
            echo "WARNING: At least one of ccpa06h files is missing  for ${VDATE}" > mailmsg
            echo -e "`cat $DATA/job${data}${domain}_missing_24hrccpa_list`" >> mailmsg
            echo "Job ID: $jobid" >> mailmsg
            cat mailmsg | mail -s "$subject" $MAILTO
         fi
      fi
   done

fi

#**********************************************************************************************************
# For REFS 24hr forecast APCP over CONUS, by using REFS's 3hr APCP data files from MET pcpcombine tool 
# Note: REFS product mean/pmmn, etc only have 1hr, 3hr APCP, but no 24APCP, so need derive their 24hr APCP
#  While product prob files have 1hr, 3hr and 24APCP probability fields, so no need to derive 
#  This is based on validation time is only at 12Z
#  *******************************************************************************************************
if [ "$data" = "arafs_apcp24h_conus" ] ; then

   export domain=conus
   export grid=G227
   export output_base=$WORK/arafs_apcp24h_conus
   export fcyc	
   export vcyc

  typeset -Z3 hhh
  #for vcyc in 12 ; do 
  for vcyc in 00 06 12 18 ; do 
   #export vcyc=12
   obsv_vcyc=${vday}${vcyc}

   export fhr
   export hhh
   for fhr in 24 30 36 42 48 54 60 66 72 78 84 90 96 102 108 112 114 120 ; do
      hhh=$fhr
      fcst_time=`$NDATE -$fhr $obsv_vcyc`
      fyyyymmdd=${fcst_time:0:8}
      fcyc=${fcst_time:8:2}
      mkdir -p $WORK/arafs.${fyyyymmdd}
      export modelpath=${COMARAFS}/arafs.${fyyyymmdd}
      

      arafs=$modelpath/$fcyc/arafs.t${fcyc}z.parent.atm.f${hhh}.grb2
      echo check $arafs file .... 

    if [ -s $arafs ] ; then
         ${METPLUS_PATH}/ush/run_metplus.py -c ${PARMevs}/metplus_config/machine.conf -c ${PRECIP_CONF}/PcpCombine_fcstARAFS_APCP24h.conf
         export err=$?; err_chk
	 if [ -s $output_base/arafs.t${fcyc}z.${grid}.24h.f${hhh}.nc ] ; then
             cp $output_base/arafs.t${fcyc}z.${grid}.24h.f${hhh}.nc $WORK/arafs.${fyyyymmdd}/.
           if [ $SENDCOM = YES ] ; then
	     [[ ! -d ${COMOUTsmall}/precip_mean24 ]] && mkdir -p ${COMOUTsmall}/precip_mean24
             cp $WORK/arafs.${fyyyymmdd}/arafs.t${fcyc}z.${grid}.24h.f${hhh}.nc ${COMOUTsmall}/precip_mean24/arafs.${fyyyymmdd}.t${fcyc}z.${grid}.24h.f${hhh}.nc
	   fi
         fi
     else
       echo $arafs not existing ...
     fi
   done
  done
fi

if [ "$data" = "gfs_apcp24h_conus" ] ; then

   export domain=conus
   export grid=G227
   export output_base=$WORK/gfs_apcp24h_conus
   export fcyc
   export vcyc

  typeset -Z3 hhh
  #for vcyc in 12 ; do 
  for vcyc in 00 06 12 18 ; do
   obsv_vcyc=${vday}${vcyc}

   export fhr
   export hhh
   for fhr in 24 30 36 42 48 54 60 66 72 78 84 90 96 102 108 112 114 120 ; do
      hhh=$fhr
      fcst_time=`$NDATE -$fhr $obsv_vcyc`
      fyyyymmdd=${fcst_time:0:8}
      fcyc=${fcst_time:8:2}
      mkdir -p $WORK/gfs.${fyyyymmdd}
      export modelpath=${COMGFS}/gfs.${fyyyymmdd}/master


      gfs=$modelpath/gfs.t${fcyc}z.apcp_master.f${hhh}.grib2
      echo check $gfs .... 

    if [ -s $gfs ] ; then
         ${METPLUS_PATH}/ush/run_metplus.py -c ${PARMevs}/metplus_config/machine.conf -c ${PRECIP_CONF}/PcpCombine_fcstGFS_APCP24h.conf
         export err=$?; err_chk
         if [ -s $output_base/gfs.t${fcyc}z.${grid}.24h.f${hhh}.nc ] ; then
             cp $output_base/gfs.t${fcyc}z.${grid}.24h.f${hhh}.nc $WORK/gfs.${fyyyymmdd}/.
           if [ $SENDCOM = YES ] ; then
             [[ ! -d ${COMOUTsmall}/precip_mean24 ]] && mkdir -p ${COMOUTsmall}/precip_mean24
             cp $WORK/gfs.${fyyyymmdd}/gfs.t${fcyc}z.${grid}.24h.f${hhh}.nc ${COMOUTsmall}/precip_mean24/gfs.${fyyyymmdd}.t${fcyc}z.${grid}.24h.f${hhh}.nc
           fi
         fi
     else
       echo $gfs not existing ...
     fi
   done
  done
fi


