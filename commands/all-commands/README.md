# OpenCode TUI 所有命令完整列表

> 基于源代码分析，完整参考手册
> 更新日期：2026-03-07
> OpenCode TUI 版本：v1.2.20

## 📊 命令数量统计

| 类型 | 数量 | 来源 |
|------|------|------|
| **斜杠命令 (oh-my-opencode)** | 8个 | 插件内置 |
| **斜杠命令 (TUI)** | 12个 | OpenCode 核心 |
| **Ctrl+P 命令** | 60+个 | OpenCode TUI |
| **内置工具 (Tools)** | 25+个 | SDK + oh-my-opencode |
| **代理 (Agents)** | 7个 | oh-my-opencode |
| **技能 (Skills)** | 5个 | oh-my-opencode |
| **分类 (Categories)** | 8个 | oh-my-opencode |

---

# 一、斜杠命令（Slash Commands）

## 1.1 oh-my-opencode 插件命令（8个）

这些命令由 oh-my-opencode 插件提供，用于工作流程管理。

### /init-deep
**用途：** 初始化层次化 AGENTS.md 知识库

**用法：**
```bash
/init-deep                      # 更新模式
/init-deep --create-new         # 重新生成模式
/init-deep --max-depth=N        # 限制深度（默认3）
```

**工作流程：**
1. 并行分析项目结构（explore agents + LSP codemap）
2. 评分和决定 AGENTS.md 位置
3. 生成文件（根目录优先，然后并行子目录）
4. 审查和验证

---

### /ralph-loop
**用途：** 自引用开发循环，持续工作直到任务完成

**用法：**
```bash
/ralph-loop "任务描述" [选项]

选项：
--completion-promise=TEXT    # 完成承诺文本（默认："DONE"）
--max-iterations=N           # 最大迭代次数（默认：100）
--strategy=reset|continue    # 策略
```

**使用场景：**
- 需要持续深入工作
- 复杂问题的迭代解决
- 需要不间断开发

**退出条件：**
1. 输出 `<promise>DONE</promise>` 正常完成
2. 达到最大迭代次数（100次）
3. 执行 `/cancel-ralph` 手动取消

---

### /ulw-loop
**用途：** UltraWork 循环，使用更强大的模型

**用法：**
```bash
/ulw-loop "任务描述" [选项]
```

**与 /ralph-loop 区别：**
- 使用 UltraWork 专用模型
- 适用于特别复杂的任务
- 资源消耗更高

---

### /cancel-ralph
**用途：** 取消当前活动的 Ralph Loop

**用法：**
```bash
/cancel-ralph
```

**效果：**
1. 停止 Ralph Loop 继续
2. 清除循环状态文件
3. 允许会话正常结束

---

### /refactor
**用途：** 智能代码重构（LSP + AST-grep）

**用法：**
```bash
/refactor <重构目标> [选项]

选项：
--scope=<file|module|project>  # 范围（默认：module）
--strategy=<safe|aggressive>   # 策略（默认：safe）
```

**示例：**
```bash
/refactor AuthService class
/refactor "extract validation logic" --scope=module --strategy=safe
```

**工作流程（6个阶段）：**
1. PHASE 0: 意图分析
2. PHASE 1: 代码库映射（并行 explore agents）
3. PHASE 2: 风险评估
4. PHASE 3: 详细计划
5. PHASE 4: 精确执行
6. PHASE 5: 验证完成

**重要：** 执行前必须理解用户意图，如有疑问需询问

---

### /start-work
**用途：** 从 Prometheus 计划启动 Sisyphus 工作会话

**用法：**
```bash
/start-work [计划名称] [--worktree <path>]
```

**工作流程：**
1. 检查 `.sisyphus/boulder.json` 是否有活动计划
2. 列出可用的计划文件（`.sisyphus/plans/*.md`）
3. 用户选择或自动选择计划
4. 更新 boulder.json 并开始执行

**使用场景：**
- 开始新任务（最高频使用）
- 继续之前的计划工作
- 恢复中断的会话

---

### /stop-continuation
**用途：** 停止所有自动继续机制

**用法：**
```bash
/stop-continuation
```

