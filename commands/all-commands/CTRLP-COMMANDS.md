# OpenCode TUI Ctrl+P 命令完整列表

> 基于源代码分析，用户实际看到的命令名称
> 更新日期：2026-03-07
> OpenCode TUI 版本：v1.2.20

## 📊 命令统计

- **总计**：60+ 个命令
- **来源**：OpenCode TUI 源代码
- **特点**：基于实际源代码，用户友好显示名称

---

## 一、会话路由命令 (Session Route Commands)

在查看会话详情时可用（来源：`routes/session/index.tsx`）。

### 会话操作
| 显示名称 | 描述 |
|----------|------|
| **Share session** / **Copy share link** | 分享会话/复制链接 |
| **Rename session** | 重命名会话 |
| **Jump to message** | 跳转到指定消息 |
| **Fork from message** | 从消息创建分支 |
| **Compact session** | 压缩会话 |
| **Unshare session** | 取消分享 |
| **Undo previous message** | 撤销上一条消息 |
| **Redo** | 重做 |
| **Copy last assistant message** | 复制最后助手消息 |
| **Copy session transcript** | 复制会话记录 |
| **Export session transcript** | 导出会话 |

### 显示控制
| 显示名称 | 描述 |
|----------|------|
| **Show/Hide sidebar** | 显示/隐藏侧边栏 |
| **Enable/Disable code concealment** | 启用/禁用代码隐藏 |
| **Show/Hide timestamps** | 显示/隐藏时间戳 |
| **Show/Hide thinking** | 显示/隐藏思考块 |
| **Show/Hide tool details** | 显示/隐藏工具详情 |
| **Toggle session scrollbar** | 切换滚动条 |
| **Show/Hide header** | 显示/隐藏头部 |
| **Show/Hide generic tool output** | 显示/隐藏工具输出 |

### 消息导航
| 显示名称 | 描述 |
|----------|------|
| **Page up/down** | 翻页 |
| **Line up/down** | 滚动一行 |
| **Half page up/down** | 翻半页 |
| **First message** | 第一条消息 |
| **Last message** | 最后一条消息 |
| **Jump to last user message** | 跳转最后用户消息 |
| **Next/Previous message** | 下/上一条消息 |
| **Next/Previous child session** | 下/上一个子会话 |
| **Go to parent session** | 跳转父会话 |

---

## 二、应用路由命令 (App Route Commands)

在应用级别可用（来源：`app.tsx`）。

### 会话管理
| 显示名称 | 描述 |
|----------|------|
| **New session** | 新建会话 |
| **Switch session** | 切换会话 |

### 代理和模型
| 显示名称 | 描述 |
|----------|------|
| **Switch agent** | 切换代理 |
| **Agent cycle / Agent cycle reverse** | 循环切换代理 |
| **Switch model** | 切换模型 |
| **Model cycle / Model cycle reverse** | 循环切换模型 |
| **Favorite cycle / Favorite cycle reverse** | 循环收藏模型 |
| **Variant cycle** | 切换模型变体 |
| **Connect provider** | 连接提供商 |

### 外观和主题
| 显示名称 | 描述 |
|----------|------|
| **Switch theme** | 切换主题 |
| **Toggle appearance** | 切换外观（明/暗） |

### 视图控制
| 显示名称 | 描述 |
|----------|------|
| **Toggle MCPs** | 切换 MCP 面板 |
| **Toggle debug panel** | 切换调试面板 |
| **Toggle console** | 切换控制台 |

### 应用程序
| 显示名称 | 描述 |
|----------|------|
| **Help** | 帮助 |
| **View status** | 查看状态 |
| **Open docs** | 打开文档 |
| **Exit the app** | 退出应用 |
| **Write heap snapshot** | 写入堆快照 |
| **Suspend terminal** | 挂起终端 |
| **Update Available** | 检查更新 |

### 动态切换
| 显示名称 | 描述 |
|----------|------|
| **Enable/Disable terminal title** | 启用/禁用终端标题 |
| **Enable/Disable animations** | 启用/禁用动画 |
| **Enable/Disable diff wrapping** | 启用/禁用差异换行 |

---

## 三、提示符组件命令 (Prompt Component Commands)

在输入框中可用（来源：`component/prompt/index.tsx`）。

| 显示名称 | 描述 |
|----------|------|
| **Clear prompt** | 清空输入 |
| **Submit prompt** | 提交输入 |
| **Paste** | 粘贴 |
| **Interrupt session** | 中断会话 |
| **Open editor** | 打开外部编辑器 |
| **Skills** | 选择技能 |
| **Stash prompt** | 暂存输入 |
| **Stash pop** | 弹出暂存 |
| **Stash list** | 查看暂存列表 |

---

## 四、分类速查

### 🎯 最高频使用
```
New session                    # 新建会话
Rename session                # 重命名会话
Switch session                # 切换会话
Submit prompt                  # 提交
Interrupt session              # 中断
Show/Hide timestamps           # 时间戳
Show/Hide thinking             # 思考块
Clear prompt                   # 清空输入
```

### 📝 日常使用
```
Page up/down                   # 翻页
Line up/down                   # 逐行滚动
Next/Previous message          # 消息导航
Show/Hide sidebar              # 侧边栏
Switch agent                   # 切换代理
Switch model                   # 切换模型
Paste                          # 粘贴
Open editor                    # 打开编辑器
```

### 🔧 偶尔使用
```
Compact session                # 压缩会话
Share session                  # 分享会话
Export session transcript     # 导出会话
Fork from message              # 分叉会话
Show/Hide tool details         # 工具详情
Enable/Disable code concealment # 代码折叠
Stash prompt/pop/list          # 暂存功能
Go to parent session           # 父会话
```

---

## 五、使用方法

### Ctrl+P 调用
1. 在TUI中按 `Ctrl+P` 打开命令面板
2. 输入命令名称搜索
3. 选择命令并按Enter执行

### 常用场景示例

**新建会话**
```
Ctrl+P → 输入 "new session" → Enter
```

**重命名会话**
```
Ctrl+P → 输入 "rename session" → Enter → 输入新名称 → Enter
```

**切换模型**
```
Ctrl+P → 输入 "switch model" → Enter → 选择模型
```

**显示/隐藏时间戳**
```
Ctrl+P → 输入 "show timestamps" → Enter
Ctrl+P → 输入 "hide timestamps" → Enter
```

**暂存当前输入**
```
Ctrl+P → 输入 "stash prompt" → Enter
```

---

## 六、源代码位置

| 命令来源 | 文件位置 |
|----------|----------|
| 会话路由命令 | `routes/session/index.tsx` |
| 应用路由命令 | `app.tsx` |
| 提示符组件命令 | `component/prompt/index.tsx` |

---

## 七、重要说明

### 动态命令
某些命令根据状态动态变化：
- "Show timestamps" / "Hide timestamps"
- "Enable code concealment" / "Disable code concealment"
- "Copy share link" / "Share session"

### 快捷键
- 大多数命令有默认快捷键
- 可以通过配置文件自定义
- Ctrl+P 是默认的命令面板快捷键

---

## 八、相关文档

- **完整命令参考**：`README.md`
- **斜杠命令**：`SLASH-COMMANDS.md`
- **源代码**：`/tmp/opencode-repo/packages/opencode/src/cli/cmd/tui/`

---

*文档基于 OpenCode TUI v1.2.20 源代码分析生成*
