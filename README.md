# OrangeFox R12.0 for Redmi Note 5 Pro (whyred)

Unofficial device tree, ported from
[Vektor010/OrangeFox-tulip-R12](https://github.com/Vektor010/OrangeFox-tulip-R12).
**Not boot-tested.**

| | |
|---|---|
| Manifest | OrangeFox `fox_16.0` |
| Kernel | [San 4.19.325 v1.3](https://github.com/INFIYCOOL/android_kernel_xiaomi_sdm660_419/releases/tag/v1.3), whyred-only build |
| ROMs | Retrofit dynamic partitions only |

## Build

Run the **Build OrangeFox R12.0 (whyred)** workflow. The repository must be
public so the runner has enough RAM.

For a local build, put this tree at `device/xiaomi/whyred`, then:

```sh
bash device/xiaomi/whyred/scripts/fetch-kernel.sh
python3 device/xiaomi/whyred/ci/apply_ci_patches.py "$PWD"
source build/envsetup.sh
lunch twrp_whyred-bp2a-eng
mka adbd recoveryimage
```

## First test

1. Back up `/data` and keep your current recovery image.
2. Build with `skip_fbe_decryption` on, then `fastboot boot recovery.img`.
3. Check display, touch, ADB, MTP, SD card and mounting of system and vendor.
4. Only then try a build with decryption on.

## Credits

Original tree: Skylake159 (Vektor010). FBEv2 patch fragments: xyz-sundram.
Crypto blob baseline: pix106. OrangeFox, TWRP, AOSP and SebaUbuntu as named in
the file headers. Licences are per file: see `REUSE.toml`, `LICENSES/` and
`THIRD_PARTY_NOTICES.md`.
