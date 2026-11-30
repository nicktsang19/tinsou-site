# Tinsou 听述 · 官网

[Tinsou 听述](https://nicktsang19.github.io/tinsou-site/) 是一个把「听」和「说」放在一起练的英语学习 App 的官方网站。
纯静态页面，托管在 GitHub Pages，不需要服务器。

- **官网首页**：https://nicktsang19.github.io/tinsou-site/
- **隐私政策**：https://nicktsang19.github.io/tinsou-site/privacy.html
- **下载最新版**：https://github.com/nicktsang19/tinsou-site/releases/latest
- **反馈邮箱**：3162464170@qq.com

## 这个仓库里有什么

| 文件 | 说明 |
| --- | --- |
| `index.html` | 官网首页：介绍、功能、内容量（17 套词库 65 140 词 + 1013 句听力对话 + 2250 句口语）、买断价格、下载入口 |
| `privacy.html` | 隐私政策（与 App 内「关于 → 隐私政策」内容一致） |
| `version.json` | App「检查更新」读取的版本清单 |
| `assets/` | Logo、favicon、iOS 触屏图标 |
| `serve.ps1` | 本地预览脚本（可选） |

> 安装包**不放在仓库里**（60 MB 会把仓库撑大），统一放在
> [Releases](https://github.com/nicktsang19/tinsou-site/releases)，仓库里的 `.gitignore` 已忽略 `*.apk`。

## 本地预览

```powershell
python -m http.server 8090 --directory .
# 打开 http://127.0.0.1:8090/
```

或双击 `serve.ps1`。

## 发新版怎么改（维护者看这里）

1. **打包 App**：`dist/tinsou-vX.Y.Z.apk`（versionCode 必须比上一版大）；
2. **建 Release**：tag 用 `vX.Y.Z`，把 APK 传成附件；
3. **改 `version.json`**：
   ```json
   {
     "version": "X.Y.Z",
     "versionCode": <构建号>,
     "url": "https://github.com/nicktsang19/tinsou-site/releases/download/vX.Y.Z/tinsou-vX.Y.Z.apk",
     "notes": "这一版改了什么"
   }
   ```
4. **改 `index.html`**：下载按钮 `href` 换成上面的 `url`，页面上的版本号同步；
5. 提交推送，GitHub Pages 1 分钟左右自动刷新。

> `versionCode` 是 App 判断「要不要提示更新」的依据，只认它，不认版本名字符串。
> 忘了改它，用户就永远收不到更新提示。

## 版权与来源

- 词库：开源项目 [qwerty-learner](https://github.com/RealKai42/qwerty-learner)（MIT）
- 真实语料：Tatoeba 英汉句对（**CC BY 2.0 FR**），句子版权归各贡献者所有
- 高频句式 / 逻辑连接 / 长难句 / 考试口语：项目自建原创示例句

© 2026 Tinsou 听述