**效果：**
1. 停止 todo-continuation 自动继续
2. 取消 Ralph Loop（如果有）
3. 清除 boulder 状态

---

### /handoff
**用途：** 创建会话上下文摘要，用于切换新会话

**用法：**
```bash
/handoff
```

**使用场景：**
- 会话太长，质量下降
- 上下文窗口接近容量
- 需要开始新会话但保留上下文

**输出格式：**
```
HANDOFF CONTEXT
===============

USER REQUESTS (AS-IS)
---------------------
- [用户原始请求原文]

GOAL
----
[一句话描述目标]

WORK COMPLETED
--------------
- [已完成的工作]

CURRENT STATE
-------------
- [当前状态]

PENDING TASKS
-------------
- [待完成任务]

KEY FILES
---------
- [关键文件路径]
```

---

## 1.2 OpenCode TUI 核心命令（12个）

这些命令由 OpenCode TUI 核心提供。

### /share
**用途：** 分享当前会话，创建公开链接

**用法：**
```bash
/share
```

**效果：** 创建可分享的会话链接并复制到剪贴板

---

### /rename
**用途：** 重命名当前会话

**用法：**
```bash
/rename
```

---

### /timeline
**用途：** 跳转到指定消息（时间线视图）

**用法：**
```bash
/timeline
```

---

### /fork
**用途：** 从当前消息创建分支会话

**用法：**
```bash
/fork
```

**使用场景：** 想尝试不同的方法，从某个决策点重新开始

---

### /compact
**用途：** 压缩会话，移除冗余信息

**用法：**
```bash
/compact
# 别名
/summarize
```

**效果：**
- 移除冗余消息
- 优化存储格式
- 保留核心内容

---

### /unshare
**用途：** 取消分享当前会话

**用法：**
```bash
/unshare
```

---

### /undo
**用途：** 撤销上一条消息

**用法：**
```bash
/undo
```

**效果：** 恢复到上一条用户消息之前的状态

---

### /redo
**用途：** 重做撤销的操作

**用法：**
```bash
/redo
```

---

### /timestamps
**用途：** 显示/隐藏时间戳

**用法：**
```bash
/timestamps
# 别名
/toggle-timestamps
```

---

### /thinking
**用途：** 显示/隐藏思考块

**用法：**
```bash
/thinking
# 别名
/toggle-thinking
```

---

### /copy
**用途：** 复制会话记录到剪贴板

**用法：**
```bash
/copy
```

---

### /export
**用途：** 导出会话为 Markdown 文件

**用法：**
```bash
/export
```

**导出格式：** Markdown（.md），包含代码格式化和时间戳

---

# 二、Ctrl+P 命令面板

在 OpenCode TUI 中按 **Ctrl+P** 打开命令面板。

## 2.1 会话路由命令

### 会话操作

| 命令 | 用途 |
|------|------|
| Share session / Copy share link | 分享会话/复制分享链接 |
| Rename session | 重命名会话 |
| Jump to message | 跳转到指定消息 |
| Fork from message | 从消息创建分支 |
| Compact session | 压缩会话 |
| Unshare session | 取消分享 |
| Undo previous message | 撤销上条消息 |
| Redo | 重做 |
| Copy last assistant message | 复制最后助手消息 |
| Copy session transcript | 复制会话记录 |
| Export session transcript | 导出会话 |

### 显示控制

| 命令 | 用途 |
|------|------|
| Show/Hide sidebar | 显示/隐藏侧边栏 |
| Enable/Disable code concealment | 启用/禁用代码隐藏 |
| Show/Hide timestamps | 显示/隐藏时间戳 |
| Show/Hide thinking | 显示/隐藏思考块 |
| Show/Hide tool details | 显示/隐藏工具详情 |
| Toggle session scrollbar | 切换滚动条 |
| Show/Hide header | 显示/隐藏头部 |
| Show/Hide generic tool output | 显示/隐藏工具输出 |

### 消息导航

