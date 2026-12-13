# Third-Party Notices, Provenance Audit & Open Compliance Gaps

This whyred port of `Vektor010/OrangeFox-tulip-R12` uses a **multi-license (REUSE v3.3)** structure. Each component retains its own license and audit status; no single license covers the whole repository.

---

## 1. Upstream Open-Source Projects & Confirmed Attributions

### OrangeFox Recovery (`fox_16.0`) & TWRP
- **Upstream Repository:** [gitlab.com/OrangeFox](https://gitlab.com/OrangeFox) (`bootable/recovery`, `vendor/recovery`)
- **Upstream License:** **`GPL-3.0-or-later`** ([`LICENSES/GPL-3.0-or-later.txt`](LICENSES/GPL-3.0-or-later.txt))
- **TeamWin Recovery Project (`TWRP`):** Recovery base and product config (`vendor/twrp/config/common.mk` via `twrp_whyred.mk`) (`GPL-3.0-or-later` / `Apache-2.0`).

### Restored Upstream Attributions (`ofox-bouquet-main` Lineage)
*(Attributed strictly where verified in upstream file headers and `.patch` commit history — `Vektor010` does NOT claim authorship of upstream work.)*
- **`The Android Open Source Project (AOSP)`, `TWRP`, `SebaUbuntu`, `The OrangeFox Recovery Project` (`Apache-2.0`):** Restored upstream copyright notices (`2016`/`2020 AOSP`, `2020 TWRP`, `2020 SebaUbuntu`, `2019–2023 OrangeFox`) alongside `2026 Vektor010` inside `Android.mk`, `AndroidProducts.mk`, `BoardConfig.mk`, and `twrp_whyred.mk`. (`Android.bp`, `fox_whyred.mk`, and `vendorsetup.sh` also carry `Apache-2.0`; note `vendorsetup.sh` uses standard OrangeFox `fox_get_target_device()` shell boilerplate without an `ofox-bouquet-main` counterpart.)
- **`The OrangeFox Recovery Project` (`GPL-3.0-or-later`):** Restored `Copyright (C) 2019-2022 The OrangeFox Recovery Project` alongside `Copyright (C) 2026 Vektor010` and an inline `GPL-3.0-or-later` SPDX tag on `device.mk`, matching upstream `ofox-bouquet-main/device.mk`.
- **`The Linux Foundation` & `The OrangeFox Recovery Project` (`BSD-3-Clause`):** Restored full BSD-3-Clause license notices and inline `BSD-3-Clause` SPDX tags ([`LICENSES/BSD-3-Clause.txt`](LICENSES/BSD-3-Clause.txt)):
  - `recovery/root/init.recovery.qcom.rc`: `Copyright (c) 2017-2018, The Linux Foundation. All rights reserved.` + `2026 Vektor010` (`20` shared lines with upstream).
  - `recovery/root/init.recovery.usb.rc`: `Copyright (c) 2011-2016, The Linux Foundation. All rights reserved.` + `2019-2022 The OrangeFox Recovery Project` + `2026 Vektor010` (`26` shared non-comment gadget lines with upstream).
- **`xyz-sundram <sundaramxd@outlook.com>` (`2026`, License `PENDING`):** Confirmed Git commit author of all three decryption patches in `ofox-bouquet-main/patches/` (`bootable-recovery.patch`, `device-qcom-twrp-common.patch`, `system-vold.patch`), ported to `fox_16.0` inside `patch_fbe_decryption_tulip` of [`ci/apply_ci_patches.py`](ci/apply_ci_patches.py). Those `.patch` files had no explicit SPDX/license headers (`ofox-bouquet-main` carried no `LICENSE` file).
- **`pix106`:** Upstream author cited in `ofox-bouquet-main/PROVENANCE.txt` (`fox_12.1-4.19-dynamic` `lavender`) for the bundled QTI crypto blobs and `recovery/root/system/etc/vintf/` baseline.

---

## 2. Configs & CI Patch Files With Unconfirmed Licenses (`UNKNOWN` / `PENDING`)

- **`recovery.fstab`, `system.prop`, `recovery/root/system/etc/twrp.flags`, `recovery/root/system/etc/vintf/{manifest,compatibility_matrix}.xml`:**
  Carry **`LicenseRef-Unconfirmed-Upstream`** (`UNKNOWN`) because they contain no inline `SPDX` / `Copyright` tags and `ofox-bouquet-main` carried no `LICENSE` file. **Apache-2.0 is NOT assumed automatically.**
- **`ci/apply_ci_patches.py` (Status: `PENDING`):**
  Marked **`LicenseRef-Mixed-Unconfirmed-Fragments`** because it combines `Vektor010` CI wrapper code (`GPL-3.0-or-later`) with `xyz-sundram`'s FBEv2 patch fragments whose source `.patch` bundle had no declared license or explicit redistribution permission.

---

## 3. Linux Kernel (`GPL-2.0-only`)

The kernel is not committed. [`scripts/fetch-kernel.sh`](scripts/fetch-kernel.sh)
downloads the whyred-only San 4.19.325 v1.3 build and checks its SHA-256.
Source: [tag `v1.3`](https://github.com/INFIYCOOL/android_kernel_xiaomi_sdm660_419/tree/v1.3).
A published recovery image contains this binary, so keep that source available.

---

## 4. Proprietary Vendor Blobs (`recovery/root/`) — Status: `PENDING` (NO Redistribution Permission)

> **CRITICAL LEGAL NOTICE:** All 29 ELF binaries and 2 vendor VINTF manifests (31 files total) below carry **`LicenseRef-Proprietary-Qualcomm-Xiaomi`**. Recording their filenames and origin in `REUSE.toml` or `THIRD_PARTY_NOTICES.md` **is NOT a redistribution license and does NOT authorize redistribution**. `GPL-3.0-or-later` and `Apache-2.0` do **NOT** apply.

- **System crypto HAL daemons & libs (5 files):**
  - `recovery/root/system/bin/qseecomd` (`16,504` B — SHA-256 identical to `ofox-bouquet-main`)
  - `recovery/root/system/bin/android.hardware.keymaster@3.0-service` (`68,336` B — identical to `*-qti` in `ofox-bouquet-main`)
  - `recovery/root/system/bin/android.hardware.gatekeeper@1.0-service` (`68,344` B — identical to `*-qti` in `ofox-bouquet-main`)
  - `recovery/root/system/lib64/libcryptfs_hw.so` (`11,200` B)
  - `recovery/root/system/lib64/vendor.qti.hardware.cryptfshw@1.0.so` (`93,256` B)
- **Vendor QSEE / Keymaster / Gatekeeper / DRM / RPMB / SSD / Display / TUI shared libraries (24 files under `recovery/root/vendor/lib64/`):**
  - `android.hardware.gatekeeper@1.0-impl-qti.so`, `android.hardware.keymaster@3.0.so`, `hw/android.hardware.gatekeeper@1.0-impl-qti.so`, `hw/android.hardware.keymaster@3.0-impl-qti.so`
  - `libdiag.so`, `libdrm.so`, `libdrmfs.so`, `libdrmtime.so`, `libGPreqcancel.so`, `libGPreqcancel_svc.so`, `libhwbinder.so`, `libkeymasterdeviceutils.so`, `libops.so`, `libqisl.so`, `libQSEEComAPI.so`, `librpmb.so`, `libsecureui.so`, `libsecureui_svcsock.so`, `libspl.so`, `libssd.so`, `libStDrvInt.so`, `libtime_genoff.so`, `vendor.display.config@1.0.so`, `vendor.qti.hardware.tui_comm@1.0.so`
- **Vendor VINTF XMLs (2 files under `recovery/root/vendor/etc/vintf/`):**
  - `compatibility_matrix.xml` (`2,532` B), `manifest.xml` (`36,645` B — declares `com.qualcomm.*` and `vendor.xiaomi.*` interfaces)

---

## 5. Publishing

`ci/apply_ci_patches.py` (xyz-sundram fragments) and the Qualcomm/Xiaomi blobs
under `recovery/root/` have no confirmed redistribution permission.
