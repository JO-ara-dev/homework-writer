# init-homework.ps1
# 初始化作业项目目录结构
# 用法: .\init-homework.ps1 -ProjectName "作业名" [-ProjectDir "目标目录"]

param(
    [Parameter(Mandatory=$true)]
    [string]$ProjectName,

    [Parameter(Mandatory=$false)]
    [string]$ProjectDir = "D:\homework-projects"
)

# 清理项目名称（移除非法字符）
$SafeName = $ProjectName -replace '[\/:*?"<>|]', '-'
$TargetDir = Join-Path $ProjectDir $SafeName

# 检查是否已存在
if (Test-Path $TargetDir) {
    Write-Host "[错误] 项目目录已存在: $TargetDir" -ForegroundColor Red
    Write-Host "请使用不同的项目名称，或手动删除后重试。" -ForegroundColor Yellow
    exit 1
}

# 获取模板目录路径
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$TemplateDir = Join-Path (Split-Path -Parent $ScriptDir) "templates"

# 创建目录结构
Write-Host "[homework-writer] 正在创建项目: $ProjectName" -ForegroundColor Cyan

$Directories = @(
    "$TargetDir\.homework",
    "$TargetDir\references",
    "$TargetDir\drafts",
    "$TargetDir\output"
)

foreach ($Dir in $Directories) {
    New-Item -ItemType Directory -Path $Dir -Force | Out-Null
    Write-Host "  创建目录: $Dir" -ForegroundColor Gray
}

# 复制模板文件
$TemplateFiles = @(
    @{Src="task_todo.md"; Dst=".homework\task_todo.md"},
    @{Src="format_requirements.md"; Dst=".homework\format_requirements.md"},
    @{Src="literature_map.md"; Dst="references\literature_map.md"},
    @{Src="reference_summary.md"; Dst="references\ref_template.md"},
    @{Src="verification_log.md"; Dst="references\verification_log.md"}
)

foreach ($File in $TemplateFiles) {
    $SrcPath = Join-Path $TemplateDir $File.Src
    $DstPath = Join-Path $TargetDir $File.Dst
    if (Test-Path $SrcPath) {
        Copy-Item -Path $SrcPath -Destination $DstPath -Force
        Write-Host "  复制模板: $($File.Src)" -ForegroundColor Gray
    } else {
        Write-Host "  [警告] 模板不存在: $SrcPath" -ForegroundColor Yellow
    }
}

# 初始化进度日志
$Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$DateStr = Get-Date -Format "yyyy-MM-dd"

$ProgressContent = @"
# 进度日志

## 项目: $ProjectName
## 创建时间: $Timestamp

---

### $DateStr - 项目初始化
- 项目目录创建完成
- 模板文件复制完成
- 准备开始任务拆解
"@

Set-Content -Path (Join-Path $TargetDir ".homework\progress.md") -Value $ProgressContent -Encoding UTF8

# 初始化项目元信息
$MetaContent = @"
# 项目元信息

- **项目名称**: $ProjectName
- **创建时间**: $Timestamp
- **项目路径**: $TargetDir
- **状态**: 进行中
"@

Set-Content -Path (Join-Path $TargetDir ".homework\project_meta.md") -Value $MetaContent -Encoding UTF8

# 完成
Write-Host ""
Write-Host "[homework-writer] 项目初始化完成!" -ForegroundColor Green
Write-Host "  项目路径: $TargetDir" -ForegroundColor White
Write-Host ""
Write-Host "下一步:" -ForegroundColor Cyan
Write-Host "  1. 将作业要求传入，AI 将自动拆解任务" -ForegroundColor White
Write-Host "  2. 或手动编辑 .homework\task_todo.md" -ForegroundColor White
