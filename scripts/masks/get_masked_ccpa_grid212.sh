ccpa_grid212=ccpa.t00z.grid212.06h.f00.grib2

gen_vx_mask $ccpa_grid212 $ccpa_grid212  mask_grid212_ccpa.nc -type data -mask_field 'name="APCP"; level="A06";' -thresh '!=-9999' -name GRID212_CCPA -v 3
mv mask_grid212_ccpa.nc ../

