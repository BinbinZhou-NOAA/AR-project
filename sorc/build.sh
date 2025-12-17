#!/bin/bash
set -eux

# User options
BUILD_DEBUG=${BUILD_DEBUG:-NO}
BUILD_CLEAN=${BUILD_CLEAN:-YES}
BUILD_VERBOSE=${BUILD_VERBOSE:-YES}

# Load modules
source ./build.ver
set +x
module reset
module load PrgEnv-intel/${PrgEnvintel_ver}
module load intel/${intel_ver}
module load craype/${craype_ver}
module load cray-mpich/${craympich_ver}
module load cray-pals/${craypals_ver}
module load bacio/${bacio_ver}
module load w3emc/${w3emc_ver}
module load ip/${ip_ver}
module load sp/${sp_ver}
module load g2/${g2_ver}
module load jasper/${jasper_ver}
module load libpng/${libpng_ver}
module load zlib/${zlib_ver}
module list
set -x
w3emc_lib4_name=$(echo ${W3EMC_LIB4##*/})
export W3EMCLIB=$(echo $w3emc_lib4_name | sed -e "s/lib//g" | sed -e "s/\.a//g")
export LIBDIRW3EMC=$(echo $W3EMC_LIB4 | sed -e "s/\/${w3emc_lib4_name}//g")
bacio_lib4_name=$(echo ${BACIO_LIB4##*/})
export BACIOLIB=$(echo $bacio_lib4_name | sed -e "s/lib//g" | sed -e "s/\.a//g")
export LIBDIRBACIO=$(echo $BACIO_LIB4 | sed -e "s/\/${bacio_lib4_name}//g")

# Define compiler and default compiler flags
export FC=ftn
export FFLAGS="-g -traceback"


# Build
if [ -s convert_prate_to_apcp.x ] ; then
 rm convert_prate_to_apcp.x
fi
make VERBOSE=${BUILD_VERBOSE}
mv convert_prate_to_apcp.x ../exec
