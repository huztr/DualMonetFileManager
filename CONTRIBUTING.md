# 贡献指南 / Contributing

欢迎为 **双栏莫奈文件（DualMonet File Manager）** 提交 Bug 修复、新功能、文档改进或新的独立翻译/AI 插件！

## 1. 开发与测试环境

- **JDK**: 17 或 21
- **Android SDK**: `compileSdk = 35`、`minSdk = 26`、`targetSdk = 35`
- **Gradle**: `8.11.1`（AGP `8.7.3`，Kotlin `2.0.21`）

提交 PR 前请确认以下命令全部通过：

```bash
./gradlew :app:testDebugUnitTest :app:lintVitalRelease :app:assembleRelease
```

## 2. 项目设计原则

1. **轻量与纯净**：保持主程序单 `classes.dex` 与极小体积，避免引入重型第三方依赖，**不要将翻译插件或词典内置打包进 APK**。
2. **R8 安全性**：修改依赖或 `app/proguard-rules.pro` 后，务必使用 Release 构建实测 `FileProvider` 分享、Shizuku/Dhizuku 特权安装与 APK/ARSC/DEX 逆向功能。
3. **Material 3 Monet 一致性**：新增界面优先复用 `MaterialTheme.colorScheme` 动态取色与圆角层级规范。

## 3. 贡献新的独立插件

所有翻译与 AI 助手插件统一放在 [`plugin-repo/`](plugin-repo/README.md)：

- 单文件配置插件使用 `.dmplugin.json`（参考 `plugin-repo/plugins/deepseek-ai.dmplugin.json` 或 `custom-http-translate.dmplugin.json`）。
- 带离线词库等附加资源的插件使用 `.dmplugin`（ZIP 包，包含 `plugin.json` 与 `dict.tsv`，可使用 `plugin-repo/pack.ps1` 打包）。
- 新增或升级插件后，请同步更新 `plugin-repo/index.json` 的版本号与描述。
