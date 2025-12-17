refr184=/ptmpp1/Binbin.Zhou/g2g/RFC2/com/verf/dev/href.20190225/namnest.t00z.grid184.f06.grib2
gen_vx_mask $refr184 $refr184  climo_mask_grid184.nc -type data -mask_field 'name="TMP"; level="Z2";' -thresh '!=-9999' -name GRID184 -v 3

mv climo_mask_grid184.nc ../

refr227=/ptmpp1/Binbin.Zhou/g2g/RFC2/com/verf/dev/href.20190225/namnest.t00z.grid227.f06.grib2
gen_vx_mask $refr227 $refr227  climo_mask_grid227.nc -type data -mask_field 'name="REFC"; level="L0";' -thresh '!=-9999' -name GRID227 -v 3

mv climo_mask_grid227.nc ../

refrAPCP=/ptmpp1/Binbin.Zhou/g2g/RFC2/com/verf/dev/href.20190225/namnest.t00z.apcp.f06.grib2
gen_vx_mask $refrAPCP $refrAPCP  climo_mask_apcp.nc -type data -mask_field 'name="APCP"; level="L0";' -thresh '<=0' -name APCP_MASK -v 3

mv climo_mask_apcp.nc ../

#gen_vx_mask namnest.t18z.grid184.f06.grib2 namnest.t18z.grid184.f06.grib2  climo_mask.nc -type data -mask_field 'name="TMP"; level="Z2";' -thresh '>=-99' -name CLIMO_MASK -v 3

