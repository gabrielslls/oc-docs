# OpenCode TUI 命令文档

> OpenCode TUI命令的完整参考手册

## 简介

本项目对OpenCode TUI的命令进行完整的文档化，基于源代码分析而非官方文档（可能过时）。

## 使用方法

### 1. 快速查找命令

查看简洁版文档：

```bash
cat OPENCODE_COMMANDS_SIMPLE.md
```

### 2. 深入学习

查看详细版文档：

```bash
cat COMMANDS_DETAILED.md
```

### 3. 搜索命令

```bash
# 搜索特定命令
grep -i "start-work\|refactor" *.md

# 列出所有命令
grep "^## /" COMMANDS_DETAILED.md
```

## 项目结构

- `OPENCODE_COMMANDS_SIMPLE.md` - 简洁版（日常使用）
- `COMMANDS_DETAILED.md` - 详细版（深入学习）
- `commands/all-commands/` - 详细参考（更新用）

## 更新文档

参考 `COMMANDS_DETAILED.md` 中的"更新文档指南"部分。

## 许可证

MIT
