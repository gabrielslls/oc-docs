# OpenCode TUI 命令详解

> 基于源代码详细分析
> 更新日期：2026-03-07
> OpenCode TUI 版本：v1.2.20

---

## 目录

1. [工作流程命令](#工作流程命令)
   - [/start-work](#start-work)
   - [/refactor](#refactor)
   - [/ralph-loop](#ralph-loop)
   - [/ulw-loop](#ulw-loop)
   - [/init-deep](#init-deep)
   - [/handoff](#handoff)
2. [辅助命令](#辅助命令)
   - [/cancel-ralph](#cancel-ralph)
   - [/stop-continuation](#stop-continuation)

---

# 工作流程命令

## /start-work

### 这是什么？

`/start-work` 是OpenCode TUI中最常用的命令之一，用于**启动一个结构化的工作会话**。它会查找由Prometheus生成的工作计划，并按照计划逐步执行任务。

### 使用场景

- 你有一个复杂任务需要分解执行
- 你想要系统地完成多个步骤的任务
- 你想记录进度，随时可以暂停和恢复

### 命令格式

```
/start-work [计划名称]
```

如果不指定计划名称：
- 如果有未完成的工作，会自动继续
- 如果有多个计划，会让你选择
- 如果只有一个计划，会自动选择

### 工作流程

```
1. 查找计划文件
   ↓
   位置：.sisyphus/plans/*.md

2. 检查工作状态
   ↓
   位置：.sisyphus/boulder.json

3. 决策
   ├── 有未完成的计划 → 继续执行
   └── 没有/已完成 → 选择/创建新计划

4. 更新工作状态
   ↓
   更新boulder.json：
   {
     "active_plan": "/path/to/plan.md",
     "started_at": "2026-02-23T00:00:00Z",
     "session_ids": ["session_1", "session_2"],
     "plan_name": "my-plan"
   }

5. 开始执行任务
```

### 实际示例

```bash
# 场景1：继续之前的工作
/opencode
/opencode /start-work
# 系统检测到有未完成的工作，自动继续

# 场景2：选择特定计划
/opencode
/opencode /start-work
# 系统显示：
# 1. feature-auth.md - 修改时间: 2026-02-22 - 进度: 3/10
# 2. bug-fix-login.md - 修改时间: 2026-02-21 - 进度: 0/5
# 请选择：(输入数字或名称)

# 场景3：指定计划
/opencode /start-work feature-auth
# 直接开始执行 feature-auth.md 计划
```

### 与Prometheus的关系

```
用户 → /plan "复杂任务" → Prometheus分析 → 生成计划 → /start-work执行
```

**Prometheus** 负责分析和规划，**Sisyphus** 负责执行。

---

## /refactor

### 这是什么？

`/refactor` 是一个**智能代码重构工具**，具有完整的代码库感知能力。它不是简单的查找替换，而是：

1. 理解你的意图
2. 分析代码结构
3. 评估风险
4. 制定详细计划
5. 精确执行
6. 持续验证

### 使用场景

- 重命名类、函数、变量
- 提取重复代码到单独模块
- 迁移到新的API或设计模式
- 改善代码结构和可读性
- 重构整个模块或目录

### 命令格式

```
/refactor <重构目标> [选项]

选项：
--scope=<file|module|project>   # 范围（默认：module）
--strategy=<safe|aggressive>    # 策略（默认：safe）
```

### 参数说明

**重构目标**（必填）可以是：
- 文件路径：`src/auth/handler.ts`
- 符号名称：`"AuthService class"`
- 模式描述：`"all functions using deprecated API"`
- 功能描述：`"extract validation logic into separate module"`

**范围选项**：
- `file` - 仅限单个文件
- `module` - 模块/目录范围（默认）
- `project` - 整个项目

**策略选项**：
- `safe` - 保守策略，需要完整的测试覆盖
- `aggressive` - 激进策略，允许更大范围的变化

### 工作流程（6个阶段）

```
PHASE 0: 意图分析（必做）
├── 解析请求类型
├── 分类：明确 vs 模糊 vs 不完整
└── 如果模糊，必须先询问用户

PHASE 1: 代码库映射
├── 构建完整的代码图
├── 找到所有相关文件和符号
└── 识别依赖关系

PHASE 2: 风险评估
├── 检查测试覆盖
├── 评估变更范围
└── 确定验证策略

PHASE 3: 详细计划
├── 使用Plan代理创建步骤
├── 标记风险点
└── 确定验证方法

PHASE 4: 精确执行
├── 使用LSP和AST-grep进行修改
├── 每次变更后运行测试
└── 确保零回归

PHASE 5: 验证完成
├── 运行所有测试
├── 检查代码质量
└── 报告变更摘要
```

### 实际示例

```bash
# 示例1：安全的重构
/refactor "extract validation logic into separate module" --scope=module --strategy=safe
# 结果：
# Phase 1: 找到所有验证相关的代码
# Phase 2: 发现有80%的测试覆盖，风险低
# Phase 3: 计划创建新的validation/目录
# Phase 4: 执行并测试
# Phase 5: 验证通过

# 示例2：激进的重构
/refactor "migrate from Express to Fastify" --scope=project --strategy=aggressive
# 结果：
# Phase 1: 映射整个项目
# Phase 2: 发现只有30%测试覆盖
# Phase 3: 提示风险，建议先补充测试
# ...

# 示例3：简单的重命名
/refactor "Rename UserService to AccountService" --scope=file
```

### 重要注意事项

⚠️ **在执行前，必须：**
- 理解用户的具体意图
- 如果意图不明确，必须先询问
- 评估测试覆盖是否足够

⚠️ **执行时，必须：**
- 使用LSP和AST-grep，不是简单的字符串替换
- 每次变更后运行测试
- 确保零回归

---

## /ralph-loop

### 这是什么？

`/ralph-loop` 是一个**自引用开发循环**，类似于"滚雪球"式开发。它会持续工作直到任务完成。

### 使用场景

- 复杂的多步骤任务
- 需要深入思考的问题
- 需要持续迭代的开发工作
- 当你相信任务可以在一系列迭代中完成时

### 命令格式

```
/ralph-loop "任务描述" [选项]

选项：
--completion-promise=TEXT     # 完成的承诺文本（默认："DONE"）
--max-iterations=N            # 最大迭代次数（默认：100）
--strategy=reset|continue     # 策略
```

### 工作原理

```
开始 /ralph-loop "任务描述"
  ↓
循环开始
  ↓
工作一：执行任务的一部分
  ↓
判断：任务是否完成？
  ├── 是 → 输出 <promise>DONE</promise>
  └── 否 → 自动继续下一轮
    ↓
循环继续...
  ↓
结束条件：
1. 完成任务并输出完成承诺
2. 达到最大迭代次数（100次）
3. 用户执行 /cancel-ralph
```

### 规则

1. **每次迭代必须有实质性进展**
2. **不要部分完成就输出完成承诺**
3. **如果卡住了，尝试不同的方法**
4. **使用TodoWrite跟踪进度**

### 实际示例

```bash
# 基本用法
/ralph-loop "实现用户认证系统"
# 系统开始循环工作：
# Iteration 1: 设计认证流程...
# Iteration 2: 实现JWT token生成...
# Iteration 3: 实现登录接口...
# ...
# 当认为完成时：<promise>DONE</promise>

# 指定完成承诺
/ralph-loop "完成所有测试" --completion-promise="TESTS_PASSED"
# 输出：<promise>TESTS_PASSED</promise>

# 限制迭代次数
/ralph-loop "重构核心模块" --max-iterations=50

# 策略
/ralph-loop "修复所有bug" --strategy=reset  # 每次从初始状态开始
/ralph-loop "继续开发" --strategy=continue  # 继续上次状态
```

### 退出条件

1. **正常完成**：输出 `<promise>DONE</promise>`
2. **达到限制**：最多100次迭代
3. **手动取消**：执行 `/cancel-ralph`

---

## /ulw-loop

### 这是什么？

`/ulw-loop` 与 `/ralph-loop` 类似，但是使用 **UltraWork模式**。

### UltraWork vs 普通模式

| 特征 | /ralph-loop | /ulw-loop |
|------|-------------|-----------|
| 使用模型 | 标准Sisyphus模型 | UltraWork专用模型 |
| 适用场景 | 普通开发任务 | 非常复杂的任务 |
| 能力 | 标准 | 更强 |
| 资源消耗 | 普通 | 更高 |

### 使用场景

当任务特别复杂，需要更强大的推理能力时使用：
- 架构设计
- 复杂的算法实现
- 系统级重构
- 多模块协调开发

### 命令格式

与 `/ralph-loop` 相同：

```
/ulw-loop "任务描述" [选项]
```

---

## /init-deep

### 这是什么？

`/init-deep` 用于**生成层次化的AGENTS.md知识库文件**。它会分析项目结构，为根目录和子目录生成合适的AGENTS.md文件。

### 使用场景

- 新项目初始化
- 项目结构重大变更后
- 定期更新知识库
- 添加新的模块或功能

### 命令格式

```
/init-deep                    # 更新模式
/init-deep --create-new       # 重新生成模式
/init-deep --max-depth=N      # 限制深度（默认：3）
```

### 模式说明

**更新模式**（默认）：
- 读取现有的AGENTS.md
- 修改需要更新的部分
- 在需要的地方创建新的
- 保留已有的有效内容

**重新生成模式**：
- 读取现有的AGENTS.md（仅用于参考）
- 删除所有现有的AGENTS.md文件
- 完全重新生成

### 工作流程（4个阶段）

```
Phase 1: 发现 + 分析（并行）
├── 探索项目结构
├── 分析代码模式
├── 读取现有的AGENTS.md
└── 构建LSP codemap

Phase 2: 评分和决策
├── 为每个目录评分
├── 决定哪些目录需要AGENTS.md
└── 确定优先级

Phase 3: 生成文件
├── 先生成根目录的AGENTS.md
└── 然后并行生成子目录的

Phase 4: 审查和验证
├── 去重
├── 修剪
└── 验证
```

### 实际示例

```bash
# 基本用法（更新模式）
/init-deep
# 结果：
# - 读取现有结构
# - 分析新增的代码
# - 更新根目录AGENTS.md
# - 为新模块创建子AGENTS.md

# 重新生成（破坏性操作）
/init-deep --create-new
# 结果：
# - 删除所有现有的AGENTS.md
# - 完全重新分析项目
# - 生成全新的AGENTS.md文件

# 限制深度
/init-deep --max-depth=2
# 只生成根目录和一级子目录的AGENTS.md
# 不深入更深的子目录
```

### 目录评分标准

评分考虑因素：
- 代码复杂度
- 模块独立性
- 依赖关系
- 历史变更频率
- 业务重要性

---

## /handoff

### 这是什么？

`/handoff` 用于**在会话上下文过长时创建详细的上下文摘要**，以便在新会话中继续工作。

### 使用场景

- 当前会话上下文太长，质量下降
- 上下文窗口接近容量限制
- 需要开始新会话但保留重要上下文
- 长时间工作后需要总结

### 工作流程

```
Phase 0: 验证请求
├── 检查是否有实质性的工作或上下文
├── 确认用户想要创建交接摘要
└── 如果会话几乎为空，提示无需交接

Phase 1: 收集程序化上下文
├── 读取完整会话历史
├── 获取当前任务进度
├── 获取最近的文件变更
├── 获取未提交的变更

Phase 2: 提取上下文
├── 从第一人称视角编写
├── 重点：能力、行为、决策
├── 避免：过多实现细节
├── 用户请求必须原文保留
├── 明确约束必须原文保留

Phase 3: 格式化输出
├── 生成handoff上下文摘要
├── 包含：用户请求、目标、工作完成、当前状态、待完成任务等

Phase 4: 提供说明
├── 告诉用户如何在继续工作
```

### 实际示例

```bash
# 执行handoff
/handoff

# 系统会：
# 1. 读取完整会话历史
# 2. 分析当前进度
# 3. 提取关键信息
# 4. 生成摘要
# 5. 提供继续指南
```

### 输出内容

```
HANDOFF CONTEXT
================

USER REQUESTS (AS-IS)
---------------------
- 用户的原始请求（原文保留）

GOAL
----
下一句话描述目标

WORK COMPLETED
--------------
- 已完成的工作（第一人称）
- 关键实现决策

CURRENT STATE
-------------
- 代码库当前状态
- 构建/测试状态

PENDING TASKS
-------------
- 待完成的任务
- 下一步逻辑步骤
- 当前Todo状态

KEY FILES
---------
- 关键文件路径和作用

IMPORTANT DECISIONS
------------------
- 做出的技术决策
- 考虑的权衡

EXPLICIT CONSTRAINTS
--------------------
- 明确的约束条件（原文）

CONTEXT FOR CONTINUATION
------------------------
- 新会话需要知道的信息
- 警告和注意事项
```

### 使用建议

最佳实践：
1. 当会话消息超过50条时考虑handoff
2. 当感到上下文质量下降时
3. 当需要长时间休息后继续时
4. 当从一个阶段转向另一个阶段时

---

# 辅助命令

## /cancel-ralph

### 这是什么？

`/cancel-ralph` 用于**取消当前活动的Ralph Loop**。

### 使用场景

- Ralph Loop运行时间过长
- 想要停止当前的循环开发
- 需要改变方向
- 发现了更好的解决方案

### 效果

执行后：
1. 停止循环继续
2. 清除循环状态文件
3. 允许会话正常结束
4. 可以开始新的工作

### 实际示例

```bash
# 取消当前的Ralph Loop
/cancel-ralph

# 系统会：
# - 检测是否有活动的循环
# - 停止循环
# - 清除状态
# - 提示：Ralph Loop已取消
```

---

## /stop-continuation

### 这是什么？

`/stop-continuation` 用于**停止当前会话的所有继续机制**。

### 使用场景

- 需要手动控制而不是自动继续
- 想要暂停工作
- 不想让系统自动执行下一步

### 效果

执行后：
1. 停止todo-continuation-enforcer自动继续
2. 取消任何活动的Ralph Loop
3. 清除当前项目的boulder状态

### 与/cancel-ralph的区别

| 特征 | /cancel-ralph | /stop-continuation |
|------|---------------|-------------------|
| 作用范围 | 仅Ralph Loop | 所有继续机制 |
| 清除boulder | 否 | 是 |
| 会话结束清除 | 不清除 | 清除（但立即生效） |

### 实际示例

```bash
# 停止所有继续机制
/stop-continuation

# 系统会：
# - 停止自动继续
# - 取消Ralph Loop
# - 清除boulder.json
# - 提示：所有继续机制已停止
```

---

# 命令之间的关系

```
工作流程：
/start-work → [执行任务]
             ↓
        如果复杂 → /refactor → 完成 → 回到start-work
             ↓
        如果迭代 → /ralph-loop → 完成 → 回到start-work
             ↓
        如果太复杂 → /ulw-loop → 完成 → 回到start-work
             ↓
        如果需要知识库 → /init-deep → 完成 → 继续工作

辅助命令：
/handoff           # 创建上下文摘要，用于新会话
/cancel-ralph      # 取消Ralph Loop
/stop-continuation  # 停止所有自动继续
```

---

# 使用建议

## 按使用频率排序

**每天使用**：
1. `/start-work` - 几乎每次开始工作都用
2. `/refactor` - 重构代码时常用

**经常使用**：
3. `/ralph-loop` - 复杂任务时使用
4. `/init-deep` - 项目结构变更时使用

**偶尔使用**：
5. `/ulw-loop` - 极复杂任务时使用
6. `/handoff` - 会话太长时使用
7. `/cancel-ralph` - 需要取消循环时
8. `/stop-continuation` - 需要完全控制时

## 选择命令的决策树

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

# 重要原则

1. **/refactor必须先理解意图**
   - 如果用户说"改善代码"，必须问清楚具体改善什么
   - 不能盲目执行

2. **/ralph-loop必须有实质性进展**
   - 每次迭代都要有明显进展
   - 不要输出完成承诺除非真的完成

3. **/init-deep要并行分析**
   - 立即启动后台任务
   - 主会话同时工作
   - 收集结果后合并

4. **/handoff要保留关键上下文**
   - 原文保留用户请求
   - 重点在能力和行为
   - 避免过多实现细节

5. **工作状态要持久化**
   - boulder.json记录进度
   - 可以随时暂停和恢复

---

# 源代码位置

- **命令模板**：`~/.cache/opencode/node_modules/oh-my-opencode/dist/features/builtin-commands/templates/*.d.ts`
- **配置文件**：`~/.cache/opencode/node_modules/oh-my-opencode/dist/oh-my-opencode.schema.json`
- **实现逻辑**：同目录下的hooks和features目录

---

*文档基于 OpenCode TUI v1.2.20 + oh-my-opencode 源代码分析生成*

---

# 三、Ctrl+P命令面板完整列表

> 本节包含Ctrl+P命令面板中所有命令的详细说明，基于最新源代码分析。

## 什么是Ctrl+P命令？

在OpenCode TUI中按 **Ctrl+P** 打开的命令面板，包含：
- 会话管理命令
- 消息导航命令
- 提示符操作命令
- 代理和模型切换命令
- 应用程序命令
- 显示控制命令

这些命令与斜杠命令（/开头的）不同，Ctrl+P命令主要控制TUI界面的操作。

---

## 一、会话路由命令（25个）

这些命令在查看会话详情时可用。

### 会话操作

#### Compact session

**这是什么？**
压缩会话，移除冗余信息，减小文件大小。

**使用场景**
- 会话文件过大
- 想要优化存储
- 移除调试信息

**实际示例**
```bash
Ctrl+P
输入 "compact session"
Enter
```

**效果**
- 移除冗余消息
- 优化存储格式
- 保留核心内容

**注意事项**
- 可能会丢失某些历史信息
- 建议先备份
- 不可撤销

---

#### Copy session transcript

**这是什么？**
复制当前会话的完整记录到剪贴板。

**使用场景**
- 快速复制整个会话
- 分享对话内容
- 制作笔记

**实际示例**
```bash
Ctrl+P
输入 "copy session transcript"
Enter
# 会话内容已复制到剪贴板
```

---

#### Copy last assistant message

**这是什么？**
复制最后一条助手消息。

**使用场景**
- 提取最后生成的代码
- 快速复制响应内容
- 保存关键输出

---

#### Export session transcript

**这是什么？**
将会话内容导出为文件。

**使用场景**
- 保存重要会话
- 制作文档
- 分享完整对话

**实际示例**
```bash
Ctrl+P
输入 "export session transcript"
Enter
选择保存位置
```

**导出格式**
- Markdown格式（.md）
- 保留代码格式化
- 包含时间戳

---

#### First message

**这是什么？**
跳转到会话的第一条消息。

**使用场景**
- 快速跳转到开头
- 查看完整对话流程
- 回顾初始需求

---

#### Fork from message

**这是什么？**
从当前消息开始，创建一个新的分支会话。

**使用场景**
- 想尝试不同的方法
- 从某个决策点重新开始
- 实验性改动

**实际示例**
```bash
# 定位到某条消息
Ctrl+P
输入 "fork from message"
Enter
```

---

#### Go to parent session

**这是什么？**
跳转到当前会话的父会话。

---

#### Jump to message

**这是什么？**
跳转到指定的消息。

---

#### Jump to last user message

**这是什么？**
跳转到最后一条用户消息。

---

#### Last message

**这是什么？**
跳转到会话的最后一条消息。

### 消息导航

#### Line down/Line up

**这是什么？**
向上或向下滚动一行消息。

---

#### Page down/Page up

**这是什么？**
向上或向下翻一页消息。

---

#### Half page down/Half page up

**这是什么？**
向上或向下翻半页消息。

---

#### Next/Previous message

**这是什么？**
跳转到下一条或上一条消息。

---

#### Next/Previous child session

**这是什么？**
切换到下一个或上一个子会话。

### 编辑操作

#### Redo

**这是什么？**
重做之前的操作。

---

#### Undo previous message

**这是什么？**
撤销上一条消息。

---

#### Rename session

**这是什么？**
为当前会话重命名。

**实际示例**
```bash
Ctrl+P
输入 "rename session"
Enter
输入新名称
```

---

#### Toggle session scrollbar

**这是什么？**
显示或隐藏会话的滚动条。

---

## 二、应用路由命令（24个）

这些命令在应用级别可用。

### 会话管理

#### New session

**这是什么？**
创建一个新的会话。

---

#### Switch session

**这是什么？**
在多个会话之间切换。

### 代理和模型

#### Switch agent

**这是什么？**
切换当前使用的代理（Agent）。

**可用代理**
- `ultrabrain` - 复杂逻辑
- `deep` - 深度思考
- `quick` - 快速任务
- `visual-engineering` - UI/UX
- `artistry` - 创意任务
- `writing` - 写作任务

---

#### Agent cycle / Agent cycle reverse

**这是什么？**
循环切换到下一个或上一个代理。

---

#### Switch model

**这是什么？**
切换当前使用的AI模型。

---

#### Model cycle / Model cycle reverse

**这是什么？**
循环切换到下一个或上一个模型。

---

#### Favorite cycle / Favorite cycle reverse

**这是什么？**
循环切换收藏的模型。

---

#### Variant cycle

**这是什么？**
循环切换模型变体。

---

#### Connect provider

**这是什么？**
连接AI模型提供商。

### 外观和主题

#### Switch theme

**这是什么？**
切换TUI的主题。

---

#### Toggle appearance

**这是什么？**
切换外观（明/暗模式）。

### 视图控制

#### Toggle console / Toggle debug panel / Toggle MCPs

**这是什么？**
切换控制台、调试面板、MCP面板的显示。

### 应用程序

#### Exit the app

**这是什么？**
退出OpenCode TUI应用程序。

---

#### Help

**这是什么？**
显示帮助信息。

---

#### View status

**这是什么？**
显示当前系统的状态信息。

---

#### Open docs / Write heap snapshot / Suspend terminal / Update Available

**这是什么？**
打开文档、写入堆快照、挂起终端、检查更新。

---

## 三、提示符组件命令（9个）

这些命令在输入框中可用。

### 提示符操作

#### Clear prompt / Submit prompt / Paste / Open editor / Skills

**这是什么？**
清空输入、提交输入、粘贴、打开编辑器、选择技能。

### 暂存功能

#### Stash prompt

**这是什么？**
暂存当前输入。

**实际示例**
```bash
# 输入了一些内容
Ctrl+P
输入 "stash prompt"
Enter
# 输入被暂存
```

---

#### Stash pop

**这是什么？**
弹出暂存的输入。

---

#### Stash list

**这是什么？**
查看暂存列表。

---

#### Interrupt session

**这是什么？**
中断当前会话。

---

## 四、动态切换命令

以下命令根据当前状态动态切换显示：

- Enable/Disable code concealment
- Share session/Copy share link
- Show/Hide tool details
- Show/Hide generic tool output
- Show/Hide header
- Show/Hide thinking
- Show/Hide timestamps
- Show/Hide sidebar
- Enable/Disable animations
- Enable/Disable diff wrapping
- Enable/Disable terminal title

---

## 五、命令速查表

### 按路由分类

**会话路由（25个）**
- Compact session, Copy session transcript, Copy last assistant message, Export session transcript, First message, Fork from message, Go to parent session, Half page down, Half page up, Jump to last user message, Jump to message, Last message, Line down, Line up, Next child session, Next message, Page down, Page up, Previous child session, Previous message, Redo, Rename session, Toggle session scrollbar, Undo previous message

**应用路由（24个）**
- New session, Switch session, Switch agent, Agent cycle, Agent cycle reverse, Switch model, Model cycle, Model cycle reverse, Favorite cycle, Favorite cycle reverse, Variant cycle, Connect provider, Switch theme, Toggle appearance, Toggle console, Toggle debug panel, Toggle MCPs, Exit the app, Help, View status, Open docs, Write heap snapshot, Suspend terminal, Update Available

**提示符组件（9个）**
- Clear prompt, Submit prompt, Paste, Open editor, Skills, Stash prompt, Stash pop, Stash list, Interrupt session

**动态切换（11个）**
- Enable/Disable code concealment, Share session/Copy share link, Show/Hide tool details, Show/Hide generic tool output, Show/Hide header, Show/Hide thinking, Show/Hide timestamps, Show/Hide sidebar, Enable/Disable animations, Enable/Disable diff wrapping, Enable/Disable terminal title

---

## 六、更新文档指南

### 查找Ctrl+P命令

```bash
# 克隆OpenCode仓库
git clone https://github.com/opencode-ai/opencode.git /tmp/opencode-repo

# 搜索命令定义
cd /tmp/opencode-repo
grep -r "title:" packages/opencode/src/cli/cmd/tui/routes/session/index.tsx
grep -r "title:" packages/opencode/src/cli/cmd/tui/app.tsx
grep -r "title:" packages/opencode/src/cli/cmd/tui/component/prompt/index.tsx
```

### 命令定义位置
- 会话路由：`/tmp/opencode-repo/packages/opencode/src/cli/cmd/tui/routes/session/index.tsx`
- 应用路由：`/tmp/opencode-repo/packages/opencode/src/cli/cmd/tui/app.tsx`
- 提示符组件：`/tmp/opencode-repo/packages/opencode/src/cli/cmd/tui/component/prompt/index.tsx`

---

*Ctrl+P命令部分基于 OpenCode TUI v1.2.20 源代码分析生成*

---

# 四、默认显示配置

## 配置文件位置

OpenCode TUI的显示设置存储在：
```
~/.local/state/opencode/kv.json
```

## 可配置的显示选项

| 设置 | 默认值 | 推荐值 | 说明 |
|------|--------|--------|------|
| `timestamps` | hide | show | 是否显示时间戳 |
| `thinking_visibility` | true | true | 是否显示思考块 |
| `tool_details_visibility` | true | true | 是否显示工具详情 |
| `generic_tool_output_visibility` | false | true | 是否显示工具完整输出 |
| `scrollbar_visible` | false | true | 是否显示滚动条 |
| `header_visible` | true | true | 是否显示头部 |

## 修改方法

编辑 `~/.local/state/opencode/kv.json`：

```json
{
  "timestamps": "show",
  "generic_tool_output_visibility": true
}
```

## 更新OpenCode后恢复设置

OpenCode更新后，这些设置可能会丢失。使用恢复脚本：

```bash
bash ~/.opencode/restore-settings.sh
```

恢复脚本位置：`~/.opencode/restore-settings.sh`

## generic_tool_output_visibility 说明

这个设置控制**是否显示工具的完整输出**。

- **false（默认）**：只显示工具名称，如 `⚙ Bash "ls -la"`
- **true**：显示完整输出，如：

  ```
  # Bash ls -la
  total 8
  drwx------  ...
  ```

**推荐设置为true**，因为可以查看工具的实际执行结果。


---

# 五、OpenCode TUI Tips（提示）

OpenCode TUI首页会随机显示提示信息，帮助用户发现有用功能。

## 所有Tips完整列表

### 文件和命令操作

| Tip | 说明 |
|-----|------|
| `Type @ followed by a filename to fuzzy search and attach files` | 输入 `@` + 文件名可模糊搜索并附加文件 |
| `Start a message with ! to run shell commands directly` | 以 `!` 开头可直接执行shell命令，如 `!ls -la` |
| `Drag and drop images into the terminal to add them as context` | 拖拽图片到终端可添加为上下文 |
| `Press Ctrl+V to paste images from your clipboard into the prompt` | Ctrl+V 从剪贴板粘贴图片 |

### 常用快捷键

| Tip | 说明 |
|-----|------|
| `Press Tab to cycle between Build and Plan agents` | Tab键切换Build和Plan代理 |
| `Press Ctrl+P to see all available actions and commands` | Ctrl+P 查看所有可用命令 |
| `Press Ctrl+X E or /editor to compose messages in your external editor` | Ctrl+X E 或 /editor 用外部编辑器编辑 |
| `Press Ctrl+X N or /new to start a fresh conversation session` | Ctrl+X N 或 /new 新建会话 |
| `Press Ctrl+X L or /sessions to list and continue previous conversations` | Ctrl+X L 或 /sessions 列出历史会话 |
| `Press Ctrl+X X or /export to save the conversation as Markdown` | Ctrl+X X 或 /export 导出为Markdown |
| `Press Ctrl+X Y to copy the assistant's last message to clipboard` | Ctrl+X Y 复制最后一条消息 |
| `Press Ctrl+X B to show/hide the sidebar panel` | Ctrl+X B 显示/隐藏侧边栏 |
| `Press Ctrl+X G or /timeline to jump to specific messages` | Ctrl+X G 或 /timeline 跳转到指定消息 |
| `Press Ctrl+X H to toggle code block visibility in messages` | Ctrl+X H 切换代码块可见性 |
| `Press Ctrl+X S or /status to see system status info` | Ctrl+X S 或 /status 查看系统状态 |
| `Press Ctrl+X Right/Left to cycle through parent and child sessions` | Ctrl+X 左右箭头切换父子会话 |

### 导航快捷键

| Tip | 说明 |
|-----|------|
| `Use PageUp/PageDown to navigate through conversation history` | PageUp/PageDown 翻页导航 |
| `Press Ctrl+G or Home to jump to the beginning of the conversation` | Ctrl+G 或 Home 跳转到开头 |
| `Press Ctrl+Alt+G or End to jump to the most recent message` | Ctrl+Alt+G 或 End 跳转到末尾 |
| `Press Shift+Enter or Ctrl+J to add newlines in your prompt` | Shift+Enter 或 Ctrl+J 输入换行 |
| `Press Ctrl+C when typing to clear the input field` | Ctrl+C 清空输入框 |
| `Press Escape to stop the AI mid-response` | Escape 停止AI响应 |
| `Press Ctrl+Z to suspend the terminal and return to your shell` | Ctrl+Z 挂起终端 |
| `Press F2 to quickly switch between recently used models` | F2 快速切换最近使用的模型 |

### 斜杠命令

| Tip | 说明 |
|-----|------|
| `Use /undo to revert the last message and file changes` | /undo 撤销上条消息和文件更改 |
| `Use /redo to restore previously undone messages and file changes` | /redo 恢复撤销的消息 |
| `Run /share to create a public link to your conversation at opencode.ai` | /share 创建公开分享链接 |
| `Run /init to auto-generate project rules based on your codebase` | /init 自动生成项目规则 |
| `Run /models or Ctrl+X M to see and switch between available AI models` | /models 或 Ctrl+X M 切换模型 |
| `Run /compact to summarize long sessions near context limits` | /compact 压缩长会话 |
| `Run /connect to add API keys for 75+ supported LLM providers` | /connect 添加API密钥 |
| `Run /themes or Ctrl+X T to switch between 6 built-in themes` | /themes 或 Ctrl+X T 切换主题 |
| `Run /unshare to remove a session from public access` | /unshare 取消分享 |
| `Use /review to review uncommitted changes, branches, or PRs` | /review 审查未提交更改 |
| `Run /help or Ctrl+X H to show the help dialog` | /help 或 Ctrl+X H 显示帮助 |
| `Use /rename to rename the current session` | /rename 重命名当前会话 |

### 代理功能

| Tip | 说明 |
|-----|------|
| `Switch to Plan agent to get suggestions without making actual changes` | 切换到Plan代理获取建议而不实际修改 |
| `Use @agent-name in prompts to invoke specialized subagents` | 用 @agent-name 调用专门子代理 |

### 配置相关

| Tip | 说明 |
|-----|------|
| `Create opencode.json in project root for project-specific settings` | 项目根目录创建opencode.json配置 |
| `Place settings in ~/.config/opencode/opencode.json for global config` | 全局配置在 ~/.config/opencode/opencode.json |
| `Add $schema to your config for autocomplete in your editor` | 添加$schema获得编辑器自动补全 |
| `Configure model in config to set your default model` | 在config中配置默认模型 |
| `Override any keybind in config via the keybinds section` | 在keybinds部分覆盖快捷键 |
| `Set any keybind to none to disable it completely` | 设置keybind为none禁用快捷键 |
| `Configure local or remote MCP servers in the mcp config section` | 在mcp部分配置MCP服务器 |
| `Set "formatter": false in config to disable all auto-formatting` | 设置formatter: false禁用自动格式化 |
| `Set "theme": "system" to match your terminal's colors` | 设置theme: system匹配终端颜色 |
| `Set agent temperature from 0.0 (focused) to 1.0 (creative)` | 设置代理温度0.0-1.0 |
| `Configure steps to limit agentic iterations per request` | 配置steps限制代理迭代次数 |
| `Set "tools": {"bash": false} to disable specific tools` | 设置tools禁用特定工具 |
| `Set "mcp_*": false to disable all tools from an MCP server` | 设置mcp_*: false禁用MCP工具 |
| `Set "share": "auto" to automatically share all sessions` | 设置share: auto自动分享所有会话 |
| `Set "share": "disabled" to prevent any session sharing` | 设置share: disabled禁止分享 |

### 自定义扩展

| Tip | 说明 |
|-----|------|
| `Add .md files to .opencode/command/ to define reusable custom prompts` | 在.opencode/command/添加.md定义自定义命令 |
| `Use $ARGUMENTS, $1, $2 in custom commands for dynamic input` | 在命令中使用$ARGUMENTS, $1, $2动态输入 |
| `Use backticks in commands to inject shell output` | 用反引号注入shell输出 |
| `Add .md files to .opencode/agent/ for specialized AI personas` | 在.opencode/agent/添加.md定义专门代理 |
| `Configure per-agent permissions for edit, bash, and webfetch tools` | 为每个代理配置权限 |
| `Create .ts files in .opencode/tools/ to define new LLM tools` | 在.opencode/tools/创建.ts定义新工具 |
| `Tool definitions can invoke scripts written in Python, Go, etc` | 工具可调用Python、Go等脚本 |
| `Add .ts files to .opencode/plugin/ for event hooks` | 在.opencode/plugin/添加.ts事件钩子 |
| `Create JSON theme files in .opencode/themes/ directory` | 在.opencode/themes/创建JSON主题文件 |
| `Use instructions in config to load additional rules files` | 用instructions加载额外规则文件 |

### 权限控制

| Tip | 说明 |
|-----|------|
| `Use patterns like "git *": "allow" for granular bash permissions` | 用模式如"git *": "allow"细粒度权限 |
| `Set "rm -rf *": "deny" to block destructive commands` | 设置"rm -rf *": "deny"阻止破坏性命令 |
| `Configure "git push": "ask" to require approval before pushing` | 设置"git push": "ask"推送前需确认 |
| `Permission doom_loop prevents infinite tool call loops` | doom_loop权限防止无限工具调用循环 |
| `Permission external_directory protects files outside project` | external_directory权限保护项目外文件 |
| `Override global tool settings per agent configuration` | 为每个代理覆盖全局工具设置 |

### CLI命令

| Tip | 说明 |
|-----|------|
| `Use opencode run for non-interactive scripting` | opencode run 用于非交互脚本 |
| `Use opencode --continue to resume the last session` | opencode --continue 恢复上次会话 |
| `Use opencode run -f file.ts to attach files via CLI` | opencode run -f file.ts 通过CLI附加文件 |
| `Use --format json for machine-readable output in scripts` | --format json 机器可读输出 |
| `Run opencode serve for headless API access to OpenCode` | opencode serve 无头API访问 |
| `Use opencode run --attach to connect to a running server` | opencode run --attach 连接运行中的服务器 |
| `Run opencode upgrade to update to the latest version` | opencode upgrade 更新到最新版本 |
| `Run opencode auth list to see all configured providers` | opencode auth list 查看配置的提供商 |
| `Run opencode agent create for guided agent creation` | opencode agent create 引导创建代理 |
| `Run opencode debug config to troubleshoot configuration` | opencode debug config 调试配置 |
| `Use --print-logs flag to see detailed logs in stderr` | --print-logs 查看详细日志 |
| `Run docker run -it --rm ghcr.io/anomalyco/opencode for containerized use` | Docker容器化使用 |

### GitHub集成

| Tip | 说明 |
|-----|------|
| `Use /opencode in GitHub issues/PRs to trigger AI actions` | 在GitHub issues/PRs中使用/opencode触发AI |
| `Run opencode github install to set up the GitHub workflow` | opencode github install 设置GitHub工作流 |
| `Comment /opencode fix this on issues to auto-create PRs` | 评论/opencode fix this自动创建PR |
| `Comment /oc on PR code lines for targeted code reviews` | 在PR代码行评论/oc进行针对性审查 |

### 其他技巧

| Tip | 说明 |
|-----|------|
| `The leader key is Ctrl+X; combine with other keys for quick actions` | 领导键是Ctrl+X，组合其他键快速操作 |
| `OpenCode auto-handles OAuth for remote MCP servers requiring auth` | OpenCode自动处理OAuth认证 |
| `Commit your project's AGENTS.md file to Git for team sharing` | 提交AGENTS.md到Git供团队共享 |
| `OpenCode uses LSP servers for intelligent code analysis` | OpenCode使用LSP进行智能代码分析 |
| `Enable tui.scroll_acceleration for smooth macOS-style scrolling` | 启用tui.scroll_acceleration平滑滚动 |
| `Toggle username display in chat via command palette (Ctrl+P)` | Ctrl+P切换用户名显示 |
| `Themes support dark/light variants for both modes` | 主题支持dark/light两种模式变体 |
| `Reference ANSI colors 0-255 in custom themes` | 自定义主题可引用ANSI颜色0-255 |
| `Use {env:VAR_NAME} syntax to reference environment variables in config` | 用{env:VAR_NAME}引用环境变量 |
| `Use {file:path} to include file contents in config values` | 用{file:path}包含文件内容 |

### 隐藏设置

配置文件：`~/.local/state/opencode/kv.json`

设置 `tips_hidden` 控制是否显示tips：
- `false` - 显示tips（默认）
- `true` - 隐藏tips

可通过Ctrl+P运行 "Hide tips/Show tips" 切换。

