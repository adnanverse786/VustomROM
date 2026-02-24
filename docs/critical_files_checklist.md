# DexOS Critical Files Checklist

## Required images
- boot.img
- recovery.img
- vbmeta.img
- dtbo.img
- vendor_boot.img (if required)
- super.img / dynamic partitions payload

## Required logical partitions
- system
- vendor
- product
- system_ext
- odm (if used)

## Firmware blobs (device specific)
- modem/NON-HLOS.bin
- bluetooth firmware
- dsp firmware
- tz / xbl / abl / hyp chain

## DexOS custom components
- DexShutter app
- DexGameSpace app
- init.dexos.rc + init.dexos.performance.rc
- dexos_system.prop
- bootanimation.zip (from generator script)
