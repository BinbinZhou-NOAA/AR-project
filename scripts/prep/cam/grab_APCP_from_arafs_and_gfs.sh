#!/bin/ksh
set -x

yyyy=$1
mm=$2
dd=$3
cyc=$4
model=$5

if [ $model = arafs ] ; then
 #get original arafs file either from Xingren or from HPSS
 #get_ARAFS_from_HPSS.sh $yyyymmdd 
 #Note: $yyyymmdd is INITDATE
 #Retrieve APCP from original arafs files  
 arafs_model_dir=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/ARAFS_output
 dest_dir=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/ARAFS_output

 source=${arafs_model_dir}/ARAFS_NRT_${yyyy}/${model}.${yyyy}${mm}${dd}/${cyc}
 dest_dir=${source}
 mkdir -p $dest_dir
 typeset -Z3 hhh
 for fhr in 3 6 9 12 15 18 21 24 27 30 33 36 39 42 45 48 51 54 57 60 63 66 69 72 75 78 81 84 87 90 93 96 99 102 105 108 111 114 117 120 ; do
   hhh=$fhr	
   file=$source/${model}.${yyyy}${mm}${dd}${cyc}.f${hhh}.grb2
   echo processing $file .............................
   output=${dest_dir}/${model}.t${cyc}z.parent.atm.f${hhh}.grb2
   fhr_3=$((fhr-3))
   string="APCP:surface:${fhr_3}-${fhr} hour acc fcst"
   echo "      string=$string"
   $WGRIB2 $file|grep "$string"|$WGRIB2 -i $file -grib $output
   echo $output done!
   #if [ -s $output ] ; then
   #  rm -f $file
   #fi 
 done  
fi

if [ $model = gfs ] ; then
  EXECevs=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/EVS/exec
  #EXECevs=$HOMEevs/exec
  convert_to_gb2='yes'
  convert_to_apcp='yes'
  day=$yyyy$mm$dd
  #NOTE $yyyy$mm$dd is INITDATE
  master_dir=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/ARAFS_output/ARAFS_NRT_${yyyy}/gfs.${day}/master
  mkdir -p $master_dir

  if [ $convert_to_gb2 = yes ] ; then
    typeset -Z3 hhh
    nfhr=120
    n=6
    flux_dir=/lfs/h2/emc/vpppg/noscrub/emc.vpppg/verification/global/archive/model_data/gfs
    while [ $n -le $nfhr ] ; do
      hhh=$n
      if [ $n -lt 10 ] ; then
        fhr=0$n
      else
        fhr=$n
      fi
      flux=$flux_dir/flxf${fhr}.gfs.${day}${cyc}
      out=$master_dir/gfs.t${cyc}z.prate_master.f${hhh}.grib2
      echo $flux  -> $out
      cnvgrib -g12 $flux $out 
      n=$((n+6))
    done
  fi 

  if [ $convert_to_apcp = yes ] ; then
   cd $master_dir 
   for fhr in 006 012 018 024 030 036 042 048 054 060 066 072 078 084 090 096 102 108 114 120 ; do
     echo "$cyc $fhr"|$EXECevs/convert_prate_to_apcp.x
   done
  fi
fi 

