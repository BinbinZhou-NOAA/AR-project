#!/bin/ksh
#************************************************************************************
#  Purpose: Generate gfs precip poe and sub-jobs files
#  Last update: 
#      11/26/2025, first version by Binbin Zhou Lynker@EMC/NCEP
#***********************************************************************************
set -x 

#*******************************************
# Build POE script to collect sub-jobs 
#******************************************
cd $DATA/scripts
>run_all_gfs_poe.sh


for obsvtype in ccpa ; do

  for prod in precip ; do

	  
    acum="24h"

    for acc in $acum  ; do

      obsv=$obsvtype$acc

         PROD=`echo $prod | tr '[a-z]' '[A-Z]'`

         export MODEL=GFS_${PROD}

         #************************************
         # Build sub-jobs
         # ***********************************

         export vhrs="00 12"
         export modelpath=$COMGFS

	 for vhr in $vhrs; do
           if [ $vhr = 00 ] ; then
	     #for GFS only initiated at 00Z 
	     export fhrs="24 48 72 96 120"
           elif [ $vhr = 12 ] ; then
	     #for GFS only initiated at 12Z 
	     export fhrs="36 60 84 108"
	   fi
	   #for GFS only initiated at 00Z and 12Z
	   #export fhrs="24 36 48 60 72 84 96 108 120"

	  typeset -Z3 fhr 
          for fhr in $fhrs; do

               >run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
               
	       
             #########################################################################################
             # Restart check: 
	     #       check if this  sub-task has been completed in the previous run
             #       if not, do this sub-task, and mark it is completed after it is done
             #       if yes, skip this task
             #########################################################################################
             if [ ! -e  $COMOUTrestart/${prod}/run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.completed ] ; then

               ihr=`$NDATE -$fhr $VDATE$vhr|cut -c 9-10`
               iday=`$NDATE -$fhr $VDATE$vhr|cut -c 1-8`
            
	       #Check if input fcst and input_obsv files are available 
	       input_fcst=${COMGFS}/gfs.${iday}/gfs.t${ihr}z.apcp24h.f${fhr}.nc

	       input_obsv=${COMCCPA}/ccpa.${VDATE}/ccpa.t${vhr}z.24h.nc

               if [ -s $input_fcst ] && [ -s $input_obsv ] ; then 

                  echo  "#!/bin/ksh" >>run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
                  echo  "set -x" >>run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
               
 	          echo  "export vbeg=$vhr" >>run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
 	          echo  "export vend=$vhr" >>run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
 	          echo  "export valid_increment=3600" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
                  echo  "export lead='$fhr'" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
 
                  echo "export MODEL=GFS_${PROD}" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
                  echo "export model=GFS_${PROD}" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
 
                  mkdir -p  ${COMOUTsmall}/${MODEL}
                  mkdir -p  ${all_stats}/${MODEL}
                  echo  "export output_base=$WORK/precip/run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
                  echo  "export obsv=${obsv}" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
                  echo  "export obsvpath=$COMCCPA" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
                  echo  "export OBTYPE=${obsv}" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh 
                  echo  "export thresh='ge0.254, ge6.35, ge12.7, ge25.4, ge50.8, ge76.2, ge101.6, ge152.4'" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
       
                  echo  "export modelhead=gfs" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
                  echo  "export modelpath=$COMGFS" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh

                  echo  "export verif_grid='' " >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh

		  echo  "export verif_poly='${maskpath}/Bukovsky_G212_CONUS.nc, ${maskpath}/Bukovsky_G212_CONUS_East.nc, ${maskpath}/Bukovsky_G212_CONUS_West.nc, ${maskpath}/Bukovsky_G212_CONUS_South.nc, ${maskpath}/Bukovsky_G212_CONUS_Central.nc, ${maskpath}/AR_PNNC.nc, ${maskpath}/AR_CA06.nc, ${maskpath}/AR_SCAN.nc, ${maskpath}/AR_West.nc' " >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
                  echo  "${METPLUS_PATH}/ush/run_metplus.py -c  ${PARMevs}/metplus_config/machine.conf -c ${PRECIP_CONF}/GridStat_fcstGFS_obsCCPA_NBH.conf " >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
                  echo "  export err=\$?; err_chk" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh

		  echo  "export verif_poly='${maskpath}/Bukovsky_G240_CONUS.nc, ${maskpath}/Bukovsky_G240_CONUS_East.nc, ${maskpath}/Bukovsky_G240_CONUS_West.nc, ${maskpath}/Bukovsky_G240_CONUS_South.nc, ${maskpath}/Bukovsky_G240_CONUS_Central.nc, ${maskpath}/AR_PNNC.nc, ${maskpath}/AR_CA06.nc, ${maskpath}/AR_SCAN.nc, ${maskpath}/AR_West.nc' " >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
                  echo  "${METPLUS_PATH}/ush/run_metplus.py -c  ${PARMevs}/metplus_config/machine.conf -c ${PRECIP_CONF}/GridStat_fcstGFS_obsCCPA_CTC.conf " >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
                  echo "  export err=\$?; err_chk" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh

		  echo "  cp \$output_base/stat/${MODEL}/*_${vhr}0000V.stat $all_stats/${MODEL}" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh

	          #Copy stat files to COMOUT:
	          echo "if [ $SENDCOM = YES ] ; then" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh 
                  echo "   cp $all_stats/${MODEL}/*_${vhr}0000V.stat $COMOUTsmall/${MODEL}" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
		  echo "fi" >> run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh

                  chmod +x run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh
                  echo "${DATA}/scripts/run_gfs_${prod}.${obsv}.f${fhr}.v${vhr}.sh" >> run_all_gfs_poe.sh
         
	       else 
		  echo "Either $input_fcst or  $input_obsv is missing"
               fi #end if check input files
	      
	     fi #end if check restart

            done #end of vhr
            
         done #end of fhr

      done #end of prod

   done  #end of obsv

done # end of domain 
chmod 775 run_all_gfs_poe.sh
export err=$?; err_chk
