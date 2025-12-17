#!/bin/bash

EVSscript=/lfs/h2/emc/vpppg/noscrub/binbin.zhou/AR_project/EVS/scripts
#for dd in 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 ; do
#for dd in 01 02 03 04 05 06 ; do
for dd in 06 ; do
  $EVSscript/prep/cam/grab_APCP_from_arafs_and_gfs.sh 2025 12 $dd gfs
done
