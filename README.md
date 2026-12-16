<div align="center">

<img src="assets/banner.svg" alt="双栏莫奈文件 DualMonet File Manager" width="100%"/>

<br/>

[![Android](https://img.shields.io/badge/Android-8.0%2B%20(API%2026%E2%80%9335)-3DDC84?style=flat-square&logo=android&logoColor=white)](https://developer.android.com/)
[![Kotlin](https://img.shields.io/badge/Kotlin-2.0.21-7F52FF?style=flat-square&logo=kotlin&logoColor=white)](https://kotlinlang.org/)
[![Jetpack Compose](https://img.shields.io/badge/Jetpack%20Compose-Material%203%20Monet-4F6354?style=flat-square&logo=jetpackcompose&logoColor=white)](https://developer.android.com/jetpack/compose)
[![APK Size](https://img.shields.io/badge/Release%20APK-3.49%20MB%20Single--DEX-2E7D32?style=flat-square)](https://github.com/huztr/DualMonetFileManager/releases/latest)
[![Release](https://img.shields.io/github/v/release/huztr/DualMonetFileManager?style=flat-square&color=4F6354&label=Release)](https://github.com/huztr/DualMonetFileManager/releases/latest)
[![Built with Gemini](https://img.shields.io/badge/Built%20with-Gemini%20Agent-4285F4?style=flat-square&logo=googlegemini&logoColor=white)](https://deepmind.google/technologies/gemini/)
[![License](https://img.shields.io/badge/License-MIT-A2D0AB?style=flat-square&labelColor=1B3624)](LICENSE)

<p>
  <b>现代 Material 3 莫奈动态取色 × MT 风格双栏高效操控 × APK 逆向与独立翻译插件生态</b><br/>
  <sub>🤖 本项目由 <b>Google Gemini（Gemini Agent）</b> 开发构建，由 <a href="https://github.com/huztr">@huztr</a> 策划维护与实机验证</sub>
</p>

<p>
  <a href="https://github.com/huztr/DualMonetFileManager/releases/latest"><b>⬇️ 下载最新 Release APK</b></a> ·
  <a href="#-界面与特性一览">界面一览</a> ·
  <a href="#-核心特性">核心特性</a> ·
  <a href="#-特权模式对比">特权模式</a> ·
  <a href="#-压缩包与-apk-逆向工具箱">逆向工具箱</a> ·
  <a href="#-独立插件仓库">插件库</a> ·
  <a href="#-安装与本地构建">构建</a> ·
  <a href="#-贡献者">贡献者</a> ·
  <a href="CHANGELOG.md">更新日志</a>
</p>

</div>

---

## 🖼️ 界面与特性一览

<p align="center">
  <img src="assets/showcase.svg" alt="双栏莫奈文件三大核心模块界面一览" width="100%"/>
</p>

| 维度 | 核心优势 |
| :--- | :--- |
| **极致轻量** | R8 深度裁剪 + 单 `classes.dex` 构建，全功能 Release APK 仅 **3.49 MB**，不预装任何臃肿插件或广告 SDK |
| **原生莫奈美学** | 纯 Jetpack Compose + Material 3 动态取色（Dynamic Color），自适应深浅主题，流畅的 60/120Hz 列表滚动体验 |
| **全栈特权适配** | 原生支持 **Shizuku**、**Dhizuku（设备所有者静默安装）** 与免 Root 的 **SAF** 透明访问 `Android/data` / `Android/obb` |
| **逆向开箱即用** | 内置 `ARSCLib`、`smali/dexlib2`、`apksig` 引擎，手机端直接查看/编辑 AXML、ARSC、多 DEX/Smali 与 V1–V3.1 签名 |
| **插件彻底解耦** | 12 款离线词典 / 免 Key 在线翻译 / AI 助手插件全部独立托管于 [`plugin-repo/`](plugin-repo/README.md)，按需一键订阅安装 |

---

## 🚀 核心特性

### 📂 1. 双栏高效文件管理
- **对称双栏 / 单栏自由切换**：左右双窗协同浏览，支持跨栏复制、移动、同步跳转、双栏目录差异对比。
- **多选分类过滤栏**：支持 **全部 / 文件夹 / 音频 / 压缩包 / 安装包 / 图片 / 视频 / 文档 / 其他** 多标签叠加过滤，点击选中、再次点击取消选中。
- **MT 风格实用细节**：
  - `Android/data` 与 `Android/obb` 目录自动在文件夹右下角渲染对应**应用图标徽标与中文名称**，一眼识别归属应用。
  - 解压、压缩、提取安装包或跨栏复制完成后，**自动滚屏定位目标文件并平滑闪烁高亮提示**。
  - 强大的批量重命名（正则替换、序号模板 `{n}` / `{name}` / `{ext}`、大小写转换与实时冲突检测）。
  - 支持文件回收站与定时自动清理策略（**一周 / 两周 / 一个月**）。
- **全盘分类与高级搜索**：基于 `MediaStore` 极速分类浏览，支持文件名/文本正文正则、大小写敏感、文件体积区间与修改时间范围检索。

### 🛡️ 2. 特权访问与系统应用管理
- **Shizuku + Dhizuku 双模式共存**：可同时启用，按场景分别使用 Shizuku 读写受限目录、Dhizuku 高速静默安装。
- **SAF 零特权兼容**：无需 Root 或电脑调试，自动引导授予 `Android/data/<package>` 与 `Android/obb/<package>` 目录持久化访问权限。
- **已安装应用面板**：半屏/全屏平滑切换查看应用包名、版本、签名与路径；支持一键提取单 `.apk` 或自动打包 `.apks` 到 `/storage/emulated/0/Monet File` 并询问是否定位。

### 🎬 3. 内置全能查看器与编辑器
| 工具模块 | 核心能力 |
| :--- | :--- |
| **图片查看器** | EXIF 方向自动修正、双指捏合缩放、双击放大、滑动切图、一键分享 |
| **音视频播放器** | 基于 `AndroidX Media3 ExoPlayer`，支持倍速播放、关键帧拖拽预览、专辑封面识别、播放队列与音频直享 |
| **代码 / 文本编辑器** | 行号显示、多字符编码重载、语法高亮辅助、搜索替换、双文件 Diff 差异对比 |
| **专有格式查看器** | 十六进制（Hex）查看器、SQLite 数据库表浏览器、TTF/OTF 字体预览、本地 HTML / SVG 预览 |

---

## 🔐 特权模式对比

| 能力 | 普通模式 | SAF 授权 | Shizuku | Dhizuku |
| :--- | :---: | :---: | :---: | :---: |
| 常规内部存储读写 & 压缩包/逆向 | ✅ | ✅ | ✅ | ✅ |
| `Android/data` 与 `Android/obb` 目录访问 | 仅限低版本 | ✅（按包授权） | ✅（全局免弹窗） | ⚠️ 需配合 SAF/Shizuku |
| APK / Split APKs 静默免确认安装 | ❌（系统弹窗） | ❌（系统弹窗） | ✅ | ✅（Device Owner 极速） |
| 是否需要 Root | 否 | 否 | 否（无线调试即可） | 否（ADB 一次性激活） |

---

## 🛠️ 压缩包与 APK 逆向工具箱

<table>
  <tr>
    <td width="50%" valign="top">
      <h4>📦 多格式压缩包直览</h4>
      <ul>
        <li>原生支持 <code>ZIP</code>（含 AES 加密）、<code>7Z</code>、<code>TAR</code>（<code>.gz</code> / <code>.bz2</code> / <code>.xz</code>）、<code>RAR</code></li>
        <li>免完整解压直接进包浏览、单条目提取、更新压缩与加密解压</li>
        <li>支持压缩包内直接预览图片、播放音视频与查看文本</li>
        <li>解压弹窗支持「解压到当前目录 / 文件夹」及「基于另一窗口路径」</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>🧬 APK / DEX / ARSC / AXML 逆向</h4>
      <ul>
        <li><b>APK 深度检视</b>：基于 <code>apksig</code> 校验 V1/V2/V3/V3.1 签名与 X.509 证书指纹，支持加固特征识别</li>
        <li><b>分包处理</b>：支持 <code>.apks</code> / <code>.xapk</code> / <code>.apkm</code> 安装、合并与重签名</li>
        <li><b>AXML &amp; ARSC</b>：二进制 <code>AndroidManifest.xml</code> 反编译、<code>resources.arsc</code> 字符串编辑与翻译模式</li>
        <li><b>DEX &amp; Smali</b>：基于 <code>smali/dexlib2</code> 支持多 DEX 编辑、字符串池检索、Smali 互转与批量汉化</li>
      </ul>
    </td>
  </tr>
</table>

---

## 🧩 独立插件仓库

> **纯净约定**：主程序 APK **不捆绑任何内置翻译插件**。所有离线词典、免 Key 在线翻译及 AI 编程/汉化插件均独立维护在 [`plugin-repo/`](plugin-repo/README.md)。

### 一键订阅地址（推荐）
打开 App 左侧抽屉 → `工具` → `插件` → `插件仓库`，添加以下订阅 URL 即可在线浏览、一键安装与更新：

```text
https://raw.githubusercontent.com/huztr/DualMonetFileManager/main/plugin-repo/index.json
```

> 也可将任意 `.dmplugin` / `.dmplugin.json` 文件放入手机存储，在双栏文件管理器中**直接轻点**弹出确认框安装。

<details>
<summary><b>📋 查看全部 12 款官方独立插件清单（点击展开）</b></summary>

<br/>

| 插件名称 | 版本 | 类型 | 网络 / Key | 核心特性 |
| :--- | :---: | :---: | :---: | :--- |
| **本地高速翻译（离线）** | `v2.0.0` | 离线词典 | 离线 · 免 Key | 内置 1,564 条 Android UI / 游戏 / 逆向词库 + 40 组句式引擎，零延迟毫秒级批量翻译 |
| **微软 Edge 翻译** | `v1.0.0` | 在线翻译 | 在线 · 免 Key | 国内直连，25 条/次原生批量 + 4 路并发 + 占位符保护 |
| **谷歌翻译 CN** | `v1.1.0` | 在线翻译 | 在线 · 免 Key | 18 条分块 + 4 路并发 + 结果缓存与自定义镜像回退 |
| **MyMemory 免费翻译** | `v1.0.0` | 在线翻译 | 在线 · 免 Key | 免费开源在线翻译备用源，支持占位符保护 |
| **Ollama 本地大模型** | `v1.0.0` | AI 批翻 | 局域网 · 免 Key | 连接本机或局域网 Ollama 服务实现隐私 AI 批量翻译 |
| **硅基流动 Qwen** | `v1.0.0` | AI / 批翻 | 在线 · 需 Key | 国内高速直连，15 条分块并发 + 自动注入字典术语 |
| **DeepSeek AI / 翻译** | `v1.1.0` | AI 助手 | 在线 · 需 Key | 支持编辑器 AI 辅助与 15 条分块批翻，自动术语注入 |
| **Google Gemini** | `v1.1.0` | AI 助手 | 在线 · 需 Key | OpenAI 兼容端点，长上下文逆向代码分析与批量汉化 |
| **OpenAI / 兼容中转** | `v1.1.0` | AI 助手 | 在线 · 需 Key | 适配 OpenAI 官方、One-API、New-API 等任意兼容接口 |
| **DeepL 翻译 API** | `v1.1.0` | 在线翻译 | 在线 · 需 Key | 官方 REST API，25 条/次原生批量提交 |
| **自定义 HTTP 翻译模板** | `v1.0.0` | 自定义模板 | 按需配置 | 自由定义 URL、请求头、JSON 模板与提取路径 |
| **自定义 HTTP AI 模板** | `v1.0.0` | 自定义模板 | 按需配置 | 自由接入任意第三方大模型或私有推理服务 |

</details>

---

## 🏗️ 项目架构

```mermaid
flowchart LR
    UI["🎨 Jetpack Compose UI\nMaterial 3 Monet · 双栏视图\n多选过滤 · 媒体/Hex/SQLite 查看器"]
    VM["🧠 MainViewModel & State\n双窗状态机 · 目录缓存 · 任务进度"]
    FS["📂 文件与压缩引擎\nLocal / MediaStore / RecycleBin\nZIP · 7Z · TAR · RAR"]
    PRIV["🛡️ 特权与授权层\nShizuku · Dhizuku · SAF"]
    REV["🧬 APK 逆向引擎\nARSCLib · smali/dexlib2 · apksig"]
    PLUG["🧩 独立插件运行时\nplugin-repo/ · 本地字典 · AI/HTTP 协议"]

    UI <--> VM
    VM --> FS
    VM --> PRIV
    VM --> REV
    VM --> PLUG
```

<details>
<summary><b>📁 仓库目录结构一览（点击展开）</b></summary>

```text
DualMonetFileManager/
├── app/                                # Android 主工程（Kotlin + Jetpack Compose）
│   ├── build.gradle.kts                # R8 裁剪配置与 ARSCLib bootclasspath 清理任务
│   ├── proguard-rules.pro              # 精细化混淆保持规则（单 classes.dex）
│   └── src/
│       ├── main/java/com/dualmonet/filemanager/
│       │   ├── ui/                     # 双栏主界面、媒体播放器、代码/逆向编辑器、主题
│       │   ├── model/                  # PaneState、文件模型、分类与排序状态
│       │   ├── engine/                 # 压缩包、APK/ARSC/DEX 逆向、特权安装、翻译插件引擎
│       │   └── audio/                  # Media3 后台音频播放控制器
│       └── test/                       # 39 项核心引擎 JVM 单元测试（CoreEnginesTest）
├── plugin-repo/                        # 独立插件仓库（12 款插件 + index.json + pack.ps1）
├── assets/                             # 项目展示资源（banner.svg / showcase.svg）
├── .github/                            # GitHub Actions CI 工作流与 Issue 模板
├── CHANGELOG.md                        # 版本更新日志
├── CONTRIBUTING.md                     # 贡献与插件开发指南
├── LICENSE                             # MIT 开源协议
└── README.md                           # 项目说明文档
```

</details>

---

## 📥 安装与本地构建

### 直接下载安装包
前往 [**GitHub Releases**](https://github.com/huztr/DualMonetFileManager/releases/latest) 下载最新签名版 Release APK（`v1.0.24`，**3.49 MB**，支持 Android 8.0+）。

### 从源码构建

**环境要求**：`JDK 17 / 21` · `Android SDK 35` (`minSdk = 26`, `targetSdk = 35`) · `Gradle 8.11.1` (AGP `8.7.3`, Kotlin `2.0.21`)

```bash
# 1. 克隆仓库
git clone https://github.com/huztr/DualMonetFileManager.git
cd DualMonetFileManager

# 2. 运行全部单元测试（39 项核心引擎测试）
./gradlew :app:testDebugUnitTest

# 3. 构建 R8 深度优化 Release APK（自动归档至 releases/）
./gradlew :app:lintVitalRelease :app:assembleRelease
```

<details>
<summary>Windows PowerShell 构建示例</summary>

```powershell
$env:JAVA_HOME='D:\jdk-21'
.\gradlew.bat :app:testDebugUnitTest :app:lintVitalRelease :app:assembleRelease
```

</details>

---

## ❓ 常见问题（FAQ）

<details>
<summary><b>为什么安装包只有 3.49 MB，翻译插件在哪里？</b></summary>
<p>为保持主程序纯净轻量、避免无用词库和网络依赖占用空间，所有翻译与 AI 插件均独立托管于 <code>plugin-repo/</code>。可在 App 左侧抽屉 <b>工具 → 插件 → 插件仓库</b> 添加本仓库的 <code>index.json</code> 订阅地址按需安装。</p>
</details>

<details>
<summary><b>Shizuku 和 Dhizuku 可以同时开启吗？</b></summary>
<p>可以共存。推荐在日常文件管理中使用 Shizuku 访问 <code>Android/data</code>，在安装应用时根据偏好选择 Dhizuku 或 Shizuku 静默安装。</p>
</details>

<details>
<summary><b>没有 Root 也能访问 Android/data 吗？</b></summary>
<p>可以。支持免 Root 的 SAF 分包授权，也支持通过系统无线调试激活 Shizuku 后全局访问。</p>
</details>

---

## 👥 贡献者

本项目核心代码、UI 设计实现、APK/DEX/ARSC 逆向工具箱、性能优化与独立插件体系均由 **Google Gemini（Gemini Agent）** 开发完成。

<table>
  <tr>
    <td align="center" width="180">
      <a href="https://github.com/huztr">
        <img src="https://github.com/huztr.png?size=80" width="64" height="64" alt="@huztr"/><br/>
        <b>@huztr</b>
      </a><br/>
      <sub>项目发起人 &amp; 维护者</sub>
    </td>
    <td align="center" width="180">
      <a href="https://github.com/gemini-code-assist">
        <img src="https://avatars.githubusercontent.com/u/200291788?v=4" width="64" height="64" alt="Gemini Agent"/><br/>
        <b>Gemini Agent</b>
      </a><br/>
      <sub>Google Gemini 核心开发</sub>
    </td>
  </tr>
</table>

---

## 🙏 开源致谢 & 参与贡献

欢迎阅读 [**贡献指南（CONTRIBUTING.md）**](CONTRIBUTING.md) 与 [**更新日志（CHANGELOG.md）**](CHANGELOG.md)。本项目的实现离不开以下优秀的开源组件：

- [REAndroid/ARSCLib](https://github.com/REAndroid/ARSCLib) (`Apache-2.0`) — 二进制 XML 与 ARSC 资源解析编辑
- [google/smali (dexlib2)](https://github.com/google/smali) (`BSD-3-Clause`) — DEX / Smali 读写与反编译
- [Android apksig](https://android.googlesource.com/platform/tools/apksig) (`Apache-2.0`) — APK V1 / V2 / V3 / V3.1 签名与证书校验
- [AndroidX Media3](https://github.com/androidx/media) (`Apache-2.0`) — 音视频播放引擎
- [Shizuku](https://github.com/RikkaApps/Shizuku) · [Dhizuku-API](https://github.com/iamr0s/Dhizuku-API) · [AndroidHiddenApiBypass](https://github.com/LSPosed/AndroidHiddenApiBypass)
- [Apache Commons Compress](https://commons.apache.org/proper/commons-compress/) · [XZ for Java](https://tukaani.org/xz/java.html) · [Zip4j](https://github.com/srikanth-lingala/zip4j) · [junrar](https://github.com/junrar/junrar)

---

## 📄 开源协议

本项目基于 [**MIT License**](LICENSE) 协议开源，欢迎 Star、Fork、提交 Issue 与 Pull Request！
