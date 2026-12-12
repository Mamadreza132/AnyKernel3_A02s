### AnyKernel3 Ramdisk Mod Script
## Based on AnyKernel3 by osm0sis @ xda-developers
## NOCTURNE kernel installer for the Samsung Galaxy A02s (a02q, SDM450)

### AnyKernel setup
# global properties
properties() { '
kernel.string=NOCTURNE // Galaxy A02s (SDM450)
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=a02q
device.name2=sdm450
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties


### AnyKernel install
## boot files attributes
boot_attributes() {
set_perm_recursive 0 0 755 644 $RAMDISK/*;
set_perm_recursive 0 0 750 750 $RAMDISK/init* $RAMDISK/sbin;
} # end attributes

# boot shell variables
# The Galaxy A02s (a02q) is A-only with a plain "boot" partition, so these are set
# explicitly instead of "auto" (auto exists for universal zips and also considers
# init_boot/ramdisk partitions and A/B slots, which do not apply here).
# BLOCK is the boot partition's absolute path, as TWRP's own recovery.fstab lists it.
# The two fallbacks only matter if another recovery names it differently; "boot" lets
# AnyKernel3 search the by-name directories itself.
BLOCK=/dev/block/bootdevice/by-name/boot;
[ -e "$BLOCK" ] || BLOCK=/dev/block/by-name/boot;
[ -e "$BLOCK" ] || BLOCK=boot;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;
# Kernel-only zip for a KernelSU-based kernel: never run AnyKernel3's Magisk repatching.
NO_MAGISK_CHECK=1;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;

# Kernel-only install (AnyKernel3's "OG AK mode"): unpack the boot image that is already
# on the phone, keep its ramdisk, kernel command line and dtb as they are, and replace
# only the kernel.
split_boot;

# Best-effort copy of the untouched boot image, so a failed boot can be undone from
# recovery with "Install > Install Image > Boot". Never aborts the install.
backup_done=0;
for dir in /data/media/0 /sdcard; do
  if [ "$backup_done" != 1 ] && [ -d "$dir" ] && [ -w "$dir" ]; then
    backup="$dir/boot-backup-a02q-$(date +%Y%m%d-%H%M%S 2>/dev/null).img";
    if cp -f $BOOTIMG "$backup" 2>/dev/null; then
      backup_done=1;
      ui_print " " "Boot backup saved: $backup";
    fi;
  fi;
done;
[ "$backup_done" == 1 ] || ui_print " " "Boot backup skipped (storage not writable).";

flash_boot;
## end boot install
