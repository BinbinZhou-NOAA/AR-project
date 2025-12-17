#!/bin/bash 

VDATE=$1
yyyy=2025
mm=10
for dd in 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 ; do
for dd in 26 27 28 29 30 31; do
  VDATE=$yyyy$mm$dd
  ./set_link_for_ccpa_24h_nc_files.sh $VDATE
done
