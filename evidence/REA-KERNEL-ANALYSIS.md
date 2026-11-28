# REA 1:1 analysis - stock GM21 Plus kernel

Static analysis with REA 6.9.0 of the shipped kernel and its modules. Nothing was executed.

## Kernel image

- Image SHA-256: `1092d01ed9991e6d3c32199e9fb01a3baaa891814fd03b1538458581b5dcc7fe`
- Banner: `Linux version 4.19.191 (nobody@android-build) (Android (6443078 based on r383902) clang version 11.0.1 (https://android.googlesource.com/toolchain/llvm-project b397f81060ce6d701042b782172ed13bee898b79), LLD 11.0.1 (/buildbot/tmp/tmp6_m7QH b397f81060ce6d701042b782172ed13bee898b79)) #1 SMP PREEMPT Tue Dec 5 16:47:17 CST 2023`
- IKCFG: status=present, options=4611, sha256=`ea2d1c3197a7ab7d1209ae5955dfabd077d8df55d2d4516ab675e909d3531b50`, marker offset=16696480, end=16731191
- Evidence ID: `ev_df49024c9cc0c7ffa9911366a59a5e230fb0f91b38f8b3c357e5050995ea6599`

## Stock modules (vermagic = the running kernel's exact version string)

| Module | Bytes | SHA-256 | vermagic | license | Evidence |
|---|---|---|---|---|---|
| bt_drv_connac1x.ko | 88792 | `46d52b96ed0c78b0...` | `4.19.191 SMP preempt mod_unload modversions aarch64` | Dual BSD/GPL | `ev_c37b99d73351bc938...` |
| connfem.ko | 68496 | `015b7df309ebf055...` | `4.19.191 SMP preempt mod_unload modversions aarch64` | GPL | `ev_a4688ee9d1c4cc702...` |
| fmradio_drv_mt6631.ko | 383560 | `756da89f71733ed9...` | `4.19.191 SMP preempt mod_unload modversions aarch64` | GPL | `ev_d7fd99a58856dda35...` |
| fpsgo.ko | 63184 | `52ee47c392e196b0...` | `4.19.191 SMP preempt mod_unload modversions aarch64` | Proprietary | `ev_8ca9c01230fada2ea...` |
| gps_drv.ko | 68464 | `e70550f80c70c52a...` | `4.19.191 SMP preempt mod_unload modversions aarch64` | GPL | `ev_8bd72e219ba103cf1...` |
| met.ko | 4664 | `6ac7b0e5c03a0cc7...` | `4.19.191 SMP preempt mod_unload modversions aarch64` | GPL | `ev_9fd17346a604eee95...` |
| mt6357-accdet.ko | 86584 | `623b468269455e33...` | `4.19.191 SMP preempt mod_unload modversions aarch64` | GPL v2 | `ev_8a6792833de881535...` |
| trace_mmstat.ko | 30624 | `f1f724751da5dd7e...` | `4.19.191 SMP preempt mod_unload modversions aarch64` | GPL | `ev_16232db7d05ce5a79...` |
| wlan_drv_gen4m.ko | 3903136 | `c784326c5cffe887...` | `4.19.191 SMP preempt mod_unload modversions aarch64` | Dual BSD/GPL | `ev_c721558c9366f4b4c...` |
| wmt_chrdev_wifi.ko | 76720 | `8dbf20b550f62b3c...` | `4.19.191 SMP preempt mod_unload modversions aarch64` | Dual BSD/GPL | `ev_59ed732622e07c78b...` |
| wmt_drv.ko | 1611656 | `6e0e0f9379f43ef5...` | `4.19.191 SMP preempt mod_unload modversions aarch64` | GPL | `ev_ab1c5c3f1e7e63b79...` |

## Limitations

- `inspect-firmware-regions`: unavailable (This integration requires Linux and an absolute REA_BINWALK_COMMAND path to the caller-supplied tool)

## 1:1 match with this kernel tree

- `arch/arm64/configs/g510_defconfig` is the complete IKCFG (4611 options) extracted from this Image,
  not a hand-written approximation. The config SHA-256 above is the identity check.
- `arch/arm64/boot/dts/mediatek/g510.dts` is the stock DTB converted to DTS.
- `prebuilt/Image.gz`, `prebuilt/dtb.img`, `prebuilt/dtbo.img` are byte-for-byte copies.
- `vendor_modules/` holds the stock `.ko` files with their original `__versions` CRCs.
- Full machine-readable Evidence: `rea-kernel-full.jsonl`.
