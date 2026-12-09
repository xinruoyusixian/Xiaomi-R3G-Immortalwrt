#!/bin/bash
# Xiaomi R3G ImmortalWrt 本地编译（WSL）
# 复刻 .github/workflows/build-openwrt.yml 的流程
set -o pipefail

# WSL 以 root 编译，GNU configure 会拒绝，需显式绕过
export FORCE_UNSAFE_CONFIGURE=1
# Go 模块代理：proxy.golang.org 国内超时，换 goproxy.cn
export GOPROXY=https://goproxy.cn,direct
export GOSUMDB=off

WORKDIR=/root/xiaomi-r3g-build
SRC=$WORKDIR/openwrt
REPO_URL=https://github.com/immortalwrt/immortalwrt
REPO_BRANCH=openwrt-24.10
CONFIG_DIR=/mnt/d/AI-code/Xiaomi-R3G-Immortalwrt
LOG=$WORKDIR/build.log

log() { echo "[$(date '+%F %T')] $*" | tee -a "$LOG"; }
run() { log "RUN: $*"; "$@" >>"$LOG" 2>&1; rc=$?; if [ $rc -ne 0 ]; then log "FAIL($rc): $*"; return $rc; fi; }

mkdir -p "$WORKDIR"
: > "$LOG"
log "=== START ==="

# GitHub 加速：直连 TLS 容易被中断，走 gh-proxy
git config --global url."https://gh-proxy.org/https://github.com/".insteadOf "https://github.com/"
log "git insteadOf: $(git config --global --get url.https://gh-proxy.org/https://github.com/.insteadOf)"

# 1. 克隆 ImmortalWrt 源码
if [ ! -d "$SRC/.git" ]; then
  log "克隆源码 $REPO_URL -b $REPO_BRANCH"
  run git clone --depth 1 -b "$REPO_BRANCH" "$REPO_URL" "$SRC" || exit 1
else
  log "源码已存在，跳过克隆"
fi

# 预先克隆 HarborFile 源码到 src-link 目录，并调整为 OpenWrt 期望的"子目录/包"结构
HARBOR_LINK=$WORKDIR/harbor-feed
if [ ! -d "$HARBOR_LINK/luci-app-harbor-file/.git" ]; then
  log "克隆 HarborFile 源码"
  mkdir -p "$HARBOR_LINK"
  rm -rf "$HARBOR_LINK/luci-app-harbor-file"
  run git clone --depth 1 https://github.com/destan19/luci-app-harbor-file.git "$HARBOR_LINK/luci-app-harbor-file" || exit 1
else
  log "HarborFile 源码已存在，跳过克隆"
fi

# 预先克隆 EasyTier LuCI 源，并把下载源改为 gh-proxy（直连 GitHub  download 不通）
ET_LINK=$WORKDIR/easytier-feed
if [ ! -d "$ET_LINK/easytier/.git" ]; then
  log "克隆 EasyTier feed 源码"
  rm -rf "$ET_LINK"
  run git clone --depth 1 https://github.com/EasyTier/luci-app-easytier.git "$ET_LINK" || exit 1
else
  log "EasyTier feed 源码已存在，跳过克隆"
fi
# 强制确保 Makefile 用 gh-proxy 下载（幂等）
sed -i 's#wget https://github.com/EasyTier/EasyTier/releases/download/#wget https://gh-proxy.org/https://github.com/EasyTier/EasyTier/releases/download/#' "$ET_LINK/easytier/Makefile"
# 预下载 mipsel 二进制到 build_dir，避免编译时 wget 失败（Makefile 检测到文件存在会跳过下载）
ET_BD="$SRC/build_dir/target-mipsel_24kc_musl/easytier-2.7.0"
if [ ! -f "$ET_BD/easytier-core" ]; then
  log "预下载 EasyTier 2.7.0 mipsel 二进制"
  mkdir -p "$ET_BD"
  run wget -q "https://gh-proxy.org/https://github.com/EasyTier/EasyTier/releases/download/v2.7.0/easytier-linux-mipsel-v2.7.0.zip" -O /tmp/easytier-2.7.0.zip || exit 1
  run unzip -o -j /tmp/easytier-2.7.0.zip -d "$ET_BD" || exit 1
else
  log "EasyTier 二进制已预置，跳过下载"
fi

# 同步 ADB Kit LuCI 应用源码（Windows 项目目录 -> WSL feed 目录）
# 唯一真源：独立项目 /mnt/d/AI-code/luci-app-adbkit。
# 旧的 $CONFIG_DIR/adbkit-feed/ 是过期副本，切勿再用于编译或部署。
ADBKIT_SRC="/mnt/d/AI-code/luci-app-adbkit"
ADBKIT_DST="$WORKDIR/adbkit-feed/luci-app-adbkit"
if [ -d "$ADBKIT_SRC" ]; then
  log "同步 luci-app-adbkit 源码"
  rm -rf "$ADBKIT_DST"
  mkdir -p "$WORKDIR/adbkit-feed"
  cp -a "$ADBKIT_SRC" "$ADBKIT_DST"
  # 统一 LF 行尾（Windows 编辑的 Lua/sh/htm 带 CRLF）
  find "$ADBKIT_DST" -type f \( -name '*.lua' -o -name '*.sh' -o -name '*.htm' -o -name '*.js' -o -name '*.css' \) -exec sed -i 's/\r$//' {} \;
  chmod +x "$ADBKIT_DST/root/etc/hotplug.d/usb/30-adb-runner" 2>/dev/null
  chmod +x "$ADBKIT_DST/root/etc/uci-defaults/99-adbkit" 2>/dev/null
