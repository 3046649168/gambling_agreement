# 与己赌约

> 一个帮助你与自己做约定的追踪应用 — 设定目标，记录进度，兑现奖惩。

---

## 项目简介

**与己赌约** 是一款帮助用户与自己「打赌」的 Flutter 应用。你可以为自己设定一个有约束力的约定（赌约），定义成功后获得的奖励和失败后的惩罚，并通过记录、拍照、录音等方式留存过程证据。应用完全离线运行，所有数据仅存储在本地设备上。

---

## 功能特性

### 赌约管理
- **创建赌约** — 填写约定内容、奖励描述、惩罚描述
- **状态追踪** — 进行中 / 赢了 / 输了 三种状态
- **结算赌约** — 标记输赢，填写结果备注
- **删除赌约** — 左滑快速删除

### 结果记录
- **拍照留证** — 从相册选择图片作为结果凭证
- **语音备忘录** — 录制最长 60 秒的 AAC 音频作为结果记录
- **结果备注** — 文字描述赌约结果

### 个人主页
- **头像与背景** — 自定义个人主页图片
- **昵称与简介** — 编辑个人资料
- **数据统计** — 总赌约数、赢次数、输次数、进行中数量

### 数据管理
- **数据导出** — 将所有赌约导出为 JSON 文件
- **数据导入** — 从 JSON 文件恢复赌约数据
- **清空数据** — 一键删除所有赌约记录

### 过滤与搜索
- **全文搜索** — 按标题搜索赌约
- **日期筛选** — 按创建时间范围筛选
- **状态筛选** — 按进行中 / 赢了 / 输了筛选

---

## 技术架构

### 技术栈

| 类别 | 技术 | 说明 |
|------|------|------|
| 框架 | Flutter | 跨平台移动应用框架 |
| 状态管理 | GetX | 响应式状态管理与路由 |
| 数据库 | Drift (SQLite) | 本地关系型数据库 |
| 音频 | flutter_sound | 录音与播放 |
| 图片 | image_picker | 相册选择 |
| 动画 | flutter_animate | UI 动画效果 |
| 权限 | permission_handler | 运行时权限管理 |
| 文件 | share_plus / file_picker | 分享与文件导入 |
| 存储 | shared_preferences / path_provider | 本地文件存储 |

### 项目结构

```
lib/
├── main.dart              # 应用入口、主页 UI
├── database.dart          # Drift 数据库定义与迁移
├── database.g.dart       # Drift 自动生成代码
├── bet_controller.dart    # 赌约业务逻辑控制器 (GetX)
├── profile_controller.dart # 用户资料控制器 (GetX)
├── theme.dart             # 主题颜色与样式
├── profile_page.dart      # 个人主页界面
└── miao_dialog.dart       # 自定义对话框组件
```

### 数据库 schema

```sql
CREATE TABLE bets (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,            -- 赌约标题
  reward_text TEXT NOT NULL,      -- 奖励描述
  punishment_text TEXT NOT NULL,  -- 惩罚描述
  status INTEGER DEFAULT 0,        -- 0=进行中, 1=赢了, 2=输了
  result_note TEXT,               -- 结果备注
  result_image_path TEXT,         -- 结果图片路径
  result_audio_path TEXT,         -- 结果音频路径
  created_at DATETIME             -- 创建时间
);
```

---

## 构建与运行

### 环境要求

- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0
- Android SDK（Android 构建）
- iOS 模拟器或真机（iOS 构建）

### 安装依赖

```bash
flutter pub get
```

### 运行应用

```bash
# debug 构建并运行
flutter run

# release 构建 (Android)
flutter build apk --release
```

### 生成 Drift 代码

数据库代码使用 Drift ORM，修改 `database.dart` 后需要重新生成：

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## 应用截图

> _(待添加截图)_

---

## 隐私说明

- 本应用**不需要任何网络权限**，完全离线运行
- 所有数据（赌约记录、照片、录音、个人资料）均存储在设备本地
- 应用不收集、传输或上传任何用户数据

---

## 开发者信息

- **作者**: 小呆
- **抖音 ID**: mmtx01

---

## 许可证

本项目仅供个人学习与使用。
