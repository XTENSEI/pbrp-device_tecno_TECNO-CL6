# OrangeFox Recovery for TECNO CAMON 30 4G (CL6)

OrangeFox 14.1 recovery for the TECNO CAMON 30 4G (TECNO CL6).

> [!WARNING]
> Built for Android 16 firmware and the stock 6.12 kernel. Older firmware is not supported.

## Device information

| Item | Details |
|---|---|
| Device | TECNO CAMON 30 4G |
| Codename | `CL6` (`TECNO-CL6`) |
| SoC | MediaTek Helio G99 (MT6789) |
| Display | AMOLED, 1080x2436, 480 dpi |
| Partition layout | Virtual A/B with dynamic partitions (EROFS) |
| Recovery image | `vendor_boot.img` |
| Build target | `twrp_CL6-ap2a-eng` |

## Working features

- [x] Recovery boot
- [x] Touchscreen
- [x] FBE decryption
- [x] ADB and ADB sideload
- [x] Fastbootd and A/B slot switching
- [?] Backup and restore
- [?] Vibration
- [?] Flashlight

## Clone

```bash
git clone -b fox-14.1 https://github.com/XTENSEI/pbrp-device_tecno_TECNO-CL6 \
    device/tecno/CL6
```

`vendorsetup.sh` sets the OrangeFox build variables and applies the source patches.

## Build

```bash
export ALLOW_MISSING_DEPENDENCIES=true
source build/envsetup.sh
lunch twrp_CL6-ap2a-eng
mka adbd vendorbootimage
```

The image is `out/target/product/CL6/vendor_boot.img`.

## Flash

The bootloader must be unlocked. Back up the stock `vendor_boot.img` before flashing.
Use the raw `vendor_boot.img`, not the zip and not a zip file renamed to `.img`.

```bash
fastboot flash vendor_boot out/target/product/CL6/vendor_boot.img
fastboot reboot recovery
```

If the phone does not boot, restore the stock image:

```bash
fastboot flash vendor_boot stock_vendor_boot.img
```

## About

- [OrangeFox Recovery Project](https://orangefox.download)
- [Team Win Recovery Project](https://twrp.me)
- Maintainer: [XTENSEI](https://github.com/XTENSEI)

## Resources

- [OrangeFox sync](https://gitlab.com/OrangeFox/sync)
- [Device source](https://github.com/XTENSEI/pbrp-device_tecno_TECNO-CL6/tree/fox-14.1)
