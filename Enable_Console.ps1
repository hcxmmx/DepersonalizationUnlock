# 快速启用 BepInEx 控制台日志的脚本
# 支持创意工坊和游戏目录两种安装方式

param(
    [string]$WorkshopPath = "D:\youxi\steamapps\workshop\content\1477070\2925170762"
)

Write-Host "🔧 BepInEx 控制台启用工具" -ForegroundColor Cyan

# 检查创意工坊配置文件
$workshopConfigPath = Join-Path $WorkshopPath "BepInEx\config\BepInEx.cfg"
$gameConfigPath = "BepInEx\config\BepInEx.cfg"

$configPath = ""
if (Test-Path $workshopConfigPath) {
    $configPath = $workshopConfigPath
    Write-Host "✅ 使用创意工坊BepInEx配置: $configPath" -ForegroundColor Green
} elseif (Test-Path $gameConfigPath) {
    $configPath = $gameConfigPath
    Write-Host "✅ 使用游戏目录BepInEx配置: $configPath" -ForegroundColor Green
}

if (-not $configPath -or -not (Test-Path $configPath)) {
    Write-Host "❌ 找不到BepInEx配置文件" -ForegroundColor Red
    Write-Host "请确保:" -ForegroundColor Yellow
    Write-Host "  1. 当前目录是游戏根目录" 
    Write-Host "  2. BepInEx已正确安装"
    Write-Host "  3. 至少启动过一次游戏以生成配置文件"
    pause
    return
}

# 读取配置文件
$configContent = Get-Content $configPath

# 查找并修改控制台设置
$modified = $false
$newContent = @()

$inConsoleSection = $false
foreach ($line in $configContent) {
    if ($line -match '^\[Logging\.Console\]') {
        $inConsoleSection = $true
        $newContent += $line
        Write-Host "✅ 找到 [Logging.Console] 部分" -ForegroundColor Green
    }
    elseif ($line -match '^\[.*\]' -and $inConsoleSection) {
        $inConsoleSection = $false
        $newContent += $line
    }
    elseif ($inConsoleSection -and $line -match '^Enabled\s*=\s*false') {
        $newContent += "Enabled = true"
        $modified = $true
        Write-Host "✅ 已启用控制台日志 (Enabled = true)" -ForegroundColor Green
    }
    else {
        $newContent += $line
    }
}

if ($modified) {
    # 备份原文件
    $backupPath = "$configPath.backup"
    Copy-Item $configPath $backupPath
    Write-Host "📋 已创建备份: $backupPath" -ForegroundColor Blue
    
    # 写入修改后的内容
    $newContent | Set-Content $configPath -Encoding UTF8
    Write-Host "✅ 配置文件已更新！" -ForegroundColor Green
    Write-Host ""
    Write-Host "🚀 现在启动游戏，应该会看到BepInEx控制台窗口" -ForegroundColor Cyan
    Write-Host "   控制台窗口会显示所有插件的加载信息和日志" -ForegroundColor White
}
else {
    Write-Host "ℹ️  控制台日志可能已经启用，或配置格式不同" -ForegroundColor Yellow
    Write-Host "   请手动检查配置文件中的 [Logging.Console] 部分" -ForegroundColor White
}

Write-Host ""
Write-Host "📋 接下来的步骤:" -ForegroundColor Cyan
Write-Host "  1. 启动游戏"
Write-Host "  2. 查看弹出的黑色控制台窗口"
Write-Host "  3. 寻找包含 'DepersonalizationUnlock' 的日志行"
Write-Host "  4. 如果没有相关日志，插件可能未正确加载"

pause