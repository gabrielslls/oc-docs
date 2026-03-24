# OpenCode TUI 斜杠命令完整列表

> 基于源代码分析，所有以 "/" 开头的命令
> 更新日期：2026-03-07
> OpenCode TUI 版本：v1.2.20

## 📊 命令统计

- **总计**：20个斜杠命令
- **TUI组件命令**：12个
- **oh-my-opencode内置命令**：8个
- **特点**：在输入框中输入 "/" 触发

---

## 一、TUI组件斜杠命令（12个）

### 会话管理命令
| 斜杠命令 | 显示名称 | 描述 |
|----------|----------|------|
| `/share` | Share session | 分享会话 |
| `/rename` | Rename session | 重命名当前会话 |
| `/timeline` | Jump to message | 跳转到消息 |
| `/fork` | Fork from message | 从消息分叉会话 |
| `/compact` | Compact session | 压缩会话（别名：`/summarize`） |
| `/unshare` | Unshare session | 取消分享 |
| `/undo` | Undo previous message | 撤销上一条消息 |
| `/redo` | Redo | 重做 |
| `/copy` | Copy session transcript | 复制会话记录 |
| `/export` | Export session transcript | 导出会话记录 |

### 显示控制命令
| 斜杠命令 | 显示名称 | 描述 |
|----------|----------|------|
| `/timestamps` | Show/Hide timestamps | 显示/隐藏时间戳（别名：`/toggle-timestamps`） |
| `/thinking` | Show/Hide thinking | 显示/隐藏思考块（别名：`/toggle-thinking`） |

---

## 二、oh-my-opencode内置命令（8个）

### 工作流程命令（8个）
| 斜杠命令 | 描述 | 使用频率 |
|----------|------|----------|
| `/start-work` | 启动Sisyphus工作会话 | ⭐⭐⭐ 最高 |
| `/refactor` | 智能代码重构 | ⭐⭐ 中 |
| `/ralph-loop` | 自引用开发循环 | ⭐⭐ 中 |
| `/init-deep` | 初始化知识库 | ⭐ 低 |
| `/handoff` | 会话交接 | ⭐ 低 |
| `/cancel-ralph` | 取消Ralph循环 | ⭐ 低 |
| `/stop-continuation` | 停止继续机制 | ⭐ 低 |
| `/ulw-loop` | UltraWork循环 | ⭐ 低 |

---

## 三、完整命令列表（按类别）

### 🎯 最高频使用
```
/start-work     # 启动工作会话（oh-my-opencode）
/compact        # 压缩会话
/undo           # 撤销上一条消息
```

### 📝 日常使用
```
/timestamps    # 时间戳
/thinking       # 思考块
/rename         # 重命名会话
```

### 🔧 偶尔使用
```
/share          # 分享会话
/export         # 导出会话
/fork           # 分叉会话
/timeline       # 消息跳转
/redo           # 重做
/copy           # 复制会话
```

### 💻 开发相关
```
/refactor       # 智能重构
/ralph-loop    # 开发循环
/init-deep     # 初始化知识库
```

### 🌐 辅助命令
```
/handoff       # 会话交接
/cancel-ralph  # 取消循环
/stop-continuation # 停止继续
/ulw-loop      # UltraWork模式
```

---

## 四、使用场景示例

### 基本操作
```bash
/new              # 新建会话
/sessions         # 切换会话
/rename           # 重命名当前会话
/delete           # 删除会话（如果存在）
```

### 显示控制
```bash
/timestamps       # 显示/隐藏时间戳
/thinking         # 显示/隐藏思考块
/code             # 代码折叠（如果存在）
```

### 代理和模型
```bash
/agents           # 选择代理
/models           # 选择模型
/themes           # 选择主题
```

### 提示符工具
```bash
/editor           # 打开外部编辑器编写
/skills           # 选择技能
```

