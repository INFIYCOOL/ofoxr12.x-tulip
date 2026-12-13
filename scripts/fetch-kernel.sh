#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Fetch the whyred kernel (San 4.19 v1.3, whyred-only build, GPL-2.0-only) and
# write prebuilt/Image.gz-dtb. Source: tag v1.3 of
# https://github.com/INFIYCOOL/android_kernel_xiaomi_sdm660_419
set -euo pipefail

URL=https://github.com/INFIYCOOL/android_kernel_xiaomi_sdm660_419/releases/download/v1.3/SanKernel-sdm660-4.19-whyred-1.3-aroma.zip
ZIP_SHA=9eb46d5d96a0b26db74ac95aa00a5e012187b49fa55953e3f89032b19fb07a09
OUT_SHA=5a3b9ac5791825ad2091170d61b0731c0bccee4f1a32a86279a52ab9753f4a90

root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

curl -fsSL --retry 3 -o "$tmp/kernel.zip" "$URL"
echo "$ZIP_SHA  $tmp/kernel.zip" | sha256sum -c -
unzip -q "$tmp/kernel.zip" Image.gz kernel.dtb -d "$tmp"
cat "$tmp/Image.gz" "$tmp/kernel.dtb" > "$tmp/Image.gz-dtb"
echo "$OUT_SHA  $tmp/Image.gz-dtb" | sha256sum -c -
mkdir -p "$root/prebuilt"
mv "$tmp/Image.gz-dtb" "$root/prebuilt/Image.gz-dtb"
