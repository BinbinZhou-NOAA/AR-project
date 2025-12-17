#!/bin/ksh
set -x 

valid_day=$1
prep_dir=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/evs/v2.0/prep
typeset -Z3 hhh
ccpa_dir=${prep_dir}/ccpa/ccpa.${valid_day}
mkdir -p $ccpa_dir
valid_dir=${prep_dir}/cam/atmos.${valid_day}/arafs/precip/precip_mean24
ln -sf ${valid_dir}/ccpa24h.t00z.G240.nc ${ccpa_dir}/ccpa.t00z.24h.nc 
ln -sf ${valid_dir}/ccpa24h.t12z.G240.nc ${ccpa_dir}/ccpa.t12z.24h.nc 

