#!/bin/bash
# 私有扩展（2026-12-29 4号）：KWall 编译
# 由 Packages.sh 末尾 source，当前目录 = ./wrt/package/

# KWall（kiddin9/openwrt-kwall）：luci-app-kwall + sing-box-extended
rm -rf openwrt-kwall
git clone --depth=1 --single-branch --branch main \
	https://github.com/kiddin9/openwrt-kwall.git openwrt-kwall

# apk 树（25.12+）版本号校验只认「数字[.数字]* + 固定后缀词(alpha/beta/rc/git…) + -rN」；
# 上游 sing-box-extended 的 PKG_VERSION=1.14.10-extended-2.7.6 会被 apk 拒收：
#   apk: info field 'version' has invalid value: package version is invalid
# 处理：PKG_VERSION 原样保留（tarball 顶层目录 / 下载 URL / Go 版本串都不动），
#       只在 Package/sing-box-extended 里覆盖打包用的 VERSION（apk 合法：1.14.10.2.7.6-r5）。
# 实测 202 apk 3.0.5：apk version -t 1.14.10.2.7.6-r5 1.14.10.2.7.6-r5 -> =（合法）；
#   带 _extended 后缀 / 多连字符均被拒。
KWALL_SB=openwrt-kwall/sing-box-extended/Makefile
sed -i '/^define Package\/sing-box-extended$/a\  VERSION:=1.14.10.2.7.6-r$(PKG_RELEASE)' "$KWALL_SB"

grep -q '^  VERSION:=1\.14\.10\.2\.7\.6-r\$(PKG_RELEASE)$' "$KWALL_SB" || { echo "ERROR: kwall VERSION patch failed"; exit 1; }
