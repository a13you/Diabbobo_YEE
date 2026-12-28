#!/bin/bash
# 私有扩展（2026-12-29 4号）：KWall 编译体检
# 由 Packages.sh 末尾 source，当前目录 = ./wrt/package/

# KWall（kiddin9/openwrt-kwall）：luci-app-kwall + sing-box-extended
rm -rf openwrt-kwall
git clone --depth=1 --single-branch --branch main \
	https://github.com/kiddin9/openwrt-kwall.git openwrt-kwall