else
  log "未找到 adbkit 源码: $ADBKIT_SRC"
fi

# 2. 加载自定义 feeds
if [ -f "$CONFIG_DIR/feeds.conf.default" ]; then
  cp "$CONFIG_DIR/feeds.conf.default" "$SRC/feeds.conf.default"
fi
cp "$CONFIG_DIR/diy-part1.sh" "$SRC/diy-part1.sh"
# Windows 编辑的文件带 CRLF，转成 LF，否则 bash 报 $'\r': command not found
sed -i 's/\r$//' "$SRC/diy-part1.sh"
chmod +x "$SRC/diy-part1.sh"
cd "$SRC" || exit 1
log "执行 diy-part1.sh"
bash ./diy-part1.sh >>"$LOG" 2>&1 || { log "diy-part1 失败"; exit 1; }
log "feeds.conf.default 内容:"; cat feeds.conf.default >>"$LOG"

# 清理上次失败残留的 feed 目录
rm -rf feeds/HarborFile.tmp feeds/HarborFile.index feeds/HarborFile.targetindex
rm -rf feeds/easytier.tmp feeds/easytier.index feeds/easytier.targetindex
rm -rf feeds/adbkit.tmp feeds/adbkit.index feeds/adbkit.targetindex
for f in packages luci routing telephony; do
  rm -rf "feeds/$f.tmp" "feeds/$f.index" "feeds/$f.targetindex"
done

# 3. 更新/安装 feeds
run ./scripts/feeds update -a || exit 1
run ./scripts/feeds install -a || exit 1

# 4. 加载 .config 与 DIY part2
cp "$CONFIG_DIR/.config" "$SRC/.config"
sed -i 's/\r$//' "$SRC/.config"
cp "$CONFIG_DIR/diy-part2.sh" "$SRC/diy-part2.sh"
sed -i 's/\r$//' "$SRC/diy-part2.sh"
chmod +x "$SRC/diy-part2.sh"
bash ./diy-part2.sh >>"$LOG" 2>&1 || { log "diy-part2 失败"; exit 1; }

# 校验 harbor 包可被找到
log "检查 harbor 包:"
grep -r 'luci-app-harbor-file' feeds/HarborFile/luci-app-harbor-file/Makefile >>"$LOG" 2>&1 || { log "未找到 harbor 包！"; exit 1; }
# 校验 easytier 包可被找到（Makefile 用变量 PKG_NAME，需匹配定义行而非展开后的包名）
log "检查 easytier 包:"
grep -q 'PKG_NAME:=easytier' feeds/easytier/easytier/Makefile || { log "未找到 easytier 包！"; exit 1; }
grep -q 'luci-app-easytier' feeds/easytier/luci-app-easytier/Makefile || { log "未找到 luci-app-easytier 包！"; exit 1; }
log "easytier 包校验通过"
# 校验 adbkit 包可被找到
log "检查 adbkit 包:"
grep -q 'PKG_NAME:=luci-app-adbkit' feeds/adbkit/luci-app-adbkit/Makefile || { log "未找到 luci-app-adbkit 包！"; exit 1; }
log "adbkit 包校验通过"

# 5. defconfig + 下载
run make defconfig || exit 1
log "校验 .config 中 harbor 选项:"; grep -i harbor .config >>"$LOG"
log "校验 .config 中 easytier 选项:"; grep -i easytier .config >>"$LOG"
log "校验 .config 中 adbkit 选项:"; grep -i adbkit .config >>"$LOG"
run make download -j8 || exit 1

# 6. 编译（失败自动降并发重试，复刻 workflow）
log "开始编译 nproc=$(nproc)"
if make -j$(nproc) >>"$LOG" 2>&1; then
  log "编译成功（并行）"
elif make -j1 >>"$LOG" 2>&1; then
  log "编译成功（单线程重试）"
else
  log "编译失败，执行 make -j1 V=s 输出详细日志"
  make -j1 V=s >>"$LOG" 2>&1 || { log "编译彻底失败"; echo FAILED >> "$LOG"; exit 1; }
fi

# 7. 收集固件（优先 sysupgrade.bin，绝不能用 kernel1.bin 等分片替代）
FW=$(find "$SRC/bin/targets" -type f -name '*squashfs-sysupgrade.bin' 2>/dev/null | head -1)
log "固件: $FW"
if [ -n "$FW" ]; then
  mkdir -p /mnt/d/AI-code/Xiaomi-R3G-Immortalwrt/firmware
  cp "$FW" /mnt/d/AI-code/Xiaomi-R3G-Immortalwrt/firmware/
  ls -lh /mnt/d/AI-code/Xiaomi-R3G-Immortalwrt/firmware/ >>"$LOG"
fi
echo "EXIT_$?" >> "$LOG"
log "=== DONE ==="
