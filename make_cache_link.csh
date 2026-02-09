#!/bin/tcsh
if ( $#argv < 1 ) then
  echo "usage: ./make_cache_link.csh <run>"
  exit 1
endif

set run = $1
set rn  = `printf "%05d" $run`

mkdir -p cache
/bin/rm -f cache/rsidis_production_${rn}.dat.0

# Heuristic: old VCS/coin runs are 4 digits; RSIDIS runs are 5 digits (24xxx, 25xxx)
if ( $run < 20000 ) then
  set src = /cache/hallc/alphaE/raw/coin_all_${rn}.dat
else
  set src = /cache/hallc/c-rsidis/raw/rsidis_production_${rn}.dat.0
endif

if ( ! -e $src ) then
  echo "Missing raw file: $src"
  exit 2
endif

ln -sf $src cache/rsidis_production_${rn}.dat.0
ls -l cache/rsidis_production_${rn}.dat.0
