#!/bin/bash

module load imagemagick/7.0.8-7
for grid in G240 ; do
gen_vx_mask $grid $grid lat_band.nc -type lat  -thresh 'ge36&&le49.5' -name 'AR_LAT'
gen_vx_mask lat_band.nc lat_band.nc AR_PNNC_$grid.nc -type lon -thresh 'ge-125&&le-117' -intersection -name 'AR_PNNC'
plot_data_plane AR_PNNC_$grid.nc AR_PNNC_$grid.ps 'name="AR_PNNC"; level="(*,*)";'
convert AR_PNNC_$grid.ps -rotate 90 AR_PNNC_$grid.gif

gen_vx_mask $grid $grid lat_band.nc -type lat  -thresh 'ge28&&le39' -name 'AR_LAT'
gen_vx_mask lat_band.nc lat_band.nc AR_SCAN_$grid.nc -type lon -thresh 'ge-122&&le-95' -intersection -name 'AR_SCAN'
plot_data_plane AR_SCAN_$grid.nc AR_SCAN_$grid.ps 'name="AR_SCAN"; level="(*,*)";'
convert AR_SCAN_$grid.ps  -rotate 90  AR_SCAN_$grid.gif

gen_vx_mask $grid $grid lat_band.nc -type lat  -thresh 'ge34&&le40' -name 'AR_LAT'
gen_vx_mask lat_band.nc lat_band.nc AR_CA06_$grid.nc -type lon -thresh 'ge-124&&le-118' -intersection -name 'AR_CA06'
plot_data_plane AR_CA06_$grid.nc AR_CA06_$grid.ps 'name="AR_CA06"; level="(*,*)";'
convert AR_CA06_$grid.ps  -rotate 90  AR_CA06_$grid.gif

gen_vx_mask $grid $grid lat_band.nc -type lat  -thresh 'ge28&&le49.5' -name 'AR_LAT'
gen_vx_mask lat_band.nc lat_band.nc AR_West_$grid.nc -type lon -thresh 'ge-127&&le-107' -intersection -name 'AR_West'
plot_data_plane AR_West_$grid.nc AR_West_$grid.ps 'name="AR_West"; level="(*,*)";'
convert AR_West_$grid.ps  -rotate 90  AR_West_$grid.gif
done
