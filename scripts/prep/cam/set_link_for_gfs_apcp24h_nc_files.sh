#!/bin/ksh
set -x 

init_day=$1
fcyc=00
prep_dir=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/evs/v2.0/prep
gfs_dir=${prep_dir}/gfs/gfs.${init_day}
mkdir -p ${gfs_dir}

typeset -Z3 hhh
for fhr in 24 48 72 96 120 ; do
  valid_day=`$NDATE +$fhr ${init_day}12|cut -c1-8`
  valid_dir=${prep_dir}/cam/atmos.${valid_day}/arafs/precip/precip_mean24
  fhr=`$NHOUR ${valid_day}00 ${init_day}00`
  hhh=$fhr
  ln -sf $valid_dir/gfs.${init_day}.t${fcyc}z.G227.24h.f${hhh}.nc $gfs_dir/gfs.t${fcyc}z.apcp24h.f${hhh}.nc
  hhh=$((hhh+6))
  ln -sf $valid_dir/gfs.${init_day}.t${fcyc}z.G227.24h.f${hhh}.nc $gfs_dir/gfs.t${fcyc}z.apcp24h.f${hhh}.nc
  hhh=$((hhh+6))
  ln -sf $valid_dir/gfs.${init_day}.t${fcyc}z.G227.24h.f${hhh}.nc $gfs_dir/gfs.t${fcyc}z.apcp24h.f${hhh}.nc
  hhh=$((hhh+6))
  ln -sf $valid_dir/gfs.${init_day}.t${fcyc}z.G227.24h.f${hhh}.nc $gfs_dir/gfs.t${fcyc}z.apcp24h.f${hhh}.nc
done