| 命令 | 用途 |
|------|------|
| Page up/down | 翻页 |
| Line up/down | 滚动一行 |
| Half page up/down | 翻半页 |
| First message | 第一条消息 |
| Last message | 最后一条消息 |
| Jump to last user message | 跳转最后用户消息 |
| Next/Previous message | 下/上一条消息 |
| Next/Previous child session | 下/上一个子会话 |
| Go to parent session | 跳转父会话 |

---

## 2.2 应用路由命令

### 会话管理

| 命令 | 用途 |
|------|------|
| New session | 新建会话 |
| Switch session | 切换会话 |

### 代理和模型

| 命令 | 用途 |
|------|------|
| Switch agent | 切换代理 |
| Agent cycle / Agent cycle reverse | 循环切换代理 |
| Switch model | 切换模型 |
| Model cycle / Model cycle reverse | 循环切换模型 |
| Favorite cycle / Favorite cycle reverse | 循环收藏模型 |
| Variant cycle | 切换模型变体 |
| Connect provider | 连接提供商 |

### 外观和主题

| 命令 | 用途 |
|------|------|
| Switch theme | 切换主题 |
| Toggle appearance | 切换外观（明/暗） |

### 视图控制

| 命令 | 用途 |
|------|------|
| Toggle MCPs | 切换 MCP 面板 |
| Toggle debug panel | 切换调试面板 |
| Toggle console | 切换控制台 |

### 应用程序

| 命令 | 用途 |
|------|------|
| Help | 帮助 |
| View status | 查看状态 |
| Open docs | 打开文档 |
| Exit the app | 退出应用 |
| Write heap snapshot | 写入堆快照 |
| Suspend terminal | 挂起终端 |
| Update Available | 检查更新 |

### 动态切换

| 命令 | 用途 |
|------|------|
| Enable/Disable terminal title | 启用/禁用终端标题 |
| Enable/Disable animations | 启用/禁用动画 |
| Enable/Disable diff wrapping | 启用/禁用差异换行 |

---

## 2.3 提示符组件命令

| 命令 | 用途 |
|------|------|
| Clear prompt | 清空输入 |
| Submit prompt | 提交输入 |
| Paste | 粘贴 |
| Interrupt session | 中断会话 |
| Open editor | 打开外部编辑器 |
| Skills | 选择技能 |
| Stash prompt | 暂存输入 |
| Stash pop | 弹出暂存 |
| Stash list | 查看暂存列表 |

---

# 三、内置工具（Tools）

## 3.1 文件操作工具

### Bash
**描述：** 执行 shell 命令

**用法示例：**
```typescript
Bash({ command: "ls -la", description: "List files" })
```

**参数：**
- `command`（必需）：要执行的命令
- `description`（必需）：命令描述
- `timeout`：超时时间（毫秒）
- `workdir`：工作目录

---

### read
**描述：** 读取文件内容

**用法示例：**
```typescript
read({ filePath: "/path/to/file" })
read({ filePath: "/path/to/file", limit: 100, offset: 1 })
```

**参数：**
- `filePath`（必需）：文件绝对路径
- `limit`：最大行数（默认 2000）
- `offset`：起始行号（从 1 开始）

---

### write
**描述：** 写入文件（覆盖现有文件）

**用法示例：**
```typescript
write({ filePath: "/path/to/file", content: "文件内容" })
```

**重要：**
- 会覆盖现有文件
- 必须先读取现有文件（如果存在）

---

### edit
**描述：** 编辑文件（精确的字符串替换）

**用法示例：**
```typescript
edit({
  filePath: "/path/to/file",
  oldString: "要替换的文本",
  newString: "新文本"
})
```

---

### glob
**描述：** 快速文件模式匹配

**用法示例：**
```typescript
glob({ pattern: "**/*.ts" })
glob({ pattern: "src/**/*.js", path: "/project" })
```

---

### grep
**描述：** 快速内容搜索

**用法示例：**
```typescript
grep({ pattern: "function.*test", output_mode: "files_with_matches" })
```

**参数：**
- `pattern`（必需）：正则表达式
- `output_mode`：`content`、`files_with_matches`、`count`
- `include`：文件模式过滤
- `head_limit`：结果数量限制

---

### ast_grep_search
**描述：** AST 感知的代码模式搜索（支持 25 种语言）

