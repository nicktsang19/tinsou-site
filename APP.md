<!-- 本文件是 Tinsou 听述 App 的 README，同步自开发仓库；App 源码未公开（商业考虑）。 -->
<!-- 官网源文件在本仓库根目录：index.html / buy.html / changelog.html / privacy.html / version.json / download/。 -->

# Tinsou 听述

**听得清，说得出。** 一款把「听」和「说」放在一起练的 Android 英语学习 App。

首页左右滑动切换两个平级模块：

| 模块 | 怎么练 |
| --- | --- |
| **听力练习**（绿） | 听发音 → 选意思 / 听写 / 自评；答对进入下一张，答错原地重试 |
| **口语练习**（橙） | 看中文 → 一个词一条横杠把英文拼出来（整词对变绿、错变红）→ 参考译文 + 标准发音 |

**纯离线、零服务器、零账号**：学习记录和音频都在本机，打包成 APK 直接安装。
当前版本 **v0.30.7**（versionCode 42）。官网下载用 `dist/tinsou-v0.30.4-arm64.apk`（23 MB，64 位机型），旧机型用 `-arm32.apk`；`dist/tinsou-v0.30.4.apk` 是通用包（61 MB，留作备份）。

- 官网：<https://tinsouapp.com/>
- 下载：<https://github.com/nicktsang19/tinsou-site/releases/latest>
- 反馈：<hi@tinsouapp.com>

---

## 功能

### 听力练习
- **一张卡练到底**：整页只有一张卡（练法 + 第几张 → 播放区 → 选项 → 结果条），作答后
  原地变成「单词 / 句子 + 释义 + 再听一遍」，不再整块换页。
- **三种练法**：听音选意思（4 选 1，选项来自同材料的释义，避免句子材料混进单词选项）、听写单词、熟悉 / 不熟悉自评。
- **只听不看**：作答前不显示原文，靠耳朵判断；可 replay、可切 0.5x / 1x / 1.5x / 2x 语速。
- **答错原地重试**：错的标红、别的选项还能点，也可以「换一组选项」重洗；同一个单元错 3 次直接给答案并前进。
- **三级提示**：首字母 + 字母数 → 首尾字母 → 直接给答案。

### 口语练习
- **拼写填空**：按目标句子的单词数画出横杠，每条横杠最多填这个词的字母数；填满一个词立刻判定（整词对绿、整词错红），自动跳到下一条横杠，不用手动点。支持撇号（`don't`）、连字符（`well-known`）、数字、退格跨词回退。
- **看答案**：卡住时可以一键铺满答案，记一次错，看参考译文和标准发音。
- **自评模式**：右上角一键切换「熟悉 / 不熟悉」，适合长难句先练语感。
- **同一个卡面**：口语和听力共用 PracticeCard / 选项 / 结果条，两个模块看起来是同一个 App。

### 计划与打卡
- **每日计划**：每天练多少个自己定（滚轮选择，5–1000）；当天只推「计划 − 今天已经练过」，练满即停，不会超量。
- **错题穿插**：每天最多 30% 的额度给错题，第一张一定是新内容。
- **完成页**：练完进完成页，想多练点「再练一组」——不会偷偷继续出题。
- **打卡日历**：一天一个圆点，**完成当天计划才上色**（绿＝听力达标、橙＝口语达标、渐变＝两边都达标）；顶部「连续 N 天」用的是同一个口径。
- **回看历史**：练习页右滑回看刚才练过的单元 / 句子（含当时对错）。

### 材料
- **自建材料**：粘贴词表创建新材料，或追加到已有材料；缺释义时用内置词典自动补齐（中高考 / 四六级 / 雅思 / 托福 / 短语等 2 万+ 词条），补不上的会提示。
- **内置内容**（开箱即用，不可删除）：

