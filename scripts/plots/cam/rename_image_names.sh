#!/bin/ksh
set -x 
typeset -Z3 hhh

domain=$1
fcyc=00
COMOUTfinal=$COMOUT/plots.$INITDATE
mkdir -p $COMOUTfinal
for VDATE in $ALL_VDATE ; do  
  for vcyc in 00 12 ; do
      START_FHR=`$NHOUR $VDATE$vcyc ${INITDATE}$fcyc`
      END_FHR=$START_FHR

      working=$DATA/grid2grid_plots/plot_output/atmos.${VDATE}/precip/SL1L2_FBAR_24hrAccumMaps_CONUS_precip_spatial_map/images
      cd $working 

      #FOR ARAFS and GFS images
      for model in arafs gfs ; do
       fhr=$START_FHR
        while [ $fhr -le $END_FHR ] ; do
          hhh=$fhr
          origin_image=Precip.${model}.${VDATE}${vcyc}.F${hhh}.${domain}.gif
          new_image=Precip.${model}.${INITDATE}${fcyc}.F${hhh}.${domain}.gif

	  if [ $domain = conus_west ] ; then
             magick $origin_image -gravity West -chop 300x0 -gravity East -chop 300x0 +repage $COMOUTfinal/$new_image
	  else
	     cp Precip.${model}.${VDATE}${vcyc}.F${hhh}.${domain}.gif $COMOUTfinal/Precip.${model}.${INITDATE}${fcyc}.F${hhh}.${domain}.gif
	  fi

          fhr=$((fhr+12))

        done
      done

       #FOR CCPA image 
       origin_image=Precip.ccpa.${VDATE}${vcyc}.F000.${domain}.gif
       fhr=`$NHOUR ${VDATE}${vcyc} ${INITDATE}${fcyc}`
       hhh=$fhr
       new_image=Precip.ccpa.${INITDATE}${fcyc}.F${hhh}.${domain}.gif

       if [ $domain = conus_west ] ; then
            magick $origin_image -gravity West -chop 300x0 -gravity East -chop 300x0 +repage $COMOUTfinal/${new_image}
       else
            cp $origin_image $COMOUTfinal/$new_image
       fi

  done
done

cd $COMOUTfinal
if [ -s $COMOUTfinal/*${INITDATE}${fcyc}*.gif ] ; then
 tar -cvf $COMOUTfinal/evs.plots.arafs.precip_24h.spatial.map.${INITDATE}${fcyc}.tar *${INITDATE}${fcyc}*.gif
fi