### 会话操作
```bash
/fork             # 从消息分叉
/timeline         # 跳转到指定消息
/compact          # 压缩会话
/share            # 分享会话
/export           # 导出会话记录
```

### 撤销和重做
```bash
/undo             # 撤销上一步操作
/redo             # 重做
```

### 连接管理
```bash
/connect          # 连接模型提供商
/mcps            # 管理MCP
```

### 帮助和状态
```bash
/help             # 查看帮助
/status          # 查看状态
```

### 工作流程
```bash
/start-work       # 开始工作（最高频！）
/refactor        # 重构代码
/ralph-loop      # 持续开发循环
/init-deep       # 初始化知识库
/handoff         # 交接会话
/cancel-ralph    # 取消循环
/stop-continuation # 停止继续
/ulw-loop        # UltraWork模式
```

---

## 五、命令来源详解

### 1. TUI组件命令（12个）

**来源**：`/tmp/opencode-repo/packages/opencode/src/cli/cmd/tui/routes/session/index.tsx`

```
/compact       # 压缩会话
/copy          # 复制会话
/export        # 导出会话
/fork          # 分叉会话
/redo          # 重做
/rename        # 重命名
/share         # 分享
/thinking      # 思考块
/timeline      # 时间线
/timestamps    # 时间戳
/undo          # 撤销
/unshare       # 取消分享
```

### 2. oh-my-opencode内置命令（8个）

**来源**：`~/.cache/opencode/node_modules/oh-my-opencode/dist/features/builtin-commands/templates/`

```
/cancel-ralph    # 取消Ralph循环
/handoff         # 会话交接
/init-deep       # 初始化知识库
/refactor        # 智能重构
/ralph-loop     # Ralph开发循环
/start-work      # 启动工作会话
/stop-continuation # 停止继续
/ulw-loop       # UltraWork循环
```

---

## 六、使用方法

### 1. 在输入框中触发
在TUI底部的输入框中：
1. 输入 `/`
2. 等待命令列表出现
3. 输入命令名称过滤
4. 选择命令或继续输入完整命令

### 2. Ctrl+P 调用
1. 按 `Ctrl+P` 打开命令面板
2. 输入命令名称（如 "start-work"）
3. 选择命令执行

---

## 七、命令加载顺序

斜杠命令按以下优先级加载（后者覆盖前者）：

1. **Builtin commands** - TUI内置命令（12个）
2. **User commands** - 用户命令
3. **User skills** - 用户技能
4. **OpenCode global commands** - OpenCode全局命令
5. **OpenCode project commands** - OpenCode项目命令
6. **Plugin commands** - 插件命令
7. **oh-my-opencode内置命令** - 最后加载，优先级最高（8个）

**注意**：如果存在同名命令，后续加载的命令会覆盖前面的。

---

## 八、常见问题

### Q1: 斜杠命令和Ctrl+P命令有什么区别？
- **斜杠命令**：在输入框中输入 `/` 触发，适合快速调用
- **Ctrl+P命令**：按 `Ctrl+P` 触发命令面板，包含更多命令

### Q2: 为什么有些命令在斜杠命令列表中找不到？
- 有些命令只通过Ctrl+P可用，不支持斜杠触发
- 检查命令是否注册了 `slash` 属性

### Q3: 忘记命令名称怎么办？
- 在输入框中输入 `/` 查看所有斜杠命令
- 按 `Ctrl+P` 浏览所有命令
- 查看本文档

---

## 九、相关文档

- **Ctrl+P命令完整列表**：`CTRLP-COMMANDS.md`
- **完整命令参考**：`README.md`
- **斜杠命令模板**：`~/.cache/opencode/node_modules/oh-my-opencode/dist/features/builtin-commands/templates/`
- **TUI源代码**：`/tmp/opencode-repo/packages/opencode/src/cli/cmd/tui/`

---

*文档基于 OpenCode TUI v1.2.20 + oh-my-opencode 源代码分析生成*
