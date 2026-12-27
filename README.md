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

<details>
<summary>English · FlClash XUN 0.9.7.3 LTS stable release</summary>

[Windows x64 installer](https://github.com/XunAn523/XUN-FIclash/releases/download/xun-v0.9.7.3-lts/FlClash-XUN-0.9.7.3-Windows-x64-Setup.exe) · [Android ARM64 APK](https://github.com/XunAn523/XUN-FIclash/releases/download/xun-v0.9.7.3-lts/FlClash-XUN-0.9.7.3-LTS-Android-arm64-v8a.apk) · [Android ARMv7 APK](https://github.com/XunAn523/XUN-FIclash/releases/download/xun-v0.9.7.3-lts/FlClash-XUN-0.9.7.3-LTS-Android-armeabi-v7a.apk) · [Release notes and checksums](https://github.com/XunAn523/XUN-FIclash/releases/tag/xun-v0.9.7.3-lts)

Choose ARM64 for most Android phones or ARMv7 for older 32-bit devices. Both require Android 7.0 or later. The Android app uses its own package ID and signing key. You can install it alongside the upstream app and import your configuration separately. The unsigned Windows installer retains the XUN installation ID and profile directory.

The light theme pairs warm white with chestnut brown. Dark mode uses warm charcoal, cream text and caramel accents. Use the sun or moon at the bottom left of the desktop sidebar to switch themes.

</details>

---

## 原开源项目参考 README

> **原项目 GitHub** · [concord-net/FlClash](https://github.com/concord-net/FlClash) · [查看本版所依据的 README 原文](https://github.com/concord-net/FlClash/blob/3bd22c49e67c1ae805a6278d102bd317435ad844/README.md)
>
> 以下为原开源项目的 README 原文，供参考。文中的截图、支持平台和下载入口均对应原项目。[查看 XUN LTS 安装包](https://github.com/XunAn523/XUN-FIclash/releases/tag/xun-v0.9.7.3-lts)。
>
> **Upstream README for reference.** The original text below describes [concord-net/FlClash](https://github.com/concord-net/FlClash). Use the [XUN release page](https://github.com/XunAn523/XUN-FIclash/releases/tag/xun-v0.9.7.3-lts) for this edition.
>
> [阅读原项目的简体中文说明](README_zh_CN.md#原开源项目参考-readme)

<div align="center">

<img src="assets/images/icon.png" alt="FlClash" width="88">

# FlClash

A multi-platform proxy client based on the Concord core. Simple to use, open source and ad-free.

**English** · [简体中文](README_zh_CN.md)

[![Release](https://img.shields.io/github/v/release/concord-net/FlClash?style=flat-square&label=release)](https://github.com/concord-net/FlClash/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/concord-net/FlClash/total?style=flat-square&logo=github)](https://github.com/concord-net/FlClash/releases)
[![License](https://img.shields.io/github/license/concord-net/FlClash?style=flat-square)](LICENSE)
[![Telegram](https://img.shields.io/badge/Telegram-channel-26A5E4?style=flat-square&logo=telegram&logoColor=white)](https://t.me/FlClash)

[Website](https://concord-net.github.io/FlClash) · [Download](#download) · [Changelog](CHANGELOG.md) · [Build from source](#build-from-source)

</div>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="snapshots/preview-dark.png">
    <img alt="FlClash dashboard on a MacBook and a phone" src="snapshots/preview.png" width="92%">
  </picture>
</p>

## Features

- **One app for Android, Windows, macOS and Linux**, with x64 and ARM64 builds on the desktop.
- **Concord core** with rule routing, proxy groups, latency tests, system proxy and TUN mode.
- **Profiles** from a subscription link or a file, with a built-in editor, override scripts, and custom rules,
  proxies and proxy groups.
- **Live views** of connections, requests, DNS queries and logs.
- **Material You design with Apple-style interaction**: dynamic color, light and dark themes, continuous corners,
  sheets that snap between heights, and layouts that adapt from phones to desktops, built on the
  [prism_ui](https://github.com/chen08209/prism_ui) component library.
- **Backup and restore** through WebDAV or a local file.
- **Platform touches**: a Quick Settings tile, per-app proxy and Android TV support on Android; a tray menu and
  global hotkeys on the desktop.
- **Open source and ad-free**, licensed under GPL-3.0.

## Download

Get the latest build from [GitHub Releases](https://github.com/concord-net/FlClash/releases/latest), or open the
[website](https://concord-net.github.io/FlClash#download), which picks the right file for your device.

| Platform | Packages | Notes |
| --- | --- | --- |
| Android | APK for `arm64` (arm64-v8a), `armv7` (armeabi-v7a) and `amd64` (x86_64) | Most phones use `arm64`. Also on the F-Droid repository below. |
| Windows 10 and later | Installer (`.exe`) or portable `.zip`, for x64 and ARM64 | Pick ARM64 on Snapdragon and other ARM laptops. |
| macOS 12 and later | DMG for Apple Silicon and Intel | Also on Homebrew. |
| Linux | `.deb`, `.rpm` and AppImage, for x64 and ARM64 | See the tray note below. |

<p>
  <a href="https://chen08209.github.io/FlClash-fdroid-repo/repo?fingerprint=789D6D32668712EF7672F9E58DEEB15FBD6DCEEC5AE7A4371EA72F2AAE8A12FD"><img alt="Get it on F-Droid" src="snapshots/get-it-on-fdroid.svg" height="56"></a>
  <a href="https://github.com/concord-net/FlClash/releases/latest"><img alt="Get it on GitHub" src="snapshots/get-it-on-github.svg" height="56"></a>
</p>

**Homebrew**

```bash
brew tap chen08209/tap
brew install --cask flclash
```

**macOS first launch**

The app is not notarized, so macOS refuses to open it the first time. After dragging it to Applications, run
`xattr -dr com.apple.quarantine /Applications/FlClash*.app`, or choose Open Anyway under System Settings > Privacy &
Security. Later updates install from inside the app.

**Linux tray icon**

The tray icon is a StatusNotifierItem. KDE Plasma, XFCE and most panels show it as is; GNOME needs the
AppIndicator and KStatusNotifierItem Support extension.

**Unattended desktop**

FlClash starts the core only after the disclaimer is accepted. Where nobody can click it, such as a container, set
`FLCLASH_ACCEPT_DISCLAIMER=1` in the app's environment to accept it on first launch.

## Usage

**Import a profile from a link.** Opening a link in this form imports the subscription into FlClash. The `clashmeta://`
and `flclash://` schemes work the same way.

```text
clash://install-config?url=<URL-encoded subscription link>
```

**Automate on Android.** Tasker, MacroDroid and similar apps can start, stop or toggle the proxy by starting an
activity with one of these actions:

```text
com.follow.clash.action.START
com.follow.clash.action.STOP
com.follow.clash.action.TOGGLE
```

From a computer, the same works over adb:

```bash
adb shell am start -a com.follow.clash.action.TOGGLE
```

## Build from source

You need [Flutter](https://docs.flutter.dev/get-started/install) 3.50 (release builds use 3.50.3),
[Go](https://go.dev/dl/) 1.27 and [Rust](https://rustup.rs/) installed through rustup. Each platform builds on its own
host, except Android, which builds anywhere.

```bash
git clone --recursive https://github.com/concord-net/FlClash.git
cd FlClash
flutter pub get
dart run tool/package.dart android   # or windows, macos, linux
```

Packages land in `dist/`. The Go core and the Rust libraries are compiled as part of the Flutter build.

| Platform | Also needed |
| --- | --- |
| Android | Android SDK with the NDK. Add `--arch arm64` to build a single ABI. |
| Windows | GCC (MinGW-w64) for the core and [Inno Setup](https://jrsoftware.org/isinfo.php) 6 for the installer. |
| macOS | Xcode and Node.js. The script installs `appdmg` through npm. |
| Linux | Debian or Ubuntu. The script installs the build packages with apt and downloads `appimagetool`. |

Run `dart run tool/package.dart --help` for the remaining options, such as `--targets` to build only some package formats or `--dry-run` to list the files a run would write.

## Support

Starring the repository is the easiest way to support the project. Questions and announcements go to the
[Telegram channel](https://t.me/FlClash); bugs and feature requests go to
[GitHub Issues](https://github.com/concord-net/FlClash/issues).

<a href="https://star-history.com/#concord-net/FlClash&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=concord-net/FlClash&type=Date&theme=dark">
    <img alt="Star history" src="https://api.star-history.com/svg?repos=concord-net/FlClash&type=Date" width="640">
  </picture>
</a>

## License

FlClash is released under the [GPL-3.0 license](LICENSE).
