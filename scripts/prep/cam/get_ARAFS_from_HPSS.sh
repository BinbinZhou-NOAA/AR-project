#!/bin/bash
set -x 

INITDATE=$1
fcyc=$2
output=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/ARAFS_output/ARAFS_NRT_2025/arafs.${INITDATE}/${fcyc}
if [ ! -d $output ] ; then
 mkdir -p $output
fi 
cd $output
htar -xf /NCEPDEV/emc-climate/5year/xingren.wu/Gaea/ARAFS/E4/arafs.${INITDATE}${fcyc}.grb2.tar

