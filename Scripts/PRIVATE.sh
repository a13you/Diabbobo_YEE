#!/bin/bash
# 私有扩展（2026-12-29 4号）：KWall 编译
# 由 Packages.sh 末尾 source，当前目录 = ./wrt/package/

# KWall（kiddin9/openwrt-kwall）：luci-app-kwall + sing-box-extended
rm -rf openwrt-kwall
git clone --depth=1 --single-branch --branch main \
	https://github.com/kiddin9/openwrt-kwall.git openwrt-kwall

# apk 树（25.12+）的包版本号不允许带多个连字符：
#   apk: "info field 'version' has invalid value: package version is invalid"
# 原 PKG_VERSION=1.14.10-extended-2.7.6 → 改成 1.14.10_extended_2.7.6，
# 源码包名 / 下载 URL 仍固定用 GitHub 原 tag（v1.14.10-extended-2.7.6）。
KWALL_SB=openwrt-kwall/sing-box-extended/Makefile
sed -i \
	-e 's/^PKG_VERSION:=1\.14\.10-extended-2\.7\.6$/PKG_VERSION:=1.14.10_extended_2.7.6/' \
	-e 's|^PKG_SOURCE:=sing-box-extended-\$(PKG_VERSION)\.tar\.gz$|PKG_SOURCE:=sing-box-extended-1.14.10-extended-2.7.6.tar.gz|' \
	-e 's|^PKG_SOURCE_URL:=https://codeload\.github\.com/shtorm-7/sing-box-extended/tar\.gz/v\$(PKG_VERSION)?$|PKG_SOURCE_URL:=https://codeload.github.com/shtorm-7/sing-box-extended/tar.gz/v1.14.10-extended-2.7.6?|' \
	"$KWALL_SB"

grep -q '^PKG_VERSION:=1\.14\.10_extended_2\.7\.6$' "$KWALL_SB" || { echo "ERROR: kwall PKG_VERSION patch failed"; exit 1; }
grep -q 'tar\.gz/v1\.14\.10-extended-2\.7\.6?$' "$KWALL_SB" || { echo "ERROR: kwall PKG_SOURCE_URL patch failed"; exit 1; }
grep -q '^PKG_SOURCE:=sing-box-extended-1\.14\.10-extended-2\.7\.6\.tar\.gz$' "$KWALL_SB" || { echo "ERROR: kwall PKG_SOURCE patch failed"; exit 1; }
