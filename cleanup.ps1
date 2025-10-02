# 清理项目文件夹脚本
# 保留GitHub和Steam创意工坊发布所需的文件

Write-Host "🧹 清理DepersonalizationUnlock项目文件夹..." -ForegroundColor Cyan

# 要删除的文件和文件夹
$itemsToDelete = @(
    "123",                    # 临时分析文件
    "analyzer",               # 分析工具
    "bin",                    # 构建输出（保留Release构建结果）
    "obj",                    # 中间构建文件
    "lib\Assembly-CSharp.dll", # 游戏文件（太大）
    "AnalyzePlugin.cs",       # 临时分析文件
    "AnalyzePlugin.csproj",   # 临时项目文件
    ".vscode"                 # VS Code配置
)

# 要保留的文件
$keepFiles = @(
    "src\",                          # 源代码
    "DepersonalizationUnlock.csproj", # 项目文件
    "README_GITHUB.md",              # GitHub README
    "LICENSE",                       # 许可证
    "STEAM_WORKSHOP_DESCRIPTION.txt", # Steam创意工坊描述
    "INSTALLATION_GUIDE.md",         # 安装指南
    "BepInEx_Diagnostic.ps1",        # 诊断工具
    "Enable_Console.ps1",            # 控制台启用工具
    ".github\",                      # GitHub配置
    "build\"                         # 构建输出目录（空）
)

Write-Host "📋 将要删除的项目:" -ForegroundColor Yellow
foreach ($item in $itemsToDelete) {
    if (Test-Path $item) {
        Write-Host "  ❌ $item" -ForegroundColor Red
    } else {
        Write-Host "  ⚪ $item (不存在)" -ForegroundColor Gray
    }
}

Write-Host "`n📋 将要保留的项目:" -ForegroundColor Yellow
foreach ($item in $keepFiles) {
    if (Test-Path $item) {
        Write-Host "  ✅ $item" -ForegroundColor Green
    } else {
        Write-Host "  ⚪ $item (不存在)" -ForegroundColor Gray
    }
}

$confirm = Read-Host "`n❓ 确认删除以上标记为❌的文件和文件夹吗？(y/N)"

if ($confirm -eq 'y' -or $confirm -eq 'Y') {
    Write-Host "`n🚀 开始清理..." -ForegroundColor Green
    
    foreach ($item in $itemsToDelete) {
        if (Test-Path $item) {
            try {
                if (Test-Path $item -PathType Container) {
                    Remove-Item $item -Recurse -Force
                    Write-Host "  ✅ 已删除文件夹: $item" -ForegroundColor Green
                } else {
                    Remove-Item $item -Force  
                    Write-Host "  ✅ 已删除文件: $item" -ForegroundColor Green
                }
            } catch {
                Write-Host "  ❌ 删除失败: $item - $($_.Exception.Message)" -ForegroundColor Red
            }
        }
    }
    
    # 创建Release构建文件夹并复制最终插件
    if (-not (Test-Path "build")) {
        New-Item -ItemType Directory -Path "build" | Out-Null
    }
    
    # 检查是否有构建好的插件
    $releaseDll = "bin\Release\netstandard2.1\DepersonalizationUnlock.dll"
    if (Test-Path $releaseDll) {
        Copy-Item $releaseDll "build\DepersonalizationUnlock.dll"
        Write-Host "  ✅ 已复制插件到 build\ 目录" -ForegroundColor Green
    }
    
    # 重命名README
    if (Test-Path "README_GITHUB.md") {
        if (Test-Path "README.md") {
            Remove-Item "README.md" -Force
        }
        Rename-Item "README_GITHUB.md" "README.md"
        Write-Host "  ✅ 已重命名README文件" -ForegroundColor Green
    }
    
    Write-Host "`n🎉 清理完成！项目已准备好上传到GitHub。" -ForegroundColor Cyan
    Write-Host "📁 项目结构:" -ForegroundColor Yellow
    Get-ChildItem | Sort-Object Name | ForEach-Object {
        if ($_.PSIsContainer) {
            Write-Host "  📁 $($_.Name)/" -ForegroundColor Blue
        } else {
            Write-Host "  📄 $($_.Name)" -ForegroundColor White
        }
    }
    
} else {
    Write-Host "❌ 已取消清理操作。" -ForegroundColor Yellow
}

Write-Host "`n📋 下一步建议:" -ForegroundColor Cyan
Write-Host "1. 初始化Git仓库: git init" -ForegroundColor White
Write-Host "2. 添加所有文件: git add ." -ForegroundColor White
Write-Host "3. 提交更改: git commit -m `"Initial release`"" -ForegroundColor White
Write-Host "4. 推送到GitHub: git push origin main" -ForegroundColor White
Write-Host "5. 创建Release并上传 build\DepersonalizationUnlock.dll" -ForegroundColor White

pause