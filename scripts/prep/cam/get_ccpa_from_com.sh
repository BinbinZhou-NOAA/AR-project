#!/bin/ksh

dest=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/ARAFS_output/ccpa/v4.2/ccpa.${VDATE}
ccpa_dir=/lfs/h1/ops/prod/com/ccpa/v4.2/ccpa.$VDATE
for cyc in 00 06 12 18 ; do 
 mkdir -p $dest/$cyc	  
 cp $ccpa_dir/${cyc}/ccpa.t${cyc}z.06h.hrap.conus.gb2 $dest/$cyc
done
