# GM21 Plus (G510) - mtkloader board constants

Evidence: stock ROM `C:/Users/Ervin/Desktop/GM21-Plus-G510`, REA on `boot_a-kernel.Image`,
stock DTB/DTBO dumps under `trees/dtb/` and `trees/dtbo/`.
Reference: official HakiOS MTK porting doc `docs/mtk-porting.md` @ a962798.

## Confirmed from stock device tree

| Constant | Value | Source |
|---|---|---|
| KERNEL_PA | 0x40080000 | boot.img header kernel_addr |
| GICD_BASE | 0x0C000000 | DTB interrupt-controller@0c000000 |
| GICR_BASE | 0x0C100000 (size 0x200000) | same node reg[1] |
| TOPRGU_BASE | 0x10007000 | DTB toprgu@10007000 |
| TIMER_BASE | 0x10017000 | DTB timer@10017000 |
| OVL0_BASE | 0x1400b000 | DTB disp_ovl0@1400b000 |
| DISP_MUTEX_EN | 0x14001020 | disp_mutex0@14001000 + 0x20 |
| DISP_MUTEX_RUN | 0x14001024 | same + 0x24 |
| MSDC0_BASE | 0x11230000 | DTB msdc@11230000 (index 0, 8-bit, eMMC) |
| UART_BASE | 0x11020000 | DTB serial@11020000 (NOT 0x11002000 of MT6768) |
| PMIC | MT6357 via pwrap@1000d000 | DTB main_pmic |
| PANEL_W / PANEL_H | 720 / 1600 | DTBO tpd-resolution 0x2d0 x 0x640 |
| Touch | FocalTech / Novatek (I2C/SPI) | DTBO fragments 36/56/63 |
| CPU cores | 8x Cortex-A53, reg 0..7, PSCI | DTB cpus {} |
| Panel driver | nt35695B_fhd_dsi_cmd_auo_rt5081_drv | DTBO atag,videolfb-lcmname |
| Panel mode | **command mode DSI** | `_cmd_` in panel name |

## Confirmed by REA (stock Linux 4.19.191 kernel, built-in IKCFG)

- CONFIG_PSTORE=y
- CONFIG_PSTORE_RAM=y
- CONFIG_PSTORE_CONSOLE=y
- CONFIG_PSTORE_PMSG=**not set**  -> the official loader's pmsg boot marker
  (`DARWIN-REDWOOD:BOOT-XNU`) and host-log channel do not exist as-is on this
  stock ROM. Need a replacement marker/log path (e.g. a reserved DRAM word
  written by a rooted Android helper, plus ramoops console for the log).
- CONFIG_MTK_EMMC_SUPPORT=y (eMMC on MSDC0, LK leaves the card ready)

## NOT in stock DTB (need live device reads as root)

These are the values the official doc says to read from Android before writing any code:

- RAMOOPS_CONSOLE / RAMOOPS_CONSOLE_SIZE  (check `/sys/fs/pstore/console-ramoops-0`)
- RAMOOPS_PMSG / RAMOOPS_PMSG_SIZE        (likely absent, see above)
- XNU_PHYS_BASE / XNU_MEM_SIZE            (`/proc/iomem`, reserved-memory)
- MARKER_PA / PANIC_LOG_BASE              (must survive warm reset; fbdiag phase 2)
- LK_FB_BASE / LK_FB_PITCH                (fbdiag reads OVL0 L0 address/pitch)
- SYSTEM_PART name                        (choose a new partition, e.g. xnusys)
- core_order[]                            (all cores are A53; order 0..7 likely, verify)
- APMIXED_BASE / ARMPLL_CON1 / BIG_MHZ     (single cluster; may not be needed)

## Compatibility risks found

1. **Command-mode panel.** The X6826B reference panel is video mode: OVL0 scans
   LK's framebuffer continuously. This phone's panel is command mode; pixels
   written into the framebuffer do not appear until a refresh/TE is triggered.
   Framebuffer console and iOS drawing need a different strategy (trigger DSI
   command-mode refresh, or keep LK's own update path alive).
2. **No pstore pmsg.** Boot-request and host-log channel must be redesigned.
3. **A53 / ARMv8.0.** No PAN, no EL0 SVE; the previous session's black screens
   came from touching the old UEFI loader path, not from these board constants.
4. **pstore console presence must be verified live** before any XNU build.

## Work order (official doc, adapted)

1. fbdiag: phase 1 writes to ramoops console + panel; check pstore after reboot.
   Phase 2 after watchdog reset tells whether DRAM survives -> MARKER_PA.
2. mtkloader with MSDC_TEST=1: eMMC read test, GPT with partition names.
3. TIMER_PROBE=1: GIC setup, EOImode clear on boot core, timer taken.
4. Kernel payload: checkpoints, then memory/DT, cores, root, panel, touch.

No flash until steps 1-3 pass in the pstore log.
