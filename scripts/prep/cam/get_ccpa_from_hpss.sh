#!/bin/ksh

yyyy=${VDATE:0:4}
mm=${VDATE:4:2}
hpss=/NCEPPROD/hpssprod/runhistory
dest=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/ARAFS_output/ccpa/v4.2/ccpa.${VDATE}
mkdir -p $dest
for cyc in 00 06 12 18 ; do 
  tar_file=$hpss/rh${yyyy}/${yyyy}${mm}/${VDATE}/com_ccpa_v4.2_ccpa.${VDATE}.tar 
  echo tar_file=$tar_file
  htar -xvf $tar_file ./${cyc}/ccpa.t${cyc}z.06h.hrap.conus.gb2
  mv ./${cyc} $dest
done
