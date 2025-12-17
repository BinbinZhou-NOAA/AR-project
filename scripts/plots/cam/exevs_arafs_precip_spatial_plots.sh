#!/bin/ksh
#*******************************************************************************
# Purpose: setup environment, paths, and run the arafs precip spatial map plotting 
#           python script
# Last updated: 05/30/2024, Binbin Zhou Lynker@EMC/NCEP
#******************************************************************************
set -x 

cd $DATA

export machine=${machine:-"WCOSS2"}

export VERIF_CASE=grid2grid
export evs_run_mode=production
export plot_verbosity=INFO
export JOB_GROUP=plot
export VERIF_TYPE=precip
export job_var=24hrAccumMaps
export fhr_start=$START_FHR
export fhr_end=$END_FHR
export fhr_inc=24
export valid_hr_start=$vcyc
export valid_hr_end=$vcyc
export valid_hr_inc=24
export init_hr_start=$fcyc
export init_hr_end=$fcyc
export init_hr_inc=24
export cyc=$vcyc
export model_list='arafs gfs'
export model_plot_name_list='arafs gfs' 
export obs_name=24hrCCPA
export event_equalization=NO
export start_date=$VDATE
export end_date=$VDATE
export date_type=VALID
export fcst_var_name=APCP
export fcst_var_level_list='A24'
export fcst_var_thresh_list='NA'
export obs_var_name=APCP
export obs_var_level_list='A24'
export obs_var_thresh_list='NA'
export interp_method=NEAREST
export interp_points_list='1'
export line_type=SL1L2
export stat=FBAR
export vx_mask
export grid=G227
export plots_list=precip_spatial_map
export job_name=SL1L2/FBAR/24hrAccumMaps/CONUS/precip_spatial_map

mkdir -p $DATA/grid2grid_plots/plot_output/atmos.${VDATE}/logs

#*************************************************************
# Virtual link the arafs's stat data files of last 31/90 days
#*************************************************************

for model in $model_list ; do
    MODEL=`echo $model | tr '[a-z]' '[A-Z]'`	
    target=$DATA/grid2grid_plots/data/$model
    mkdir -p $target
    typeset -Z3 hhh

    fhr=$START_FHR
    while [ $fhr -le $END_FHR ] ; do
     hhh=$fhr
     ln -sf $EVSINapcp24mean/${model}.${INITDATE}.t${fcyc}z.${grid}.24h.f${hhh}.nc  $target/${model}_precip_24hrAccum_init${INITDATE}${fcyc}_fhr${hhh}.nc
     fhr=$((fhr+6))
    done
done

target=$DATA/grid2grid_plots/data/ccpa
mkdir -p $target
ln -sf $EVSINapcp24mean/ccpa24h.t${vcyc}z.G240.nc  $target/ccpa_precip_24hrAccum_valid${VDATE}${vcyc}.nc


#**************************************
# Run spatial map python scripts
# *************************************
for vx_mask in CONUS CONUS_West AKCONUS ; do
  python $USHevs/cam/ush_arafs_plot_py/arafs_atmos_plots.py
  export err=$?; err_chk
done


