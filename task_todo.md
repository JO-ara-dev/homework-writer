# homework-writer Skill 开发任务清单

> **规则**：每次只推进一个任务，完成后标记 `[x]`，然后在 `logs/` 中记录。不要跳过任务。

## 项目信息
- **项目名称**: homework-writer
- **项目类型**: Claude Code Skill
- **目标**: 自动完成中文作业/小作文的写作 skill
- **创建时间**: 2026-05-16

---

## 阶段一：项目骨架搭建

- [x] 创建项目目录结构（templates/ scripts/ references/ logs/）
- [x] 编写任务清单 task_todo.md（本文件）
- [x] 编写 CLAUDE.md 项目指令文件
- [x] 创建日志系统（logs/ 文件夹 + 今日日志）

## 阶段二：模板文件编写

- [x] 编写 templates/task_todo.md — 待办清单模板（作业项目用，非开发用）
- [x] 编写 templates/format_requirements.md — 格式要求模板
- [x] 编写 templates/reference_summary.md — 单篇文献摘要模板
- [x] 编写 templates/literature_map.md — 文献关系库模板
- [x] 编写 templates/verification_log.md — 文献验证日志模板
- [x] 编写 references/citation_formats.md — 引用格式参考（GB/T 7714）

## 阶段三：初始化脚本

- [x] 编写 scripts/init-homework.ps1 — Windows 初始化脚本
- [x] 编写 scripts/init-homework.sh — Linux/macOS 初始化脚本

## 阶段四：SKILL.md 核心指令 — Frontmatter

- [x] 编写 SKILL.md frontmatter（name, description, allowed-tools, hooks, metadata）

## 阶段五：SKILL.md 核心指令 — Body（分段编写）

- [x] 编写 Body 第1部分：总体原则 + 快速启动
- [x] 编写 Body 第2部分：阶段一（任务接收与拆解）+ 学术导师 Agent 设定
- [x] 编写 Body 第3部分：阶段二（格式要求识别）+ 格式审查员 Agent 设定
- [x] 编写 Body 第4部分：阶段三（信息收集）+ 资料搜集员 Agent 设定
- [x] 编写 Body 第5部分：阶段四（文献审查）+ 文献审查员 Agent 设定
- [x] 编写 Body 第6部分：阶段五（文章撰写）+ 写作助手/段落审查员 Agent 设定
- [x] 编写 Body 第7部分：阶段六（审查与人化）+ 终审编辑/导出助手 Agent 设定
- [x] 编写 Body 第8部分：数据存储规范
- [x] 编写 Body 第9部分：Skill 集成指令（firecrawl/humanizer/docx/pdf/pptx/xlsx）
- [x] 编写 Body 第10部分：异常处理

## 阶段六：验证与测试

- [x] 将 SKILL.md 复制到 ~/.claude/skills/homework-writer/
- [x] 重启 Claude Code，确认 skill 出现在可用列表
- [ ] 端到端测试：输入作业要求，验证完整流程

---

## 进度追踪

| 日期 | 完成任务数 | 剩余任务数 | 备注 |
|------|-----------|-----------|------|
| 2026-05-16 | 4 | 21 | 项目骨架搭建完成 |
| 2026-05-16 | 9 | 16 | 模板文件编写完成 |
| 2026-05-16 | 11 | 14 | 初始化脚本编写完成 |
| 2026-05-16 | 21 | 4 | SKILL.md 核心指令编写完成 |
| 2026-05-16 | 22 | 3 | 部署到 ~/.claude/skills/ 完成 |
| 2026-05-16 | 23 | 2 | 测试项目创建成功 |
| 2026-05-16 | 24 | 1 | PowerShell 脚本修复完成 |
| 2026-05-16 | 25 | 0 | 默认目录改为 D:\homework-projects |
