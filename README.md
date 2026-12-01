# Tinsou 听述 · 官网

> App 的完整介绍（功能 / 技术栈 / 隐私 / 许可 / 测试）见 [APP.md](./APP.md)。

[Tinsou 听述](https://tinsouapp.com/) 是一款把「听」和「说」放在一起练的英语学习 App 的官网。
纯静态页面（无框架、无外链 CDN、无字体下载），托管在 GitHub Pages + 自有域名，不需要服务器。

- **官网**：<https://tinsouapp.com/>
- **隐私政策**：<https://tinsouapp.com/privacy.html>
- **版本清单**（App「检查更新」读它）：<https://tinsouapp.com/version.json>
- **下载最新版**：<https://github.com/nicktsang19/tinsou-site/releases/latest>
- **反馈邮箱**：<hi@tinsouapp.com>（ImprovMX 转发到开发者邮箱）

## 目录

| 文件 | 说明 |
| --- | --- |
| `index.html` | 首页：首屏 + 手机样机、6 个功能卡、内容量（17 套词库 65 140 词 / 1 013 句听力对话 / 近 3 000 条口语语料）、买断价格、来源与许可、下载入口 |
| `privacy.html` | 隐私政策（与 App 内「关于 → 隐私政策」一致） |
| `version.json` | App「检查更新」读取的版本清单 |
| `assets/` | Logo、favicon、iOS 触屏图标 |
| `_preview/` | 本地截图自检产物（不参与部署） |
| `serve.ps1` | 本地预览脚本（可选） |

> 安装包**不进仓库**（60 MB 会把仓库撑大），统一放
> [Releases](https://github.com/nicktsang19/tinsou-site/releases)，`.gitignore` 已忽略 `*.apk`。

## 本地预览 / 截图自检

```powershell
python -m http.server 8090 --directory .
# 打开 http://127.0.0.1:8090/

# 或者无头 Chrome 截图（和 CI 里用的一致）
& "C:\Program Files\Google\Chrome\Application\chrome.exe" --headless=new --disable-gpu `
  --hide-scrollbars --window-size=390,1600 --screenshot="_preview\mobile.png" `
  "file:///D:/Nicktsang_projects/listening-app/site/index.html"
```

## 发新版怎么改（维护者看这里）

1. **打包 App**：`dist/tinsou-vX.Y.Z.apk`（versionCode 必须比上一版大）；
2. **建 Release**：tag 用 `vX.Y.Z`，把 APK 传成附件（`tools/scripts/publish_to_github.ps1` 会做）；
3. **改 `version.json`**：
   ```json
   {
     "version": "X.Y.Z",
     "versionCode": <构建号>,
     "url": "https://github.com/nicktsang19/tinsou-site/releases/download/vX.Y.Z/tinsou-vX.Y.Z.apk",
     "notes": "这一版改了什么"
   }
   ```
4. **改 `index.html`**：下载按钮 `href` 换成上面的 `url`，页面上的版本号 / 安装包体积同步；
5. 推送到 `main`，GitHub Pages 1 分钟左右自动刷新。

> `versionCode` 是 App 判断「要不要提示更新」的唯一依据，只认它，不认版本名字符串。
> 忘了改它，用户就永远收不到更新提示。

### 推送方式

正常情况：

```powershell
git add -A; git commit -m "site: vX.Y.Z"; git push
```

国内网络经常连不上 `github.com:443`（`Recv failure` / `Failed to connect`），这时用
GitHub Contents API 单文件更新（`tools/scripts/publish_to_github.ps1` 里已有实现）：

```powershell
# 取旧文件的 sha → PUT 新内容（base64）
$sha = (Invoke-RestMethod -Uri "https://api.github.com/repos/nicktsang19/tinsou-site/contents/version.json" -Headers $h).sha
$body = @{ message = "site: vX.Y.Z"; content = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($json)); sha = $sha } | ConvertTo-Json
Invoke-RestMethod -Method Put -Uri "https://api.github.com/repos/nicktsang19/tinsou-site/contents/version.json" -Headers $h -Body $body
```

## 域名与 HTTPS

- 域名：`tinsouapp.com`（阿里云购买，DNS 用阿里云默认的 `dns1/dns2.hichina.com`）
- 解析：4 条 A 记录指向 GitHub Pages（185.199.108–111.153）+ `www` CNAME → `nicktsang19.github.io`
- GitHub Pages：Custom domain 填 `tinsouapp.com`，勾选 **Enforce HTTPS**（证书签发后生效）
- 邮件：ImprovMX 的 MX（`mx1/mx2.improvmx.com`）+ SPF，`hi@tinsouapp.com` 转发到作者邮箱
- 仓库根目录的 `CNAME` 必须保留（`tools/scripts/set_custom_domain.ps1` 会写）

## 版权与来源

- 词库：开源项目 [qwerty-learner](https://github.com/RealKai42/qwerty-learner)（MIT）
- 真实语料：Tatoeba 英汉句对（**CC BY 2.0 FR**），句子版权归各贡献者所有
- 高频句式 / 逻辑连接 / 长难句 / 考试口语 / 日常基础 / 常用短句：项目自建原创示例句
- 口语高频词汇：本 App 语料词频 + qwerty-learner 释义

© 2026 Tinsou 听述
