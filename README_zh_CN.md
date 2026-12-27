# FlClash XUN 0.9.7.3 LTS 稳定版

基于 [FlClash 0.9.7](https://github.com/concord-net/FlClash/tree/3bd22c49e67c1ae805a6278d102bd317435ad844) 的暖色主题版本，支持 Windows x64 和 Android 手机。[查看 LTS 发布说明](https://github.com/XunAn523/XUN-FIclash/releases/tag/xun-v0.9.7.3-lts)

## 下载安装包

| 平台 | 安装包 | SHA-256 |
| --- | --- | --- |
| Windows 10 / 11 · x64 | [下载 Windows 安装程序](https://github.com/XunAn523/XUN-FIclash/releases/download/xun-v0.9.7.3-lts/FlClash-XUN-0.9.7.3-Windows-x64-Setup.exe) | [校验文件](https://github.com/XunAn523/XUN-FIclash/releases/download/xun-v0.9.7.3-lts/FlClash-XUN-0.9.7.3-Windows-x64-Setup.exe.sha256) |
| Android · ARM64（大多数手机） | [下载 64 位 APK](https://github.com/XunAn523/XUN-FIclash/releases/download/xun-v0.9.7.3-lts/FlClash-XUN-0.9.7.3-LTS-Android-arm64-v8a.apk) | [校验文件](https://github.com/XunAn523/XUN-FIclash/releases/download/xun-v0.9.7.3-lts/FlClash-XUN-0.9.7.3-LTS-Android-arm64-v8a.apk.sha256) |
| Android · ARMv7（旧款 32 位设备） | [下载 32 位 APK](https://github.com/XunAn523/XUN-FIclash/releases/download/xun-v0.9.7.3-lts/FlClash-XUN-0.9.7.3-LTS-Android-armeabi-v7a.apk) | [校验文件](https://github.com/XunAn523/XUN-FIclash/releases/download/xun-v0.9.7.3-lts/FlClash-XUN-0.9.7.3-LTS-Android-armeabi-v7a.apk.sha256) |

**Android** 支持 Android 7.0 及以上版本。一般选 ARM64，仅支持 32 位应用的手机选 ARMv7。XUN 使用独立包名 `io.github.xunan523.flclash` 和独立签名，可与原版共存。首次安装需自行导入配置。

**Windows** 安装包沿用 XUN 独立的安装标识和数据目录。已有 0.9.7.3 的用户无需重装。安装包未经代码签名，可通过表中的 SHA-256 文件校验。

## 本版优化

- **浅色模式**使用暖白底色、深棕文字和暖栗棕主色。
- **深色模式**使用暖炭灰底色、柔和米白文字和浅焦糖主色。
- **桌面主题切换**　点击侧栏左下角的太阳或月亮即可切换主题。侧栏收起时仍可使用，应用会记住你的选择。

代理内核、网络处理和数据库迁移沿用原版逻辑。点击仪表盘的「出站 IP」可查看内置纯净度评分和扣分明细。

---

## 原开源项目参考 README

> **原项目 GitHub** · [concord-net/FlClash](https://github.com/concord-net/FlClash) · [查看本版所依据的 README 原文](https://github.com/concord-net/FlClash/blob/3bd22c49e67c1ae805a6278d102bd317435ad844/README_zh_CN.md)
>
> 以下为原开源项目的 README 原文，供参考。文中的截图、支持平台和下载入口均对应原项目。[查看 XUN LTS 安装包](https://github.com/XunAn523/XUN-FIclash/releases/tag/xun-v0.9.7.3-lts)。

<div align="center">

<img src="assets/images/icon.png" alt="FlClash" width="88">

# FlClash

基于 Concord 内核的多平台代理客户端，简单易用，开源无广告。

[English](README.md) · **简体中文**

[![Release](https://img.shields.io/github/v/release/concord-net/FlClash?style=flat-square&label=release)](https://github.com/concord-net/FlClash/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/concord-net/FlClash/total?style=flat-square&logo=github)](https://github.com/concord-net/FlClash/releases)
[![License](https://img.shields.io/github/license/concord-net/FlClash?style=flat-square)](LICENSE)
[![Telegram](https://img.shields.io/badge/Telegram-channel-26A5E4?style=flat-square&logo=telegram&logoColor=white)](https://t.me/FlClash)

[官网](https://concord-net.github.io/FlClash/zh) · [下载](#下载) · [更新日志](CHANGELOG.md) · [从源码构建](#从源码构建)

</div>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="snapshots/preview-dark.png">
    <img alt="FlClash 在 MacBook 与手机上的仪表盘" src="snapshots/preview.png" width="92%">
  </picture>
</p>

## 功能

- **一个应用覆盖 Android、Windows、macOS 和 Linux**，桌面端同时提供 x64 与 ARM64 版本。
- **Concord 内核**：规则分流、代理组、延迟测试、系统代理与 TUN 模式。
- **配置管理**：通过订阅链接或文件导入配置，内置编辑器，支持覆写脚本以及自定义规则、代理和代理组。
- **实时查看**连接、请求、DNS 查询和日志。
- **Material You 设计，融合 Apple 式交互**：支持动态取色、浅色与深色主题，连续曲率圆角，弹出面板可在几档高度间吸附，布局随屏幕从手机到桌面自适应；界面组件来自 [prism_ui](https://github.com/chen08209/prism_ui)。
- **备份与恢复**：通过 WebDAV 或本地文件。
- **平台细节**：Android 上有快捷设置磁贴、分应用代理和 Android TV 支持；桌面端有托盘菜单和全局快捷键。
- **开源无广告**，以 GPL-3.0 协议发布。

## 下载

从 [GitHub Releases](https://github.com/concord-net/FlClash/releases/latest) 获取最新版本，或打开
[官网](https://concord-net.github.io/FlClash/zh#download)，它会自动为你的设备选好安装包。

| 平台 | 安装包 | 说明 |
| --- | --- | --- |
| Android | `arm64`（arm64-v8a）、`armv7`（armeabi-v7a）、`amd64`（x86_64）三种 APK | 绝大多数手机选 `arm64`。也可以通过下方的 F-Droid 仓库安装。 |
| Windows 10 及以上 | 安装版（`.exe`）或便携版（`.zip`），分 x64 与 ARM64 | 骁龙等 ARM 架构笔记本选 ARM64。 |
| macOS 12 及以上 | Apple Silicon 与 Intel 两种 DMG | 也可以通过 Homebrew 安装。 |
| Linux | `.deb`、`.rpm` 和 AppImage，分 x64 与 ARM64 | 托盘依赖见下方说明。 |

<p>
  <a href="https://chen08209.github.io/FlClash-fdroid-repo/repo?fingerprint=789D6D32668712EF7672F9E58DEEB15FBD6DCEEC5AE7A4371EA72F2AAE8A12FD"><img alt="Get it on F-Droid" src="snapshots/get-it-on-fdroid.svg" height="56"></a>
  <a href="https://github.com/concord-net/FlClash/releases/latest"><img alt="Get it on GitHub" src="snapshots/get-it-on-github.svg" height="56"></a>
</p>

**Homebrew**

```bash
brew tap chen08209/tap
brew install --cask flclash
```

**macOS 首次打开**

应用未经 Apple 公证，macOS 第一次会拒绝打开。拖进“应用程序”后运行
`xattr -dr com.apple.quarantine /Applications/FlClash*.app`，或在“系统设置 > 隐私与安全性”里点“仍要打开”。之后的更新在应用内直接安装。

**Linux 托盘图标**

托盘图标是 StatusNotifierItem。KDE Plasma、XFCE 和多数面板直接显示；GNOME 需要安装 AppIndicator and KStatusNotifierItem Support 扩展。

**无人值守的桌面环境**

FlClash 要在免责声明被接受后才会启动核心。在容器等无人点击的环境里，可在应用的环境变量中设置
`FLCLASH_ACCEPT_DISCLAIMER=1`，首次启动时即视为接受。

## 使用

**通过链接导入配置。** 打开下面格式的链接，即可把订阅导入 FlClash。`clashmeta://` 和 `flclash://` 开头的链接同样可用。

```text
clash://install-config?url=<经过 URL 编码的订阅链接>
```

**Android 自动化。** Tasker、MacroDroid 等应用可以用下面的 Action 启动 Activity，从而启动、停止或切换代理：

```text
com.follow.clash.action.START
com.follow.clash.action.STOP
com.follow.clash.action.TOGGLE
```

在电脑上也可以通过 adb 触发：

```bash
adb shell am start -a com.follow.clash.action.TOGGLE
```

## 从源码构建

需要 [Flutter](https://docs.flutter.dev/get-started/install) 3.50（正式版构建使用 3.50.3）、[Go](https://go.dev/dl/) 1.27，
以及通过 rustup 安装的 [Rust](https://rustup.rs/)。桌面端需要在对应系统上构建，Android 在任意系统上都能构建。

```bash
git clone --recursive https://github.com/concord-net/FlClash.git
cd FlClash
flutter pub get
dart run tool/package.dart android   # 或 windows、macos、linux
```

安装包输出到 `dist/`。Go 内核和 Rust 库会在 Flutter 构建过程中一并编译。

| 平台 | 额外依赖 |
| --- | --- |
| Android | 带 NDK 的 Android SDK。加上 `--arch arm64` 可以只构建单个 ABI。 |
| Windows | 编译内核用的 GCC（MinGW-w64），以及打包安装程序用的 [Inno Setup](https://jrsoftware.org/isinfo.php) 6。 |
| macOS | Xcode 与 Node.js。脚本会通过 npm 安装 `appdmg`。 |
| Linux | Debian 或 Ubuntu。脚本会用 apt 安装构建所需的软件包，并下载 `appimagetool`。 |

其余选项可以运行 `dart run tool/package.dart --help` 查看，例如用 `--targets` 只构建部分安装包格式，用 `--dry-run` 列出这次会生成的文件。

## 支持

给仓库点一个 Star 是支持项目最简单的方式。问题讨论和更新通知请关注 [Telegram 频道](https://t.me/FlClash)，
Bug 与功能建议请提交到 [GitHub Issues](https://github.com/concord-net/FlClash/issues)。

<a href="https://star-history.com/#concord-net/FlClash&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=concord-net/FlClash&type=Date&theme=dark">
    <img alt="Star history" src="https://api.star-history.com/svg?repos=concord-net/FlClash&type=Date" width="640">
  </picture>
</a>

## 许可证

FlClash 以 [GPL-3.0 协议](LICENSE)发布。
