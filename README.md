# Kernel - General Mobile GM 21 Plus (G510)

Linux **4.19.191** for MT6765G (Helio G35), reconstructed to match the stock kernel 1:1.

## What is exact (from the shipped phone firmware)

| Artifact | Origin | Identity |
|---|---|---|
| `arch/arm64/configs/g510_defconfig` | complete IKCFG from `boot_a-kernel.Image` | 4611 options, SHA-256 `ea2d1c3197a7ab7d1209ae5955dfabd077d8df55d2d4516ab675e909d3531b50` |
| `arch/arm64/boot/dts/mediatek/g510.dts` | stock DTB converted to DTS | 4072 lines |
| `arch/arm64/boot/dts/mediatek/g510-dtbo.dts` | stock DTBO overlay converted to DTS | 351 nodes |
| `prebuilt/Image`, `Image.gz` | stock boot image | SHA-256 `1092d01ed9991e6d3c32199e9fb01a3baaa891814fd03b1538458581b5dcc7fe` |
| `prebuilt/dtb.img`, `prebuilt/dtbo.img` | stock DTB / DTBO images | byte-for-byte |
| `vendor_modules/*.ko` | stock `vendor/lib/modules` | vermagic `4.19.191 SMP preempt mod_unload modversions aarch64`, original `__versions` CRCs |

REA Evidence IDs and the full machine-readable analysis are in `evidence/`.

## Base source

The upstream source base is the public ALPS generic MT6765 4.19.191 tree
(`CORN-R1/generic_kernel_mediatek_alps_MT6765`, branch `4.19.191_mt6765`). It already carries
`arch/arm64/configs/k65v1_64_bsp_defconfig`, the exact board config name found in the stock
build properties (`out/target/product/k65v1_64_bsp/...`).

## Build

With a LineageOS 19.1 / Android 12 tree:

```bash
# place at kernel/general/g510
export TARGET_KERNEL_CONFIG=g510_defconfig
mka kernel
```

Or standalone (Clang 11 / LLD from the stock banner):

```bash
make ARCH=arm64 CROSS_COMPILE=aarch64-linux-android-      CC=clang CLANG_TRIPLE=aarch64-linux-gnu-      g510_defconfig
make ARCH=arm64 -j$(nproc)
```

The prebuilt Image and stock modules can be used without rebuilding (the device tree's
`TARGET_FORCE_PREBUILT_KERNEL := true` already does this).

## Local manifest

```xml
<project path="kernel/general/g510" name="android_kernel_general_g510_4.19" />
```
