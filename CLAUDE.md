# homework-writer 项目指令

## 强制规则

1. **每次对话开始时**，必须先阅读 `task_todo.md` 了解当前进度
2. **每次对话开始时**，必须阅读 `logs/` 目录下最新的日志文件，获取上次的进度和上下文
3. **每次完成一个任务后**，必须更新 `task_todo.md` 将对应项标记为 `[x]`
4. **每次完成一个任务后**，必须在当天的 `logs/` 日志中记录完成内容
5. **不要一次性做太多**，每次只推进 1-2 个任务，稳扎稳打

## 项目目录结构

```
homework-writer/
├── CLAUDE.md                    # 本文件 — 项目指令
├── task_todo.md                 # 开发任务清单
├── SKILL.md                     # [待创建] 核心 skill 指令文件
├── templates/                   # [待创建] 作业项目模板文件
│   ├── task_todo.md             #   待办清单模板
│   ├── format_requirements.md   #   格式要求模板
│   ├── reference_summary.md     #   文献摘要模板
│   ├── literature_map.md        #   文献关系库模板
│   └── verification_log.md      #   文献验证日志模板
├── scripts/                     # [待创建] 初始化脚本
│   ├── init-homework.ps1        #   Windows 版
│   └── init-homework.sh         #   Linux/macOS 版
├── references/                  # [待创建] 参考资料
│   └── citation_formats.md      #   引用格式参考
└── logs/                        # 开发日志（每日一个文件）
    └── 2026-05-16.md            #   今日日志
```

## 关键参考文件路径

| 文件 | 用途 |
|------|------|
| `~/.claude/skills/planning-with-files/SKILL.md` | 参考：hook 系统格式 |
| `~/.claude/skills/humanizer-zh/SKILL.md` | 集成：人化处理指令 |
| `~/.claude/skills/firecrawl-search/SKILL.md` | 集成：搜索命令格式 |
| `~/.claude/skills/docx/SKILL.md` | 集成：Word 文档导出 |
| `~/.claude/skills/pdf/SKILL.md` | 集成：PDF 导出 |
| `~/.claude/skills/pptx/SKILL.md` | 集成：PPT 导出 |
| `~/.claude/skills/xlsx/SKILL.md` | 集成：Excel 导出 |

## Agent 角色设定清单

每个阶段使用专门的 Agent，角色设定写入 SKILL.md：

| Agent | 角色 | 执行阶段 |
|-------|------|---------|
| 学术导师 | 资深大学教授，擅长任务分析 | 阶段一 |
| 格式审查员 | 出版社编辑，精通各类学术格式 | 阶段二 + 阶段六 |
| 资料搜集员 | 学术图书馆研究员 | 阶段三 |
| 文献审查员 | 学术诚信专家 | 阶段四 |
| 写作助手 | 专业学术写手 | 阶段五 |
| 段落审查员 | 同行评审专家 | 阶段五（每段落） |
| 终审编辑 | 资深总编辑 | 阶段六 |
| 导出助手 | 文档排版专家 | 阶段六（导出） |
