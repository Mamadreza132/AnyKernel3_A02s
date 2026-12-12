# NOCTURNE AnyKernel3 — Galaxy A02s (SDM450)

Device-specific AnyKernel3 installer for the NOCTURNE kernel targeting the Samsung Galaxy A02s (`a02q`, Snapdragon 450).

## Target device identifiers

The installer checks these product identifiers:

- `a02q`
- `sdm450`

Compatibility still depends on the exact phone variant, firmware, boot image format, and testing on the target device.

## Installer configuration

The tracked `anykernel.sh` is configured directly for this device:

- `BLOCK` is the boot partition's absolute path (`/dev/block/bootdevice/by-name/boot`, as TWRP's own `recovery.fstab` lists it), with fallbacks to `/dev/block/by-name/boot` and to AnyKernel3's own search for `boot`. `IS_SLOT_DEVICE=0;` because the A02s is A-only. `auto` exists for universal zips and is deliberately not used here.
- Device verification stays enabled (`a02q`, `sdm450`).
- Kernel-only install: it unpacks the boot image that is already on the phone, keeps its ramdisk, kernel command line and dtb as they are, and replaces only the kernel (`split_boot` / `flash_boot`).
- `NO_MAGISK_CHECK=1` keeps AnyKernel3's Magisk repatching out of the way, since root comes from the kernel.
- Saves a copy of the current boot image to internal storage (`boot-backup-a02q-<date>.img`) before flashing. If storage is not writable (for example encrypted `/data` in recovery), the install continues without it. To undo an install, flash that file with TWRP: Install > Install Image > Boot.
- Does not install kernel modules (`do.modules=0`).

The upstream build workflow clones this repository at build time and packages the installer as-is. Device-specific installer configuration is maintained here, not patched by the kernel build workflow.

## Packaging

Place the compiled kernel image (`Image.gz-dtb`) in the AnyKernel3 staging directory and package it with the standard AnyKernel3 tools. The NOCTURNE GitHub Actions workflow uses the `AnyKernel3` packing method, leaves module packaging disabled, and refuses to publish a ZIP that contains a dtb, dtbo, `.img` file or kernel module, because AnyKernel3 would flash those to the phone as well.

Do not flash an untested build without a known-good boot image and a recovery method available. A successful build does not guarantee that every A02s variant will boot.

## Credits and license

This repository is based on **AnyKernel3 by osm0sis**. The upstream license and required framework files are retained in this repository; see `LICENSE`.
