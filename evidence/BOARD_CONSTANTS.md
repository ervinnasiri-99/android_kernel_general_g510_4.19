# GM21 Plus (G510) - board constants

Evidence: live rooted Android read (`/proc/cmdline`, `/proc/iomem`, DT `reserved-memory`,
`/sys/class/graphics/fb0`), stock DTB/DTBO, REA of stock kernel.

## Live-confirmed values

| Constant | Value | Source |
|---|---|---|
| KERNEL_PA | 0x40080000 | boot.img header kernel_addr |
| GICD_BASE | 0x0C000000 | stock DTB |
| GICR_BASE | 0x0C100000 (0x200000) | stock DTB |
| TOPRGU_BASE | 0x10007000 | live iomem + DTB |
| TIMER_BASE | 0x10017000 | live iomem + DTB |
| OVL0_BASE | 0x1400b000 | stock DTB |
| DISP_MUTEX_EN / RUN | 0x14001020 / 0x14001024 | stock DTB |
| MSDC0_BASE | 0x11230000 | live cmdline (`soc/11230000.mmc`) + DTB |
| UART_BASE | 0x11020000 | stock DTB |
| PMIC | MT6357 via pwrap@1000d000 | stock DTB |
| PANEL_W/H | 720x1600 (fb 736, stride 2944) | DTBO + live `fb0/stride` |
| LK_FB_BASE | 0x7e250000 | DT `mblock-16-framebuffer/reg`, size 0xfb0000 |
| LK_FB_PITCH | 2944 | live `/sys/class/graphics/fb0/stride` |
| RAMOOPS base | 0x47c90000, size 0xe0000 | live cmdline + DT `mblock-14-pstore/reg` |
| RAMOOPS_CONSOLE | 0x47d1f000 (offset 0x8f000), size 0x40000 | layout derived from reference; confirm with fbdiag |
| RAMOOPS_PMSG | 0x47d60000, size 0x10000 | reserved but **no /dev/pmsg0** (kernel lacks CONFIG_PSTORE_PMSG) |
| MARKER_PA / PANIC_LOG | 0x47d60000 / 0x47d61000 candidate | warm-reset-safe region; confirm with fbdiag phase 2 |
| XNU_PHYS_BASE / SIZE | 0xc0000000 / 0x7ff00000 candidate | live `/proc/iomem` free RAM up to 0x13ff00000 |
| DRAM end | 0x13fffffff, dramc-rk0 @0x13fff0000 | live DT |
| ATF reserved | 0x47d80000, size 0x50000 | live DT |
| TEE secmem | 0x7f400000, size 0x200000 | live DT |
| teei reserved | 0x70000000, size 0x3c00000 | live DT |
| Cores | 8x Cortex-A53, PSCI, reg 0..7 | stock DTB |
| Panel | nt35695B_fhd_dsi_cmd_auo_rt5081_drv, command mode | DTBO |

## Compatibility risks

1. Command-mode DSI panel: framebuffer writes alone may not appear; refresh path needed.
2. No pstore pmsg: boot marker must be written directly to 0x47d60000, not via /dev/pmsg0.
3. BOARD_CONSTANTS candidates for XNU ranges must be verified with fbdiag before flashing.
