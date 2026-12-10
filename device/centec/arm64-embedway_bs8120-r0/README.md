# Embedway BS8120-48Y8C (arm64-embedway_bs8120-r0)

Host: Phytium E2000Q (PE2204), 8 GB DDR4, 32 GB eMMC. Switch ASIC: Centec CTC8120 (TsingMa.GX),
48x25G SFP28 + 8x100G QSFP28, connected over PCIe.

## Where the pieces live
| Piece | Location |
|---|---|
| Host dts / dtb | `platform/centec-arm64/phytium-bsp` (deb installs the dtb into `/boot`) |
| FIT config `arm64-embedway_bs8120-r0` | `platform/centec-arm64/sonic_fit.its` |
| Phytium kernel debs | `platform/centec-arm64/kernel-debs`, selected by `phytium-kernel.mk` |
| SAI / DAL debs | `platform/centec-arm64/sai-debs`, selected by `sai.mk` (DAL is lazy-installed for this platform) |

The ONIE platform name must be `arm64-embedway_bs8120-r0`. It is both the device directory name
and the FIT configuration name that U-Boot selects with `bootm $loadaddr#$onie_platform`.

## Not available yet (need Centec / hardware team)
- `datapath.txt` (SerDes lane, polarity and panel map) for CTC8120 on this board. `sai.profile` has the
  key commented out, so SAI uses its built-in default datapath. `BS8120-48y8c/port_config.ini` uses a
  placeholder natural lane order and must be replaced together with the datapath file.
- `board.json`: minimal, optics/LED/temperature threads are disabled.
- Platform driver and `sonic_platform` package (CPLD, fans, PSUs, thermals, SFP sysfs, system EEPROM,
  platform_reboot). The I2C/SPI device map behind the host I2C buses is not documented in the files we have.
  All pmon daemons are therefore skipped in `pmon_daemon_control.json`.
- `fw_env.config`/management MAC from U-Boot env (tsingma-bsp does this for e530 only).
