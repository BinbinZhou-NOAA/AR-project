gen_vx_mask fv3.t00z.0p50.f12.grib2 fv3.t00z.0p50.f12.grib2 lat_SHM.nc -type lat -thresh '>=-82.5&&<=-20' -name 'SHM'

gen_vx_mask fv3.t00z.0p50.f12.grib2 fv3.t00z.0p50.f12.grib2 lat_NHM.nc -type lat -thresh '>=20&&<=82.5' -name 'NHM'

gen_vx_mask fv3.t00z.0p50.f12.grib2 fv3.t00z.0p50.f12.grib2 lat_TRP.nc -type lat -thresh '>=-20&&<=20' -name 'TRP'

gen_vx_mask fv3.t00z.0p50.f12.grib2 fv3.t00z.0p50.f12.grib2 lat_SPR.nc -type lat -thresh '>=-90&&<=-60' -name 'SPR'

gen_vx_mask fv3.t00z.0p50.f12.grib2 fv3.t00z.0p50.f12.grib2 lat_NPR.nc -type lat -thresh '>=60&&<=90' -name 'NPR'

gen_vx_mask fv3.t00z.0p50.f12.grib2 fv3.t00z.0p50.f12.grib2 lat_band.nc -type lat -thresh 'ge20&&le62.5'
gen_vx_mask lat_band.nc lat_band.nc lat_NAM.nc -type lon -thresh 'ge-140&&le-50' -intersection -name 'NAM'

gen_vx_mask fv3.t00z.0p50.f12.grib2 fv3.t00z.0p50.f12.grib2 lat_band.nc -type lat -thresh 'ge30&&le80'
gen_vx_mask lat_band.nc lat_band.nc lat_EUR.nc -type lon -thresh 'ge0&&le30' -intersection -name 'EUR'

gen_vx_mask fv3.t00z.0p50.f12.grib2 fv3.t00z.0p50.f12.grib2 lat_band.nc -type lat -thresh 'ge10&&le80'
gen_vx_mask lat_band.nc lat_band.nc lat_ASA.nc -type lon -thresh 'ge42.5&&le137' -intersection -name 'ASA'

gen_vx_mask fv3.t00z.0p50.f12.grib2 fv3.t00z.0p50.f12.grib2 lat_band.nc -type lat -thresh 'ge-55&&le-10'
gen_vx_mask lat_band.nc lat_band.nc lat_AUS.nc -type lon -thresh 'ge90&&le180' -intersection -name 'AUS'

gen_vx_mask fv3.t00z.0p50.f12.grib2 fv3.t00z.0p50.f12.grib2 lat_band.nc -type lat -thresh 'ge55&&le72'
gen_vx_mask lat_band.nc lat_band.nc lat_ALK.nc -type lon -thresh 'ge-171&&le-139' -intersection -name 'ALK'

#How to generate plot from a polygon(*.nc) file

plot_data_plane lat_NHM.nc lat_NHM.ps 'name="NHM"; level="(*,*)";'
plot_data_plane lat_SHM.nc lat_SHM.ps 'name="SHM"; level="(*,*)";'
plot_data_plane lat_NAM.nc lat_NAM.ps 'name="NAM"; level="(*,*)";'    
plot_data_plane lat_EUR.nc lat_EUR.ps 'name="EUR"; level="(*,*)";'
plot_data_plane lat_AUS.nc lat_AUS.ps 'name="AUS"; level="(*,*)";'
plot_data_plane lat_ASA.nc lat_ASA.ps 'name="ASA"; level="(*,*)";'
plot_data_plane lat_TRP.nc lat_TRP.ps 'name="TRP"; level="(*,*)";'
plot_data_plane lat_SPR.nc lat_SPR.ps 'name="SPR"; level="(*,*)";'
plot_data_plane lat_NPR.nc lat_NPR.ps 'name="NPR"; level="(*,*)";'
plot_data_plane lat_ALK.nc lat_ALK.ps 'name="ALK"; level="(*,*)";'
