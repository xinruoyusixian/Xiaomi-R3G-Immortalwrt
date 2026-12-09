#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt

# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
# 文件名：diy-part1.sh
# 描述：OpenWrt DIY脚本第一部分（更新feeds之前）

# 只加载 ADB Kit 一个自定义包：唯一真源是独立 GitHub 仓库。
# 刻意不引入 harbor-file / easytier 等第三方插件，保持固件精简。
# 源码根目录：本地 WSL 用 /root/xiaomi-r3g-build（build-local.sh 预置）；
#             云端 Actions 用 workflow 注入的 CUSTOM_FEED_DIR。
FEED_BASE="${CUSTOM_FEED_DIR:-/root/xiaomi-r3g-build}"
FEEDS_FILE="feeds.conf.default"
mkdir -p "$FEED_BASE/adbkit-feed"

ADB_DIR="$FEED_BASE/adbkit-feed/luci-app-adbkit"
if [ ! -f "$ADB_DIR/Makefile" ]; then
  echo "clone adbkit -> $ADB_DIR"
  rm -rf "$ADB_DIR"
  git clone --depth 1 https://github.com/xinruoyusixian/luci-app-adbkit.git "$ADB_DIR" || exit 1
fi

LINE="src-link adbkit $FEED_BASE/adbkit-feed"
grep -qxF "$LINE" "$FEEDS_FILE" || echo "$LINE" >> "$FEEDS_FILE"