**用法示例：**
```typescript
ast_grep_search({
  pattern: "console.log($MSG)",
  lang: "typescript",
  paths: ["/project/src"]
})
```

---

### ast_grep_replace
**描述：** AST 感知的代码模式替换

**用法示例：**
```typescript
ast_grep_replace({
  pattern: "console.log($MSG)",
  rewrite: "logger.info($MSG)",
  lang: "typescript",
  dryRun: true  // 预览模式
})
```

---

## 3.2 LSP 工具

| 工具 | 用途 |
|------|------|
| `lsp_diagnostics` | 获取诊断信息（错误、警告） |
| `lsp_goto_definition` | 跳转到符号定义 |
| `lsp_find_references` | 查找符号所有引用 |
| `lsp_symbols` | 获取文件/工作区符号列表 |
| `lsp_prepare_rename` | 检查重命名是否有效 |
| `lsp_rename` | 重命名符号（整个工作区） |

---

## 3.3 会话管理工具

| 工具 | 用途 |
|------|------|
| `session_list` | 列出所有会话 |
| `session_read` | 读取会话消息历史 |
| `session_info` | 获取会话元数据 |
| `session_search` | 搜索会话内容 |

---

## 3.4 后台任务工具

### task
**描述：** 创建后台任务

**用法示例：**
```typescript
task({
  category: "quick",
  load_skills: ["git-master"],
  description: "Find patterns",
  prompt: "Search for...",
  run_in_background: true
})
```

**参数：**
- `category` 或 `subagent_type`（必需）：任务类型
- `load_skills`（必需）：加载的技能列表
- `description`（必需）：任务描述
- `prompt`（必需）：任务提示（必须英文）
- `run_in_background`（必需）：true=异步
- `session_id`：继续之前的会话

---

### background_output
**描述：** 获取后台任务输出

**用法示例：**
```typescript
background_output({ task_id: "bg_abc123" })
```

---

### background_cancel
**描述：** 取消后台任务

**用法示例：**
```typescript
background_cancel({ taskId: "bg_abc123" })
```

**重要：** 不要使用 `all=true`，要逐个取消

---

## 3.5 任务管理工具

### todowrite
**描述：** 创建和管理任务列表

**用法示例：**
```typescript
todowrite({
  todos: [
    { content: "分析代码", status: "in_progress", priority: "high" },
    { content: "实现功能", status: "pending", priority: "medium" }
  ]
})
```

**状态值：** `pending`、`in_progress`、`completed`、`cancelled`
**优先级：** `high`、`medium`、`low`

---

## 3.6 Web 工具

### websearch_web_search_exa
**描述：** 网络搜索

**用法示例：**
```typescript
websearch_web_search_exa({
  query: "TypeScript best practices 2025",
  numResults: 10
})
```

---

### webfetch
**描述：** 获取 URL 内容

**用法示例：**
```typescript
webfetch({
  url: "https://docs.example.com",
  format: "markdown"
})
```

---

## 3.7 Context7 工具

| 工具 | 用途 |
|------|------|
| `context7_resolve-library-id` | 解析库名称为 Context7 ID |
| `context7_query-docs` | 查询 Context7 文档 |

---

## 3.8 其他工具

| 工具 | 用途 |
|------|------|
| `look_at` | 分析媒体文件（PDF、图片） |
| `interactive_bash` | TMUX 交互式会话 |
| `skill` | 加载技能 |
| `skill_mcp` | 调用 MCP 服务器操作 |

---

# 四、代理（Agents）

## 4.1 可用代理（7个）

| 代理 | 用途 | 消费 |
|------|------|------|
| `explore` | 代码库搜索和模式发现 | FREE |
| `librarian` | 外部文档研究和资料收集 | CHEAP |
| `oracle` | 架构分析和复杂问题诊断 | EXPENSIVE |
| `hephaestus` | 构建和测试 | 中等 |
| `metis` | 需求澄清和计划分析 | EXPENSIVE |
| `momus` | 质量保证和计划评审 | EXPENSIVE |
| `multimodal-looker` | 多模态分析 | 中等 |

