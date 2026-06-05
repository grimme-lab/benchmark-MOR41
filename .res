#!/bin/bash
# M.C./M.S./A.H. 02/2017
# T = def2-TZVPP
# Q = def2-QZVPP
# Neese/Valeev CBS extrapolation
# TightPNO settings (ORCA 4.0)
# reaction 5 and 37: CCSD(T)/aug-cc-pwCVTZ
if [ -z "$TMER" ]; then
  tmer=tmer2++
else
  tmer=$TMER
fi

f=$1       # Method name (name of subdirectory containing energy/coordinate files)
w=${2:-0}  # Method index (defaults to 0: turbomole energy file)

$tmer  MOR41/{ED01/$f,CO/$f,PR01/$f}             x  -1 -1 1    $w  -43.07  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED02/$f,CO/$f,PR02/$f}             x  -1 -1 1    $w  -46.57  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED03/$f,CO/$f,PR03/$f}             x  -1 -1 1    $w  -27.58  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED04/$f,CO/$f,PR04/$f}             x  -1 -1 1    $w  -62.55  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED05/$f,CO/$f,PR05/$f}             x  -1 -1 1    $w    3.70  # CCSD(T)/aug-cc-pwCVTZ
$tmer  MOR41/{ED01/$f,H2/$f,PR06/$f}             x  -1 -1 1    $w  -23.15  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED07/$f,H2/$f,PR07/$f}             x  -1 -1 1    $w  -16.21  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED08/$f,H2/$f,PR08/$f}             x  -1 -1 1    $w  -17.25  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED09/$f,H2/$f,PR09/$f}             x  -1 -1 1    $w  -18.75  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED10/$f,C3H8/$f,PR10/$f}           x  -1 -1 1    $w  -22.64  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED11/$f,C2H6/$f,PR11/$f}           x  -1 -1 1    $w   26.97  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED01/$f,C2H4/$f,PR12/$f}           x  -1 -1 1    $w  -29.80  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED13/$f,C2H4/$f,PR13/$f}           x  -1 -1 1    $w  -43.17  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED14/$f,COD/$f,PR14/$f}            x  -1 -1 1    $w  -51.98  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED15/$f,CO2/$f,PR15/$f}            x  -1 -1 1    $w   -4.08  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED16a/$f,ED16b/$f,PR16/$f}         x  -1 -1 1    $w  -39.78  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED17/$f,MeOH/$f,PR17/$f}           x  -1 -1 1    $w  -16.08  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED18/$f,MeI/$f,PR18/$f}            x  -1 -1 1    $w  -34.21  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED18/$f,AcI/$f,PR19/$f}            x  -1 -1 1    $w  -40.08  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED18/$f,AcCl/$f,PR20/$f}           x  -1 -1 1    $w  -30.20  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED21/$f,MeI/$f,PR21/$f}            x  -1 -1 1    $w  -15.10  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED22/$f,I2/$f,PR22/$f}             x  -1 -1 1    $w  -35.85  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED18/$f,I2/$f,PR23/$f}             x  -1 -1 1    $w  -55.03  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED24/$f,PCy3/$f,PR24/$f}           x  -1 -1 1    $w  -41.58  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED25/$f,PCy3/$f,PR25/$f}           x  -1 -1 1    $w  -45.90  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED26/$f,PMe3/$f,PR26/$f,COD/$f}    x  -1 -2 1 1  $w  -36.39  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED26/$f,ED27/$f,PR27/$f,COD/$f}    x  -1 -1 1 1  $w  -21.79  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED26/$f,ED28/$f,PR28/$f,COD/$f}    x  -1 -1 1 1  $w  -36.29  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED29/$f,ED28/$f,PR29/$f,COD/$f}    x  -1 -1 1 1  $w  -28.28  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED29/$f,ED30/$f,PR30/$f,COD/$f}    x  -1 -1 1 1  $w  -14.89  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED29/$f,ED31/$f,PR31/$f,COD/$f}    x  -1 -1 1 1  $w  -29.89  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED32/$f,COD/$f,PR32/$f,C2H4/$f}    x  -1 -1 1 2  $w   -1.85  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED33/$f,PhOH/$f,PR33/$f,C2H4/$f}   x  -1 -1 1 1  $w  -10.71  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED33/$f,PhSH/$f,PR34/$f,C2H4/$f}   x  -1 -1 1 1  $w  -25.65  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED33/$f,PhSeH/$f,PR35/$f,C2H4/$f}  x  -1 -1 1 1  $w  -30.86  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED36/$f,I2/$f,PR36/$f,C2H4/$f}     x  -1 -1 1 1  $w  -39.83  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED37/$f,MeCN/$f,PR37/$f,Bz/$f}     x  -1 -3 1 1  $w  -14.03  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED37/$f,PMe3/$f,PR38/$f,Bz/$f}     x  -1 -3 1 1  $w  -64.39  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED39/$f,PR39/$f}                   x  -2 1       $w  -63.92  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED40a/$f,ED40b/$f,PR40/$f}         x  -1 -1 1    $w  -65.84  # DLPNO-CCSD(T)/CBS(T->Q)
$tmer  MOR41/{ED41/$f,PR41/$f}                   x  -1 1       $w   -3.24  # DLPNO-CCSD(T)/CBS(T->Q)