| 类别 | 内容 |
| --- | --- |
| 听力词库 | **16 套 / 60 773 词**：人教版 3–9 年级、中考、高考、四级、六级、专四、专八、考研、雅思、托福、GMAT、GRE、SAT、商务英语（BEC 中级 / 高级）、常见短语 |
| 听力对话 | **3 套 / 1 013 句**：专业场景 180 + 真实生活 545 + 真实工作与学习 288 |
| 口语语料 | **12 套 / 3 048 条**：高频句式 150、逻辑连接 170、长难句 100、考试口语 100、日常基础 100、**高频词汇 500 词**、**常用短句 198 句**、**职场沟通 60（自建）**、**办事服务 40**、真实日常 552、真实生活 818、真实出行与职场 260 |

- **书形图标**：每套材料是一本「书」，封面上直接印材料名（书名上限 8 个字；新建 / 重命名时校验）。
- **两个材料库互不干扰**：口语材料不会出现在听力练习里，反之亦然。

### 收藏与错误
- **我的收藏 / 我的错误**：练过的单元自动进入，答错的单元在队列里按配额复习。
- **长按批量管理**：全选、批量移出「我的错误」、批量加入 / 取消收藏（只改列表归属，学习记录保留）。

### 外观与设置
- **右上角设置**：主题、每日计划、发音方式与诊断、统计与备份、关于 / 隐私 / 官网 / 反馈。
- **主题**：跟随系统（默认）/ 白天模式 / 夜间模式，立刻生效并持久化，全 App 适配深色。

### 数据
- **备份**：一键导出 JSON 快照（含设置）/ 导入恢复（换手机用）；导入会校验文件，选错文件不会清库。
- **恢复出厂设置**：清空进度、自建材料、计划与设置，内置内容自动恢复。
- **检查更新**：读取官网 `version.json`，有新版本时给出下载入口。
- **崩溃上报**：默认只写本机 `crash.log`（≤64 KB，不上传）；构建时给 `SENTRY_DSN` 才会走 Sentry。

## 隐私

不注册、不登录、不收集个人信息，没有广告和第三方统计 SDK。

- 学习记录、材料、设置只存在本机 SQLite / SharedPreferences；
- 联网只发生在两件事：**取发音**（系统 TTS 不可用时向有道 / 百度 / Google 的公开接口要音频，不携带任何学习数据）、**检查更新**（GET 官网 version.json）；
- 完整政策见 <https://tinsouapp.com/privacy.html>，与 App 内「关于 → 隐私政策」一致。

## 技术栈

- **Flutter 3.47 / Dart 3.13**，Material 3；`flutter_riverpod` 状态管理，`go_router` 路由
- **sqflite**（原生 SQL，离线优先）存材料 / 单元 / 进度；`shared_preferences` 存设置
- **flutter_tts** 系统语音优先，失败回退 `audioplayers` 播放网络发音（有道 → 百度 → Google，首次下载后缓存）
- `file_picker`（导入备份）、`share_plus`（导出备份）、`url_launcher`（检查更新 / 官网）、`sentry_flutter`（可选崩溃上报）
- 只发布 **Android**（minSdk 24 / Android 7.0，targetSdk 36）；包名 `com.nicktsang.listening_app`

## 安装

1. 打开 <https://tinsouapp.com/> 或 [Releases](https://github.com/nicktsang19/tinsou-site/releases/latest) 下载 `tinsou-vX.Y.Z.apk`（约 61 MB）；
2. 手机点安装包，允许「安装未知来源应用」；
3. 首次启动会把内置词库同步进本机数据库（约 3–5 秒）。

> 从旧版本升级直接覆盖安装即可，学习进度保留。
> ⚠️ **v0.28.0 换了正式签名，0.27.0 及更早不能覆盖升级**：先在旧版「设置 → 统计与备份 → 导出备份」，卸载后装 0.28.0，再导入备份。

## 本地运行 / 构建

```powershell
# 依赖（Flutter 3.47+，Android SDK 36）
cd app
flutter pub get

# 真机 / 模拟器跑
flutter run

# 出安装包（release，签名用项目里的 debug keystore）
flutter build apk --release
# 产物：app/build/app/outputs/flutter-apk/app-release.apk
```

