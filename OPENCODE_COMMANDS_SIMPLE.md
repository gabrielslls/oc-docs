# OpenCode TUI 命令参考

> 基于 OpenCode TUI v1.2.20 源代码分析
> 更新日期：2026-03-07

## 快速使用

```bash
# Ctrl+P 查看所有命令
Ctrl+P

# 斜杠命令（在输入框输入 /）
/start-work     # 启动工作会话
```

---

## 一、Ctrl+P 命令面板（60+个）

### 会话管理
| 显示名称 | 用途 |
|----------|------|
| New session | 新建会话 |
| Rename session | 重命名会话 |
| Share session | 分享会话 |
| Unshare session | 取消分享 |
| Compact session | 压缩会话 |
| Switch session | 切换会话 |
| Export session transcript | 导出会话 |

### 消息导航
| 显示名称 | 用途 |
|----------|------|
| First/Last message | 跳转到第一/最后消息 |
| Next/Previous message | 下一条/上一条消息 |
| Page up/down | 翻页 |
| Line up/down | 逐行滚动 |
| Undo/Redo | 撤销/重做 |

### 显示控制
| 显示名称 | 用途 |
|----------|------|
| Show/Hide timestamps | 时间戳 |
| Show/Hide thinking | 思考块 |
| Show/Hide sidebar | 侧边栏 |
| Show/Hide tool details | 工具详情 |
| Enable/Disable code concealment | 代码折叠 |

### 代理和模型
| 显示名称 | 用途 |
|----------|------|
| Switch agent | 切换代理 |
| Switch model | 切换模型 |
| Switch theme | 切换主题 |
| Agent cycle | 循环切换代理 |
| Model cycle | 循环切换模型 |
| Connect provider | 连接模型提供商 |

### 应用程序
| 显示名称 | 用途 |
|----------|------|
| Exit the app | 退出应用 |
| Help | 帮助 |
| View status | 查看状态 |
| Toggle console | 控制台 |
| Toggle debug panel | 调试面板 |
| Toggle MCPs | MCP 管理 |

---

## 二、斜杠命令（20个）

### 🎯 最高频（日常使用）
```
/start-work   # 启动工作会话 ⭐⭐⭐
/compact      # 压缩会话
/undo         # 撤销上一条消息
```

### 📝 经常使用
```
/refactor     # 智能重构
/ralph-loop   # 持续开发循环
/timestamps   # 显示/隐藏时间戳
/thinking     # 显示/隐藏思考块
```

### 🔧 偶尔使用
```
/fork         # 分叉会话
/share        # 分享会话
/export       # 导出会话
/timeline     # 跳转消息
/redo         # 重做
/copy         # 复制会话
/rename       # 重命名会话
```

### 💻 工作流程命令（oh-my-opencode）
```
/init-deep    # 初始化知识库
/handoff      # 会话交接
/ulw-loop     # UltraWork 模式
/cancel-ralph # 取消循环
/stop-continuation # 停止继续
```

---

## 三、工具命令（25+个）

### 文件操作
| 工具 | 用途 |
|------|------|
| `read` | 读取文件 |
| `write` | 写入文件 |
| `edit` | 编辑文件 |
| `glob` | 文件模式匹配 |
| `grep` | 内容搜索 |
| `ast_grep_search` | AST 搜索 |
| `ast_grep_replace` | AST 替换 |

### LSP 工具
| 工具 | 用途 |
|------|------|
| `lsp_diagnostics` | 诊断信息 |
| `lsp_goto_definition` | 跳转定义 |
| `lsp_find_references` | 查找引用 |
| `lsp_symbols` | 符号列表 |
| `lsp_rename` | 重命名符号 |

### 会话管理
| 工具 | 用途 |
|------|------|
| `session_list` | 列出会话 |
| `session_read` | 读取会话 |
| `session_search` | 搜索会话 |

### 后台任务
| 工具 | 用途 |
|------|------|
| `task` | 创建后台任务 |
| `background_output` | 获取任务输出 |
| `background_cancel` | 取消任务 |

---

## 四、代理（7个）

| 代理 | 用途 |
|------|------|
| `explore` | 代码库搜索（FREE） |
| `librarian` | 文档研究（CHEAP） |
| `oracle` | 架构分析（EXPENSIVE） |
| `hephaestus` | 构建测试 |
| `metis` | 计划分析 |
| `momus` | 质量保证 |
| `multimodal-looker` | 多模态分析 |

---

## 五、技能（5个）

| 技能 | 用途 |
|------|------|
| `playwright` | 浏览器自动化 |
| `dev-browser` | 浏览器自动化（持久状态） |
| `frontend-ui-ux` | UI/UX 设计 |
| `git-master` | Git 操作 |
| `agent-browser` | 代理浏览器 |

---

## 六、分类（8个）

| 分类 | 用途 |
|------|------|
| `visual-engineering` | UI/UX 任务 |
| `ultrabrain` | 复杂逻辑任务 |
| `deep` | 深度问题 |
| `artistry` | 创意任务 |
| `quick` | 快速任务 |
| `unspecified-low` | 低强度任务 |
| `unspecified-high` | 高强度任务 |
| `writing` | 写作任务 |

---

## 七、决策树

```
我有一个任务要完成
  ↓
是简单任务吗？
  ├── 是 → 直接工作，或用 /start-work 组织
  └── 否，需要重构？
        ├── 是 → /refactor [目标]
        └── 否，需要持续迭代？
              ├── 是 → /ralph-loop [任务]
              └── 否 → /start-work 开始工作
```

---

## 八、常用快捷键

| 快捷键 | 用途 |
|--------|------|
| `Ctrl+P` | 命令面板 |
| `Ctrl+C` | 中断 |
| `Ctrl+Z` | 挂起终端 |
| `Escape` | 停止响应 |
| `Tab` | 切换代理 |

---

## 九、相关文档

- **详细版**：`commands/all-commands/README.md`
- **斜杠命令**：`commands/all-commands/SLASH-COMMANDS.md`
- **Ctrl+P 命令**：`commands/all-commands/CTRLP-COMMANDS.md`

---

*基于 OpenCode TUI v1.2.20 + oh-my-opencode 源代码分析*