## 4.2 使用方式

```typescript
// 使用 subagent_type
task({
  subagent_type: "explore",
  load_skills: [],
  description: "Find patterns",
  prompt: "Search for...",
  run_in_background: true
})

// 使用 session_id 继续
task({
  session_id: "ses_abc123",
  prompt: "Continue: fix the error"
})
```

---

# 五、技能（Skills）

## 5.1 内置技能（5个）

| 技能 | 用途 |
|------|------|
| `playwright` | 浏览器自动化（MCP） |
| `dev-browser` | 浏览器自动化（持久页面状态） |
| `frontend-ui-ux` | UI/UX 设计和开发 |
| `git-master` | Git 操作专家 |
| `agent-browser` | 代理浏览器 |

## 5.2 使用方式

```typescript
skill({ name: "playwright" })
skill({ name: "git-master", user_message: "创建有意义的提交" })
```

## 5.3 加载技能到任务

```typescript
task({
  category: "quick",
  load_skills: ["git-master", "playwright"],
  prompt: "..."
})
```

---

# 六、分类（Categories）

## 6.1 内置分类（8个）

| 分类 | 用途 | 模型特点 |
|------|------|----------|
| `visual-engineering` | UI/UX 任务 | 原生多模态模型 |
| `ultrabrain` | 复杂逻辑任务 | 最强编码模型（GLM-5.0） |
| `deep` | 深度问题 | 深度思考模型（thinking mode, 32k budget） |
| `artistry` | 创意任务 | Kimi |
| `quick` | 快速任务 | 最快模型（1.71s） |
| `unspecified-low` | 低强度任务 | 质量平衡模型 |
| `unspecified-high` | 高强度任务 | 最强编码模型（GLM-5.0） |
| `writing` | 写作任务 | Kimi |

## 6.2 使用方式

```typescript
task({
  category: "visual-engineering",
  load_skills: ["playwright"],
  prompt: "Create a modern button component..."
})
```

---

# 七、命令选择决策树

```
我有一个任务要完成
  ↓
是简单任务吗？
  ├── 是 → 直接工作，或用 /start-work 组织
  └── 否，需要重构？
        ├── 是 → /refactor [重构目标]
        └── 否，需要持续迭代？
              ├── 是 → /ralph-loop [任务]
              └── 否，需要强大模型？
                    ├── 是 → /ulw-loop [任务]
                    └── 否 → /start-work 开始工作
```

---

# 八、重要规则

## 工具调用规则
- **必须**使用工具执行操作
- `Bash` 工具用于执行 shell 命令
- `read` 工具用于读取文件
- `edit` 工具用于修改文件

## 后台任务
- 使用 `run_in_background: true` 启动后台任务
- 使用 `background_output` 获取结果
- 使用 `background_cancel` 逐个取消（不要 `all=true`）

## 会话管理
- 使用 `session_id` 继续之前的对话
- Prompts 必须使用英文

## 代码质量
- 不要使用 `as any`、`@ts-ignore` 等类型抑制
- 遵循项目现有的代码风格
- 修复时最小化改动

---

# 九、源代码位置

| 内容 | 位置 |
|------|------|
| oh-my-opencode 命令模板 | `~/.cache/opencode/node_modules/oh-my-opencode/dist/features/builtin-commands/templates/` |
| oh-my-opencode 工具 | `~/.cache/opencode/node_modules/oh-my-opencode/dist/tools/` |
| oh-my-opencode 代理 | `~/.cache/opencode/node_modules/oh-my-opencode/dist/agents/` |
| oh-my-opencode 配置 Schema | `~/.cache/opencode/node_modules/oh-my-opencode/dist/oh-my-opencode.schema.json` |
| OpenCode TUI 斜杠命令 | `/tmp/opencode-repo/packages/opencode/src/cli/cmd/tui/routes/session/index.tsx` |
| OpenCode TUI Ctrl+P 命令 | `/tmp/opencode-repo/packages/opencode/src/cli/cmd/tui/app.tsx` |

---

*文档基于 OpenCode TUI v1.2.20 + oh-my-opencode 源代码分析生成*
