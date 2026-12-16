# 更新日志 / Changelog

本文档记录 **双栏莫奈文件（DualMonet File Manager）** 的主要版本演进。

## [v1.0.24] (Build 25) - 2026-12-15

### ✨ 新增与改进
- **开源发布**：以 MIT 协议正式开源完整 Android 工程源码与独立插件库 `plugin-repo/`。
- **多选分类过滤栏**：重构文件列表顶部标签过滤，支持 **全部 / 文件夹 / 音频 / 压缩包 / 安装包 / 图片 / 视频 / 文档 / 其他** 多选叠加过滤，初次点击选中、再次点击取消选中。
- **音频直享能力**：内置 Media3 音频播放面板顶部新增一键「分享音频」按钮（带防连击保护）。
- **MT 风格细节体验**：
  - `Android/data` 与 `Android/obb` 应用目录右下角自动展示对应应用图标徽标。
  - 解压、压缩与安装包提取完成后自动滚屏定位目标文件并平滑闪烁提示。
  - 已安装应用支持半屏/全屏面板切换、点击外部关闭、提取至根目录 `/Monet File` 并询问自动定位。
  - 回收站支持自动定时清理（一周 / 两周 / 一个月）。
- **Shizuku + Dhizuku 双特权共存**：支持 `Dhizuku` 设备所有者与 `Shizuku` 静默安装 APK / Split APKs。
- **独立插件库解耦**：主程序不再预装任何插件，12 款插件独立托管于 `plugin-repo/`，离线词典升级至 `v2.0.0`（1,564 条词库 + 句式引擎）。

### 🐛 修复与优化
- **彻底修复媒体分享卡死与 `Missing android.support.FILE_PROVIDER_PATHS`**：
  - 构建期新增 `stripArsclibBootclasspath` 任务，自动剥离 `ARSCLib-1.4.0.jar` 中的 6 个 Android Bootclasspath 存根类，消除 R8 误优化 `FileProvider$SimplePathStrategy` 的根因。
  - `MainActivity` 补充 `configChanges` 与 `ClipData` MIME 匹配、分享防连击与 IO 线程规范化路径，防止分享弹窗切换导致播放器销毁或卡死。
- **极致体积压缩**：精细化 R8 `proguard-rules.pro` 与资源裁剪，Release APK 体积缩减至 **3.49 MB**（单 `classes.dex`），全部 39 项单元测试通过。
