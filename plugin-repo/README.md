# DualMonet 插件库（Plugin Repository）

本目录是 **双栏莫奈文件（DualMonet File Manager）** 的独立插件仓库，可直接单独初始化并推送为一个 GitHub 仓库（App 本体**不再**预置任何插件，全部交由用户自由按需安装与卸载）。

## 目录结构

```text
plugin-repo/
├── index.json                                # 仓库索引（供 App“插件仓库”订阅）
├── README.md                                 # 本说明文档
├── pack.ps1                                  # 将 local-fast-translate/ 重新打包为 .dmplugin 的辅助脚本
└── plugins/
    ├── local-fast-translate.dmplugin             # 自包含离线双语翻译插件包（v2.0.0：1560+ 词条 ZIP）
    ├── local-fast-translate/
    │   ├── plugin.json                           # 插件清单源码
    │   └── dict.tsv                              # 离线英汉双向 UI 词库（1560+ 条，可自由扩充）
    ├── microsoft-edge-translate.dmplugin.json    # 微软 Edge 翻译（免 Key，国内直连 25 条原生批量）
    ├── google-translate-cn.dmplugin.json         # 谷歌翻译CN（18 条分块 + 4 路并发 + 镜像回退）
    ├── siliconflow-qwen.dmplugin.json            # 硅基流动 Qwen 翻译 / AI（国内直连，需自备 Key）
    ├── ollama-local-ai.dmplugin.json             # Ollama 本机 / 局域网大模型隐私翻译（免 Key）
    ├── mymemory-free.dmplugin.json               # MyMemory 免费翻译备用源（免 Key）
    ├── deepseek-ai.dmplugin.json                 # DeepSeek AI / 批量翻译（需自备 API Key）
    ├── openai-compatible.dmplugin.json           # OpenAI / One-API / 兼容中转模板
    ├── gemini-ai.dmplugin.json                   # Google Gemini（OpenAI 兼容端点，需自备 API Key）
    ├── deepl-api.dmplugin.json                   # DeepL 翻译 API（25 条原生批量，需自备 Auth Key）
    ├── custom-http-translate.dmplugin.json       # 自定义 HTTP 翻译插件模板
    └── custom-http-ai.dmplugin.json              # 自定义 HTTP AI 助手插件模板
```

## 推送到独立 GitHub 仓库

在 `plugin-repo` 目录内执行：

```bash
git init -b main
git add .
git commit -m "init: DualMonet plugin repository"
git remote add origin https://github.com/<你的用户名>/<插件仓库名>.git
git push -u origin main
```

## 在 App 内安装插件（三种方式）

1. **订阅 GitHub 插件仓库（推荐）**：打开左侧抽屉 `工具 → 插件 → 插件仓库` 标签页，添加：
   ```text
   https://raw.githubusercontent.com/huztr/DualMonetFileManager/main/plugin-repo/index.json
   ```
   刷新即可浏览并一键安装或更新插件。
2. **文件管理器直接点击安装**：将 `.dmplugin` 或 `.dmplugin.json` 复制到手机，直接在双栏文件管理器中**轻点文件**即可弹出安装确认框。
3. **手动导入 / 粘贴 JSON**：在 `工具 → 插件` 中点击「本地安装」或右上角「粘贴 JSON 导入」。

## 插件协议说明

| `protocol` | 用途 | 备注 |
| :--- | :--- | :--- |
| `LOCAL_FAST_OFFLINE` | 本地高速离线翻译 | 配合 `.dmplugin` ZIP 包内的 `dict.tsv`（`lexiconPath`）运行，零网络请求，且优先命中用户字典 |
| `MICROSOFT_EDGE_FREE` | 微软 Edge 免费翻译 | 25 条/次原生批量提交 + 4 路并发 + 占位符保护与自动重试，免 API Key |
| `GOOGLE_TRANSLATE_CN` | 谷歌免费翻译接口 | 18 条/次分块打包、4 路并发、镜像回退与占位符保护 |
| `OPENAI_COMPATIBLE` | OpenAI 兼容 AI / 批翻 | 支持仅填域名或 `/v1`，App 自动补全 `/chat/completions` |
| `DEEPL_API` | DeepL REST API | 支持 25 条/次原生批量 |
| `CUSTOM_HTTP_TRANSLATE` | 自定义 HTTP 翻译 | 请求模板支持 `{{text}}`、`{{text_url}}`、`{{text_json}}`、`{{source}}`、`{{target}}`、`{{apiKey}}` |
| `CUSTOM_HTTP_AI` | 自定义 HTTP AI 助手 | 请求模板支持 `{{prompt}}`、`{{prompt_json}}`、`{{code}}`、`{{code_json}}`、`{{language}}`、`{{apiKey}}` |