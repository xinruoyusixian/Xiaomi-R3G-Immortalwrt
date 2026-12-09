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

# 自定义 feed 源码根目录：
#   本地 WSL 编译  -> 由 build-local.sh 预置到 /root/xiaomi-r3g-build（已存在则跳过 clone）
#   云端 Actions   -> 由 workflow 注入 CUSTOM_FEED_DIR=$GITHUB_WORKSPACE/custom-feeds
# 两边共用本脚本，靠「目录不存在才 clone」实现幂等
FEED_BASE="${CUSTOM_FEED_DIR:-/root/xiaomi-r3g-build}"
FEEDS_FILE="feeds.conf.default"
mkdir -p "$FEED_BASE"

# Harbor File 文件管理器通过 src-link 加载
# 原因：该仓库 Makefile 在根目录，直接用 src-git 会被 OpenWrt scan.mk 误扫导致 feeds update 失败
HARBOR_DIR="$FEED_BASE/harbor-feed/luci-app-harbor-file"
if [ ! -f "$HARBOR_DIR/Makefile" ]; then
  echo "clone harbor-file -> $HARBOR_DIR"
  mkdir -p "$FEED_BASE/harbor-feed"; rm -rf "$HARBOR_DIR"
  git clone --depth 1 https://github.com/destan19/luci-app-harbor-file.git "$HARBOR_DIR" || exit 1
fi
LINE="src-link HarborFile $FEED_BASE/harbor-feed"
grep -qxF "$LINE" "$FEEDS_FILE" || echo "$LINE" >> "$FEEDS_FILE"

# EasyTier 2.7.0：同样用 src-link 加载，下载源改 gh-proxy，二进制预置到 build_dir（双保险）
ET_DIR="$FEED_BASE/easytier-feed"
if [ ! -f "$ET_DIR/easytier/Makefile" ]; then
  echo "clone easytier -> $ET_DIR"
  rm -rf "$ET_DIR"
  git clone --depth 1 https://github.com/EasyTier/luci-app-easytier.git "$ET_DIR" || exit 1
fi
sed -i 's#wget https://github.com/EasyTier/EasyTier/releases/download/#wget https://gh-proxy.org/https://github.com/EasyTier/EasyTier/releases/download/#' "$ET_DIR/easytier/Makefile" 2>/dev/null
ET_BD="$(pwd)/build_dir/target-mipsel_24kc_musl/easytier-2.7.0"
if [ ! -f "$ET_BD/easytier-core" ]; then
  mkdir -p "$ET_BD"
  wget -q "https://gh-proxy.org/https://github.com/EasyTier/EasyTier/releases/download/v2.7.0/easytier-linux-mipsel-v2.7.0.zip" -O /tmp/easytier-2.7.0.zip \
    && unzip -o -j /tmp/easytier-2.7.0.zip -d "$ET_BD" \
    || echo "WARN: easytier binary predownload failed (Makefile will retry)"
fi
LINE2="src-link easytier $ET_DIR"
grep -qxF "$LINE2" "$FEEDS_FILE" || echo "$LINE2" >> "$FEEDS_FILE"

# ADB Kit（LuCI 手机控制台）：唯一真源是独立 GitHub 仓库，云端/本地都从那里取
ADB_DIR="$FEED_BASE/adbkit-feed/luci-app-adbkit"
if [ ! -f "$ADB_DIR/Makefile" ]; then
  echo "clone adbkit -> $ADB_DIR"
  mkdir -p "$FEED_BASE/adbkit-feed"; rm -rf "$ADB_DIR"
  git clone --depth 1 https://github.com/xinruoyusixian/luci-app-adbkit.git "$ADB_DIR" || exit 1
fi
LINE3="src-link adbkit $FEED_BASE/adbkit-feed"
grep -qxF "$LINE3" "$FEEDS_FILE" || echo "$LINE3" >> "$FEEDS_FILE"
