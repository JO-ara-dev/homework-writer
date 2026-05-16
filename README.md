# homework-writer

一个 Claude Code Skill，用于自动完成中文学术写作任务。

## 功能特点

- **6 阶段工作流**：任务拆解 → 格式检查 → 资料搜集 → 文献审查 → 文章撰写 → 审查导出
- **8 个专业 Agent**：学术导师、格式审查员、资料搜集员、文献审查员、写作助手、段落审查员、终审编辑、导出助手
- **自动文献管理**：联网搜索、真实性验证、关系库建立
- **人化处理**：去除 AI 写作痕迹，让文章更自然
- **多格式导出**：支持 .md / .docx / .pdf / .pptx / .xlsx

## 安装

将整个 `homework-writer` 文件夹复制到 `~/.claude/skills/` 目录下：

```bash
# Windows
xcopy /E /I homework-writer %USERPROFILE%\.claude\skills\homework-writer

# Linux/macOS
cp -r homework-writer ~/.claude/skills/
```

## 使用方法

在 Claude Code 中直接输入作业要求：

```
帮我写一篇关于人工智能对教育影响的论文，2000字
```

或者使用斜杠命令：

```
/homework-writer
```

## 项目结构

```
homework-writer/
├── SKILL.md                    # 核心指令文件
├── CLAUDE.md                   # 项目指令
├── task_todo.md                # 开发任务清单
├── templates/                  # 作业项目模板
│   ├── task_todo.md
│   ├── format_requirements.md
│   ├── reference_summary.md
│   ├── literature_map.md
│   └── verification_log.md
├── scripts/                    # 初始化脚本
│   ├── init-homework.ps1
│   └── init-homework.sh
└── references/                 # 参考资料
    └── citation_formats.md
```

## 作业项目结构

每次作业会创建一个独立的项目目录：

```
D:\homework-projects\[作业名]\
├── .homework\                  # 项目配置
├── references\                 # 参考文献
├── drafts\                     # 草稿
└── output\                     # 最终成品
```

## 详细文档

- [使用指南](D:\homework-projects\使用指南.md)

## License

MIT
