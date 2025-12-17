#!/bin/bash 

INITDATE=$1
yyyy=2025
mm=11
for dd in 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 ; do
#for dd in 25 26 27 28 29 30 31 ; do
  INITDATE=$yyyy$mm$dd
  ./set_link_for_gfs_apcp24h_nc_files.sh $INITDATE
done
