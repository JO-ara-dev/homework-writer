#!/bin/bash
# init-homework.sh
# 初始化作业项目目录结构
# 用法: ./init-homework.sh "作业名" [目标目录]

set -e

PROJECT_NAME="$1"
PROJECT_DIR="${2:-/d/homework-projects}"

if [ -z "$PROJECT_NAME" ]; then
    echo "[错误] 请提供项目名称"
    echo "用法: $0 \"作业名\" [目标目录]"
    exit 1
fi

# 清理项目名称
SAFE_NAME=$(echo "$PROJECT_NAME" | tr '\\/:*?"<>|' '-')
TARGET_DIR="$PROJECT_DIR/$SAFE_NAME"

# 检查是否已存在
if [ -d "$TARGET_DIR" ]; then
    echo "[错误] 项目目录已存在: $TARGET_DIR"
    exit 1
fi

# 获取模板目录
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TEMPLATE_DIR="$(dirname "$SCRIPT_DIR")/templates"

echo "[homework-writer] 正在创建项目: $PROJECT_NAME"

# 创建目录结构
mkdir -p "$TARGET_DIR/.homework"
mkdir -p "$TARGET_DIR/references"
mkdir -p "$TARGET_DIR/drafts"
mkdir -p "$TARGET_DIR/output"

echo "  目录结构创建完成"

# 复制模板文件
for template in task_todo.md format_requirements.md; do
    if [ -f "$TEMPLATE_DIR/$template" ]; then
        cp "$TEMPLATE_DIR/$template" "$TARGET_DIR/.homework/$template"
        echo "  复制模板: $template"
    fi
done

for template in literature_map.md reference_summary.md verification_log.md; do
    if [ -f "$TEMPLATE_DIR/$template" ]; then
        cp "$TEMPLATE_DIR/$template" "$TARGET_DIR/references/$template"
        echo "  复制模板: $template"
    fi
done

# 初始化进度日志
cat > "$TARGET_DIR/.homework/progress.md" << EOF
# 进度日志

## 项目: $PROJECT_NAME
## 创建时间: $(date "+%Y-%m-%d %H:%M:%S")

---

### $(date "+%Y-%m-%d") — 项目初始化
- 项目目录创建完成
- 模板文件复制完成
- 准备开始任务拆解
EOF

# 初始化项目元信息
cat > "$TARGET_DIR/.homework/project_meta.md" << EOF
# 项目元信息

- **项目名称**: $PROJECT_NAME
- **创建时间**: $(date "+%Y-%m-%d %H:%M:%S")
- **项目路径**: $TARGET_DIR
- **状态**: 进行中
EOF

echo ""
echo "[homework-writer] 项目初始化完成!"
echo "  项目路径: $TARGET_DIR"
echo ""
echo "下一步:"
echo "  1. 将作业要求传入，AI 将自动拆解任务"
echo "  2. 或手动编辑 .homework/task_todo.md"
