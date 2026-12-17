# RemoveMacAI

[English](README.md) | 简体中文

> **Fork 说明：** 本仓库是 [omlahore/RemoveMacAI](https://github.com/omlahore/RemoveMacAI)（MIT 许可）的非官方分支。本分支已解锁 Pro 功能，无需许可证密钥或订阅。预编译的应用包发布在 [Releases](https://github.com/doxy35301-pixel/RemoveMacAI-free-pro/releases/latest) 页面，也可以[从源码构建](#从源码构建本分支)。如果你想使用官方版本或支持原作者，请前往上游仓库。

关闭 Mac 上的 Apple Intelligence，并删除它下载的模型。每项更改在执行前都会先列给你看，之后也都可以撤销。应用免费、开源，界面支持简体中文。

<p align="center">
  <b>本分支已解锁 Pro。</b>无需密钥或订阅，请<a href="#下载应用本分支">下载最新应用</a>或<a href="#从源码构建本分支">从源码构建</a>。
</p>

## 安装

### Homebrew（本分支）

```sh
brew tap doxy35301-pixel/tap
brew install --cask remove-macai
```

该 cask 会把应用安装到“应用程序”，并把内置命令行工具链接为 `removemacai`。在 Homebrew 7 及以上版本中，如果 Homebrew 拒绝加载该 tap，请先运行 `brew trust --cask doxy35301-pixel/tap/remove-macai`。如果已安装上游命令行公式 `omlahore/tap/removemacai`，请先运行 `brew uninstall removemacai`，避免两个 tap 链接同一个命令。

### 下载应用（本分支）

预编译的应用包发布在 [Releases](https://github.com/doxy35301-pixel/RemoveMacAI-free-pro/releases/latest) 页面，仅支持 arm64，使用 ad-hoc 签名。下载 zip 后把应用移到“应用程序”：

```sh
unzip RemoveMacAI-*-arm64.zip
ditto RemoveMacAI.app /Applications/RemoveMacAI.app
open /Applications/RemoveMacAI.app
```

### 从源码构建（本分支）

克隆仓库后构建应用：

```sh
git clone https://github.com/doxy35301-pixel/RemoveMacAI-free-pro.git
cd RemoveMacAI-free-pro
tools/build-app.sh
ditto .build/RemoveMacAI.app /Applications/RemoveMacAI.app
open /Applications/RemoveMacAI.app
```

只安装 Command Line Tools 也能构建：`Sources/removemacai/StateShim.swift` 提供了 `LocalState` 属性包装器，因此不需要完整 Xcode 里的 `SwiftUIMacros` 编译器插件。

应用使用 ad-hoc 签名，未经 Apple 公证。第一次打开时如果 macOS 提示无法验证，请打开“系统设置” › “隐私与安全”，向下滚动并点击“仍要打开”。知识图谱检查需要在“系统设置” › “隐私与安全” › “完全磁盘访问权限”中授权；替换或重新构建应用后请关闭再打开该开关，因为 ad-hoc 签名会变化。

### 命令行

应用包里的可执行文件同时也是命令行工具：

```sh
/Applications/RemoveMacAI.app/Contents/MacOS/RemoveMacAI pro status
```

开发时 `swift build` 生成的程序位于 `.build/debug/removemacai`。本分支的 tap 安装应用 cask，并把内置命令行工具链接为 `removemacai`；上游 tap `omlahore/tap` 安装的是未解锁的官方命令行版本。

## 使用

打开应用，点击“关闭 Apple Intelligence…”，查看更改列表，然后点击“应用”。macOS 会要求你在“系统设置” › “通用” › “设备管理”中安装一个描述文件，这一步只能由你自己点击。

想保留某项功能（例如写作工具或 Siri），在 Apple Intelligence 页面把它打开即可。保留的功能会保留它需要的模型，因此腾出的空间会少一些。

侧边栏的“显示更多工具”里还有：关闭分析数据和个性化广告、减少弹窗、调整访达和程序坞、关闭其他应用的后台项目、清理磁盘空间。

常用命令：

| 命令 | 作用 |
|---|---|
| `removemacai` | 显示 Apple Intelligence 的状态，然后将其关闭 |
| `removemacai status` | 显示每项功能的状态和模型大小 |
| `removemacai off --keep writing-tools` | 关闭 Apple Intelligence，但保留写作工具 |
| `removemacai on` | 重新打开 Apple Intelligence |
| `removemacai revert` | 撤销 RemoveMacAI 所做的全部更改 |

## 常见问题

**macOS 更新后会恢复原样吗？**
描述文件在更新后仍然有效。如果更新重置了其他设置，RemoveMacAI 会显示哪些设置没有应用，你可以重新应用。

**macOS 更新下载到一半停住了。**
RemoveMacAI 1.3.3 及更早版本安装的描述文件会导致这个问题：macOS 会反复重试被阻止的模型，在 Mac 保持唤醒的情况下大约持续 2 小时，之后才会安装更新（[#109](https://github.com/omlahore/RemoveMacAI/issues/109)）。请先更新到最新版本，并在更新 macOS 前至少 3 小时安装新的描述文件。已经开始的下载会继续重试旧地址，直到超时，重新启动也不会中断它。

**删除模型后，“储存空间”里仍然显示 Apple Intelligence。**
macOS 会按自己的安排删除这些文件，所以“储存空间”可能在一段时间内仍把它们计算在内。

**听写还能用吗？**
可以。听写是单独的设置，它的语音模型不会被删除。

**RemoveMacAI 会联网吗？**
它不收集任何数据。只有在你点击“检查更新…”时才会连接 GitHub。本分支无需密钥即可使用 Pro，许可证校验代码已移除，不会连接 Polar。

## RemoveMacAI Pro

以上功能全部免费。Pro 会在每次 macOS 更新后自动恢复被重置的设置，并在每个星期日把可以自行重建的文件移到废纸篓。

**本分支默认已解锁 Pro。** `Sources/removemacai/Pro.swift` 中的 `Pro.unlockedForAll` 为 `true`，无需许可证密钥、Polar 结账或订阅。应用里的 Pro 页面会直接显示开关，命令行也无需激活即可使用：

```
removemacai pro watch on
removemacai pro clean on
```

上游版本仍以付费方式出售 Pro；如果想支持原作者，请前往[上游仓库](https://github.com/omlahore/RemoveMacAI)。

## 系统要求

搭载 Apple 芯片的 Mac。

| macOS | 状态 |
|---|---|
| 27 | 支持。本分支的发布版本在 27.3 上构建并测试。 |
| 26 | 自上游 1.1.0 起可运行，上游主要在 27 上测试。 |
| 15.1 及以上（Sequoia） | 上游仍在测试。15 上没有空间照片，因此不包含该功能。 |
| 15.0 及更早 | 不支持，Apple Intelligence 从 15.1 才开始提供。 |

## 卸载

在应用中点击“全部撤销”，或运行 `removemacai revert`，然后删除应用。如果通过 Homebrew 安装，请运行 `brew uninstall --cask remove-macai`（加上 `--zap` 可同时删除应用保存的数据）。

更多内容（完整功能列表、MDM 部署、iPhone 和 iPad 描述文件、工作原理）请看[英文说明](README.md)。遇到上游项目的问题，可以在[上游 Issues](https://github.com/omlahore/RemoveMacAI/issues) 里用中文反馈。

RemoveMacAI 由 [Om Lahore](https://omlahore.github.io) 在上游维护。如果上游项目对你有帮助，可以在 GitHub 上[赞助原作者](https://github.com/sponsors/omlahore)。本分支没有单独的赞助渠道。