低内存机器构建时可以限制 Gradle 内存（`app/android/gradle.properties` 已调好）：

```powershell
$env:TMP = $env:TEMP = "D:\...\listening-app\.tmp"
flutter build apk --release
```

发版流程见 [BUILD.md](./BUILD.md)：改版本号 → 出包 → `dist/tinsou-vX.Y.Z.apk` → 建 GitHub Release → 更新 `site/version.json`。

## 测试与校验

```powershell
cd app
flutter analyze          # 静态检查（0 issue）
flutter test             # 145 个用例：队列/判分/日历/连续天数/拼写横杠/主题/书名/弹窗主色/练习页截图…

cd ..
python tools/scripts/check_speaking_corpus.py   # 口语语料格式 + 全库去重 + 生成说明
python tools/scripts/verify_queue.py            # 队列规则（真实 SQLite：不超额 / 错题穿插 / 断点续练）
python tools/scripts/verify_merge.py            # 内置材料合并后不丢进度
```

## 目录结构

```
listening-app/
├── app/                        # Flutter 工程（构建用）
│   ├── lib/
│   │   ├── core/               # 纯 Dart：模型、队列、判分、拼写横杠、连续天数、内置包
│   │   ├── data/repository.dart# 数据访问（接口 + SQLite 实现）
│   │   ├── tts/                # 系统 TTS + 网络发音兜底
│   │   └── ui/                 # 页面（首页 / 练习 / 日历 / 材料 / 设置）
│   ├── assets/                 # 词库 / 对话 / 口语语料 / 品牌图 / 音效
│   └── test/                   # 单元 + Widget 测试
├── app-src/                    # 同一份源码的镜像（lib/test/assets/pubspec）
├── site/                       # 官网单页 + 隐私政策 + version.json（纯静态）
├── docs/                       # 语料说明、自查报告、上架与商业化文档
├── tools/scripts/              # 语料构建 / 校验 / 发版脚本
├── store/                      # 应用商店素材（图标等）
├── dist/                       # 安装包与官网压缩包
├── CHANGELOG.md                # 版本记录
├── BUILD.md                    # 构建 / 发版说明
└── README.md
```

## 截图

下面是练习页的三种状态（由图渲染，不是手拍，改样式后跑
`flutter test test/practice_golden_test.dart --update-goldens` 会自动更新）：

| 听力 · 作答前 | 听力 · 答对后 | 口语 · 横杠填空 |
| --- | --- | --- |
| ![](docs/screenshots/practice-listen.png) | ![](docs/screenshots/practice-listen-done.png) | ![](docs/screenshots/practice-speak.png) |

真机截图（首页 / 材料库 / 日历 / 统计）拍好后放 `docs/screenshots/`，命名 `01-home-listen.png` … 即可。

## 内容来源与许可

- **词库**：[qwerty-learner](https://github.com/RealKai42/qwerty-learner)（MIT）
- **真实语料**：[Tatoeba](https://tatoeba.org) 英汉句对（**CC BY 2.0 FR**），句子版权归各贡献者所有
- **分类语料**（高频句式 / 逻辑连接 / 长难句 / 考试口语 / 日常基础 / 常用短句）：项目自建原创示例句
- **高频词汇**：本 App 语料词频 + qwerty-learner 释义（MIT），脚本 `tools/scripts/build_spoken_vocab.py` 可复现
- 来源、许可与质量规则的完整说明见 [docs/口语语料库说明.md](./docs/口语语料库说明.md)

**代码许可**：© 2026 Tinsou 听述，保留所有权利。仓库仅用于个人构建与分发，
未授权不得商用、二次分发或以本仓库代码发布衍生应用。第三方组件遵循各自许可。

## 联系

- 邮箱：<hi@tinsouapp.com>（转发到开发者邮箱）
- 官网：<https://tinsouapp.com/>
- 问题反馈：<https://github.com/nicktsang19/tinsou-site/issues>
