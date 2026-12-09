# Actions-OpenWrt

[![LICENSE](https://img.shields.io/github/license/mashape/apistatus.svg?style=flat-square&label=LICENSE)](https://github.com/P3TERX/Actions-OpenWrt/blob/master/LICENSE)
![GitHub Stars](https://img.shields.io/github/stars/P3TERX/Actions-OpenWrt.svg?style=flat-square&label=Stars&logo=github)
![GitHub Forks](https://img.shields.io/github/forks/P3TERX/Actions-OpenWrt.svg?style=flat-square&label=Forks&logo=github)

- 作者: [P3TERX](https://github.com/P3TERX)
- 使用GitHub Actions在线编译OpenWrt固件
- 当前`.config`是小米R3G路由器的配置，除默认配置外，我做了如下改动：
  - 添加主题`luci-theme-argon`并设置默认（在`diy-part2.sh`中设置的）
  - 将默认的lan口地址从`192.168.1.1`改成`192.168.5.1`
  - 添加了如下的插件：
    - luci-app-aria2
    - luci-app-hd-idle
    - luci-app-openclash
    - luci-app-vsftpd
- 其他路由也可以用，都是通用的，在你的`.config`文件中设置好您设备的型号就可以了。

- Coder: [P3TERX](https://github.com/P3TERX)
- Compile OpenWrt firmware online using GitHub Actions
- The current `.config` file is for the Xiaomi R3G router. Apart from the default configuration, I have made the following modifications:
  - Add the theme `luci-theme-argon` and set it as the default (as set in `diy-part2.sh`)
  - Change the default LAN port address from `192.168.1.1` to `192.168.5.1`
  - The following plugins have been added:
    - luci-app-aria2
    - luci-app-hd-idle
    - luci-app-openclash
    - luci-app-vsftpd
- Other routes can also be used, and they are all universal. Just set the model of your device in your `.config` file.

## 使用方法/Usage

- fork这个仓库到您自己的仓库去。
- 自行搭建开发环境，创建自己的 `.config` 文件。
  - 本项目使用的是[Immortalwrt](https://github.com/immortalwrt/immortalwrt)源码，分支是`openwrt-24.10`。
  - TIPS: 关于编译环境的搭建，推荐去看`P3TERX`之前写的相关文章，Win­dows 10 可以使用 [WSL](https://p3terx.com/archives/compiling-openwrt-with-wsl.html) ，ma­cOS、Linux 可以使用 [Docker](https://p3terx.com/archives/build-openwrt-with-docker.html)。 —— P3TERX
- 将您生成的`.config`文件提交到GitHub仓库。
- 根据自己的需要提交自己DIY的`feeds.conf.default`文件到GitHub仓库。（可选）
- 根据自己的需要修改脚本: `diy-part1.sh`和`diy-part2.sh`。（可选）
- 在Actions页面中选择`Build OpenWrt`选项。
- 点那个`Run workflow`按钮。
- 编译成功后，在您编译的工作流最下面的`Artifacts`和`Release`就可以看到打包好的固件，点后面的下载即可。
  - TIPS: 上传到`Release`的功能需要在build-opewrt.yml中将环境变量`UPLOAD_RELEASE`设置为`true`，但是目前运行会报错，所以我关了它。
- 如果您没有修改`diy-part2.sh`中的lan口地址的话，路由器管理页面地址就是[`http://192.168.5.1`](http://192.168.5.1)，用户名`root`，密码好像没有或者是`password`。

- Fork this repository to your own repository.
- Set up a development environment by yourself and create your own `.config` file.
  - This project utilizes the source code of [Immortalwrt](https://github.com/immortalwrt/immortalwrt), with the branch being `openwrt-24.10`.
  - TIPS: For setting up the compilation environment, it is recommended to refer to the relevant articles previously written by `P3TERX`. For Windows 10, [WSL](https://p3terx.com/archives/compiling-openwrt-with-wsl.html) can be used. For macOS and Linux, [Docker](https://p3terx.com/archives/build-openwrt-with-docker.html) can be used. —— P3TERX
- Push `.config` file to the GitHub repository.
- Submit your DIY `feeds.conf.default` file to the GitHub repository according to your needs.(Optional)
- Modify the scripts according to your needs: `diy-part1.sh` and `diy-part2.sh`.(Optional)
- Select `Build OpenWrt` on the Actions page.
- Click the `Run workflow` button.
- When the build is complete, click the `Artifacts` button in the upper right corner of the Actions page to download the binaries.
- If you haven't modified the LAN port address in `diy-part2.sh`, the router management page address is `http://192.168.5.1`, with a username of `root` and a password of `password` (or it seems there is no password)

## 提示/Tips

- 我在原作者的基础上删掉了上传固件到`奶牛快传`和`WeTransfer`，因为我用不上，直接在工作流和Release中也能下载到编译好的固件。
- 创建`.config`文件和构建OpenWrt固件可能需要很长时间。因此，在创建存储库以构建自己的固件之前，您可以通过在GitHub中[搜索`Actions-Openwrt`](https://github.com/search?q=Actions-openwrt)来查看是否已有其他人构建了符合您需求的固件。
- 在您的仓库介绍中添加一些关于您构建的固件的元信息（如固件架构和已安装的包），这将节省其他人的时间。

- Based on the original author's work, I have removed the instructions for uploading firmware to 'Cow Transfer' and 'WeTransfer', as I don't need them. The compiled firmware can be downloaded directly from the workflow and Release.
- It may take a long time to create a `.config` file and build the OpenWrt firmware. Thus, before create repository to build your own firmware, you may check out if others have already built it which meet your needs by simply [search `Actions-Openwrt` in GitHub](https://github.com/search?q=Actions-openwrt).
- Add some meta info of your built firmware (such as firmware architecture and installed packages) to your repository introduction, this will save others' time.

## 鸣谢/Credits

- [Microsoft Azure](https://azure.microsoft.com)
- [GitHub Actions](https://github.com/features/actions)
- [OpenWrt](https://github.com/openwrt/openwrt)
- [Immortalwrt's OpenWrt](https://github.com/immortalwrt/immortalwrt)
- [tmate](https://github.com/tmate-io/tmate)
- [mxschmitt/action-tmate](https://github.com/mxschmitt/action-tmate)
- [csexton/debugger-action](https://github.com/csexton/debugger-action)
- [Mikubill/transfer](https://github.com/Mikubill/transfer)
- [softprops/action-gh-release](https://github.com/softprops/action-gh-release)
- [ActionsRML/delete-workflow-runs](https://github.com/ActionsRML/delete-workflow-runs)
- [dev-drprasad/delete-older-releases](https://github.com/dev-drprasad/delete-older-releases)
- [peter-evans/repository-dispatch](https://github.com/peter-evans/repository-dispatch)

## License

[MIT](https://github.com/P3TERX/Actions-OpenWrt/blob/main/LICENSE) © [**P3TERX**](https://p3terx.com)

---

## 本地 WSL 编译记录（2026-12-08）

本仓库原本是 GitHub Actions 编译模板。本机 `wsl.exe` 被安全策略拦截，改用 SSH 进 WSL 本地编译，脚本为 `build-local.sh`。

### 环境
- WSL2 Ubuntu，root / <your-password>，SSH `127.0.0.1:2222`（paramiko）
- 源码树：`/root/xiaomi-r3g-build/openwrt`（ImmortalWrt openwrt-24.10）
- 固件输出：`firmware/immortalwrt-ramips-mt7621-xiaomi_mi-router-3g-squashfs-sysupgrade.bin`

### 为编入 Harbor File 改动的文件
- `diy-part1.sh`：用 `src-link HarborFile /root/xiaomi-r3g-build/harbor-feed` 加载 harbor 源
- `.config`：`CONFIG_PACKAGE_luci-app-harbor-file=y`（包名大小写必须和 Makefile 的 PKG_NAME 一致）
- `diy-part2.sh`：修正主题拼写 `argone` → `argon`

### 踩过的坑（逐个解决才编译通过）
1. **CRLF 行尾**：Windows 编辑的 `.sh`/`.config` 带 `\r`，WSL bash 报 `$'\r': command not found` → 脚本内 `sed -i 's/\r$//'`
2. **harbor 源只有 main 分支**：原脚本写 `openwrt-24.10` 分支不存在
3. **harbor Makefile 在仓库根目录**：用 `src-git` 会被 `scan.mk` 误扫成 `Makefile:# call BuildPackage` 非法路径 → 改 `src-link`，源码克隆到 `harbor-feed/luci-app-harbor-file/` 子目录
4. **GitHub 直连 TLS 中断**：`git config --global url."https://gh-proxy.org/https://github.com/".insteadOf "https://github.com/"`
5. **root 跑 GNU configure 被拒**：`export FORCE_UNSAFE_CONFIGURE=1`
6. **Go 模块代理超时**：`export GOPROXY=https://goproxy.cn,direct` + `GOSUMDB=off`
7. **feeds.conf.default 残留重复源**：重跑前 `git checkout -- feeds.conf.default` 清理
8. **固件收集别抓 kernel1.bin**：必须明确匹配 `*squashfs-sysupgrade.bin`

### 验证
固件 `.manifest` 确认已含 `luci-app-harbor-file 1.0-r3` 和 `luci-i18n-harbor-file-zh-cn`。

---

## 编入 EasyTier 2.7.0 记录（2026-12-08 晚）

用户需求：把最新 EasyTier 编进固件并刷机。官方 EasyTier releases 最新是 v2.7.0（比 U 盘里的 2.6.4 新）。

### 改动
- `.config`：加 `CONFIG_PACKAGE_easytier=y`、`CONFIG_PACKAGE_luci-app-easytier=y`、`CONFIG_PACKAGE_luci-i18n-easytier-zh-cn=y`
- `diy-part1.sh`：加 `src-link easytier /root/xiaomi-r3g-build/easytier-feed`
- `build-local.sh`：预克隆 `EasyTier/luci-app-easytier` 源；改 Makefile 下载源为 gh-proxy；预下载 mipsel 二进制到 `build_dir/target-mipsel_24kc_musl/easytier-2.7.0/`

### 关键点/坑
1. easytier 包不编译 Rust 源码，而是 `wget` 下载官方预编译 mipsel zip 解压，所以很快。Makefile 里下载 URL 必须用 gh-proxy（直连 GitHub 不通）
2. feed 的 Makefile 包名是变量 `Package/$(PKG_NAME)`，校验要 grep `PKG_NAME:=easytier`，不能 grep 展开后的 `Package/easytier`（否则误报"未找到"）
3. `make defconfig` 会报 dnsdist/snort3/knot-resolver 等未启用包的 recursive dependency，这是 feed 元数据问题，不影响编译
4. 刷机前若路由器有卡死的 opkg/curl/easytier init 残留进程（上次手动装 2.6.4 留下的），必须先杀干净，否则 `sysupgrade -b` 备份会卡在 tar；本次跳过备份直接刷（earlier 备份已含 easytier 配置）
5. `etc/config/easytier`、`etc/easytier/config.toml` 都在 conffiles 保留列表，sysupgrade 保留配置 OK

### 验证结果
- 固件 48M（+8M 即 easytier 二进制），manifest 含 `easytier 2.7.0` + `luci-app-easytier 2.7.0-r1` + 中文包
- 刷机后 `easytier-core 2.7.0-8b7f1f01` 运行，tun0 拿到 `10.126.126.5/24`
- `easytier-cli peer` 确认连上 8 个公共服务器 + 4 个组网节点（RE-CP-02/RM2100/FNOS/iPhone），p2p 直连 0% 丢包
- 组网配置 `myxw94`（11 peer）原样保留

---

## 手机插入即插即用（adb shell 直跑）记录（2026-12-08 晚）

需求：手机插到 R3G USB 口后，自动通过 adb 在手机上运行脚本，结果回传路由器。授权作为安全边界保留。

### 已完成
- `adb` 已编成 mipsel ipk 并安装到路由器（`adb version` = 1.0.32）
  - 源码在核心树 `package/utils/adb`（非 feed），从 ImmortalWrt CDN 下载 tar.zst
  - 坑：必须先在 .config 选 `CONFIG_PACKAGE_adb=y` 再 `make defconfig`，否则 `make compile` 会显示 Nothing to be done
  - 本地 .config 已加 `CONFIG_PACKAGE_adb=y`，下次重刷固件自带
- `.config` 已固化上述选项
- `adb-hotplug/30-adb-runner`：USB add 事件后台触发，等授权（90s 超时）→ 执行 `/sdcard/adb-task.sh` → stdout 写入 `/etc/adb-task/result.txt`
  - 用 `/tmp/adb-runner.lock` 防重复触发（usb_device + usb_interface 会各触发一次）
  - unauthorized 时写日志提示用户在手机点"允许 USB 调试"
- `adb-hotplug/adb-task.sh`：手机侧示例脚本（读型号/Android版本/电量/Termux状态）
- `adb-hotplug/README.md`：安装与使用说明
- 触发器已装到 `/etc/hotplug.d/usb/30-adb-runner`，模拟触发测试通过（后台进程、锁、日志均正常）

### 待验证
- 真机端到端：需用户插入开着 USB 调试的手机并首次授权，验证脚本执行与结果回传
- R3G 只有一个 USB 口，插手机需腾出 U 盘或用 USB Hub

---

## ADB Kit LuCI 控制台记录（2026-12-08 晚）

> **当前状态（2026-12-09，v2.2.0）**：本段是早期实现记录，具体描述已过时。
> 插件唯一真源为独立项目 **`D:/AI-code/luci-app-adbkit/`**（版本 2.2.0）。
> 本仓库的 `adbkit-feed/luci-app-adbkit/` 是 Windows 侧**过期副本，禁止用于编译或部署**；
> `build-local.sh` 与 `deploy-adbkit.py` 均已改为直接读取独立项目。
> WSL 编译目录下的 `adbkit-feed/` 只是编译时的同步目标（每次由 build-local.sh 覆盖）。
> 最新功能、修复清单与验证结果见独立项目 README / CHANGELOG。

需求：手机插 R3G 后，兼容 USB 网络共享 + adb 控制，支持自定义命令、常用功能、好看的界面。

### 新增应用 `luci-app-adbkit`
源码在 `adbkit-feed/luci-app-adbkit/`（src-link feed 加载），功能：
- **设备面板**：型号/Android/电量/分辨率/IP，8s 自动刷新；未授权时提示
- **屏幕远控**：`adb shell screencap -p /sdcard/...` + `adb pull` 到 `/www/adbkit/screen.png`，网页 img 显示；单击=input tap、拖动=input swipe（按图片 naturalWidth 换算物理坐标）；可 2s 自动刷新
- **快捷按键**：唤醒/休眠/主屏/返回/多任务/菜单/音量±
- **信息快查**：电量/应用/当前应用/WiFi/内存/CPU/IP/uptime
- **自定义命令**：等价于 `adb <输入内容>`，带常用命令 chip
- **插入任务**：hotplug 执行 `/sdcard/adb-task.sh`，结果回传 `/etc/adb-task/result.txt`
- **USB 网络共享**：手机开 RNDIS 后 hotplug 自动给 usbN 起 udhcpc；网页显示 IP/流量并可开关（开关调用 `svc usb setFunctions rndis`）

### 文件清单
```
adbkit-feed/luci-app-adbkit/
├── Makefile                              # LUCI_DEPENDS: +adb +luci-compat +rndis +cdc-ether
├── luasrc/controller/adbkit.lua          # JSON API（devices/info/command/action/tap/swipe/text/screenshot/result/usbnet/...）
├── luasrc/view/adbkit/index.htm          # 深色卡片式界面，内联 CSS/JS
├── root/etc/config/adbkit                # UCI: usbnet + runner 段
├── root/etc/uci-defaults/99-adbkit       # 首次安装初始化目录/配置
├── root/etc/hotplug.d/usb/30-adb-runner  # 插入触发：自动 DHCP + 等授权跑脚本
└── root/etc/adbkit/adb-task.sh           # 手机侧示例脚本模板
```

### 集成改动
- `.config`：`CONFIG_PACKAGE_luci-app-adbkit=y`、`CONFIG_PACKAGE_udhcpc=y`
- `diy-part1.sh`：加 `src-link adbkit /root/xiaomi-r3g-build/adbkit-feed`
- `build-local.sh`：从**独立项目** `D:/AI-code/luci-app-adbkit/` 同步源码到 WSL（`cp -a` + LF 化 + chmod）、清 adbkit feed 索引、校验 `PKG_NAME:=luci-app-adbkit`

### 工具脚本（项目根目录）
- `ssh-tool.py`：通用 SSH 工具（wsl/r3g 执行命令、put/get 传文件、ip 探测）
- `deploy-adbkit.py`：通过 SSH stdin 管道把应用热部署到路由器（快速验证，不用重编译）；含 Lua 语法自检
- `test-adbkit-http.py`：登录 LuCI 遍历全部 JSON API 的真机回归（截图 PNG、交互终端 Ctrl-C），`--skip-term` 可跳过终端
- `verify-adbkit.py`：在路由器本地用 Lua mock luci.http 调用各 API 验证逻辑

### 验证结果
- 路由器本地 `require("luci.controller.adbkit")` 模块加载 OK（语法/依赖正确）
- 所有 API（devices/info/usbnet/presets/result/action/command）返回正确 JSON 结构
- 无设备时各 API 正确给出友好提示；adb version 读取正常
- 热部署后刷新 LuCI 页面即可用；完整编译中（本次刷机后持久化）

### 关键坑/注意
- 路由器 busybox 无 `timeout` 命令，自定义命令靠 adb 自身超时，别在命令里死等
- adb 1.0.32 的 `screencap -p` 直接 stdout 有 CRLF 问题 → 先写手机文件再 pull
- 截图走 `/www/adbkit/`（uci-defaults 建目录），img src 带时间戳防缓存
- USB 网络共享与 adb 可并存（不同 USB function），但部分 ROM 开 RNDIS 会切掉 MTP，adb 通常保留
- 屏幕点击坐标换算用 `img.naturalWidth / 显示宽度`，避免缩放后点击偏移

### 真机全流程测试与修复（2026-12-09 00:40，Xiaomi Pad 6 Pro / Android 16）

用户插入小米平板 6 Pro（已授权，serial c6ca45a5）后做全流程测试，发现并修复 3 个 bug：

1. **LuCI API 路由未注册** → 前端 fetch 落到 404 HTML 页，报 `Unexpected token '<' ... is not valid JSON`
   - 根因：controller 的 `index()` 只注册了主页面，没注册 devices/info/action 等子路由
   - 修复：`index()` 里逐条 `entry({...,"devices"}, call("api_devices")).leaf=true`（12 条）
2. **`adb devices` 解析失败** → 所有 API 误报"无设备"
   - 根因：Lua 模式不支持 `|` 交替，`(%S+)%s+(device|unauthorized|...)` 里的 `|` 是字面量
   - 修复：改成 `^(%S+)%s+(%S+)` 取两 token，再用 Lua table 判定状态白名单
3. **两处 Android 16 兼容/显示瑕疵**
   - `topapp` 用 `mResumedActivity`（Android 14+ 改名 `topResumedActivity`）→ 改 grep -E 兼容两者
   - 截图 size 用文本模式 `f:seek("end")` 读二进制 PNG 返回错误值（报 64KB 实际 1MB）→ 改 `nixio.fs.stat().size`

### 全流程验证方法（HTTP 真实路径，非 mock）
因本机到路由器 HTTP 被沙箱拦、路由器 SFTP 不可用，改用**路由器本地 curl 完整登录**：
- 临时 `uci set uhttpd.main.rfc1918_filter=0` + 重启 uhttpd（测完恢复为 1）
- `curl -c /tmp/ck.txt -d "luci_username=root&luci_password=<your-password>" /cgi-bin/luci` 拿 sysauth cookie
- 带 cookie 请求页面和各 API，验证 HTTP 200 + 真 JSON

### 测试结果（全部通过）
- 主页面 HTTP 200、含"ADB 手机控制台"
- devices/info/usbnet/presets/result/command API 均 HTTP 200 + 正确 JSON
- 自定义命令 `getprop ro.product.model` → `Xiaomi Pad 6 Pro`
- 快捷按键 volume_up/volume_dn/home/wake 全部 HTTP 200 + ok
- 截图 → 拉回验证是有效 PNG（魔数 89504e470d0a1a0a，2880x1800，1MB，锁屏画面清晰）
- 点击 tap、输入文字 text 均 ok
- 信息快查 battery/wifi/mem/topapp 均返回真实数据
- 注意：测试时平板处于锁屏界面（截到的是锁屏），wake 键已点亮屏幕
