# BepInEx 插件诊断脚本
# 支持创意工坊和游戏目录两种安装方式

param(
    [string]$WorkshopPath = "D:\youxi\steamapps\workshop\content\1477070\2925170762"
)

Write-Host "🔍 BepInEx 插件诊断工具" -ForegroundColor Cyan

# 检查创意工坊BepInEx
$workshopBepinex = Join-Path $WorkshopPath "BepInEx"
$workshopExists = Test-Path $workshopBepinex

# 检查游戏目录BepInEx
$gameBepinex = "BepInEx"
$gameExists = Test-Path $gameBepinex

Write-Host "`n📋 检查BepInEx安装位置..." -ForegroundColor Green
Write-Host "创意工坊BepInEx: $(if($workshopExists){"✅ 存在 ($workshopBepinex)"}else{"❌ 不存在"})"
Write-Host "游戏目录BepInEx: $(if($gameExists){"✅ 存在"}else{"❌ 不存在"})"

# 确定使用哪个BepInEx
$bepinexPath = ""
if ($workshopExists) {
    $bepinexPath = $workshopBepinex
    Write-Host "✅ 使用创意工坊BepInEx: $bepinexPath" -ForegroundColor Green
} elseif ($gameExists) {
    $bepinexPath = $gameBepinex
    Write-Host "✅ 使用游戏目录BepInEx" -ForegroundColor Green
} else {
    Write-Host "❌ 未找到BepInEx安装！" -ForegroundColor Red
    return
}

$pluginsExists = Test-Path (Join-Path $bepinexPath "plugins")

Write-Host "BepInEx文件夹: $(if($bepinexExists){"✅ 存在"}else{"❌ 不存在"})"
Write-Host "winhttp.dll: $(if($winhttpExists){"✅ 存在"}else{"❌ 不存在"})"
Write-Host "plugins文件夹: $(if($pluginsExists){"✅ 存在"}else{"❌ 不存在"})"

if (-not $bepinexExists) {
    Write-Host "❌ BepInEx未正确安装！请先安装BepInEx框架。" -ForegroundColor Red
    return
}

# 检查插件文件
Write-Host "`n🔌 检查插件文件..." -ForegroundColor Green

$pluginPath = Join-Path $bepinexPath "plugins\DepersonalizationUnlock.dll"
$pluginExists = Test-Path $pluginPath

Write-Host "DepersonalizationUnlock.dll: $(if($pluginExists){"✅ 存在"}else{"❌ 不存在"})"

if ($pluginExists) {
    $pluginInfo = Get-Item $pluginPath
    Write-Host "  文件大小: $($pluginInfo.Length) 字节"
    Write-Host "  修改时间: $($pluginInfo.LastWriteTime)"
}

# 检查BepInEx配置
Write-Host "`n⚙️ 检查BepInEx配置..." -ForegroundColor Green

$configPath = Join-Path $bepinexPath "config\BepInEx.cfg"
$configExists = Test-Path $configPath

Write-Host "BepInEx.cfg: $(if($configExists){"✅ 存在"}else{"❌ 不存在"})"

if ($configExists) {
    $configContent = Get-Content $configPath -Raw
    $consoleEnabled = $configContent -match "(?m)^\s*Enabled\s*=\s*true" -and $configContent -match "\[Logging\.Console\]"
    Write-Host "控制台日志: $(if($consoleEnabled){"✅ 已启用"}else{"❌ 未启用"})"
    
    if (-not $consoleEnabled) {
        Write-Host "💡 提示: 需要启用控制台日志来查看插件输出" -ForegroundColor Yellow
    }
}

# 检查最新日志
Write-Host "`n📄 检查最新日志..." -ForegroundColor Green

$logPath = Join-Path $bepinexPath "LogOutput.log"
$logExists = Test-Path $logPath

Write-Host "LogOutput.log: $(if($logExists){"✅ 存在"}else{"❌ 不存在"})"

if ($logExists) {
    $logInfo = Get-Item $logPath
    Write-Host "  文件大小: $($logInfo.Length) 字节"
    Write-Host "  最后修改: $($logInfo.LastWriteTime)"
    
    # 搜索插件相关日志
    Write-Host "`n🔍 搜索插件相关日志..."
    $logContent = Get-Content $logPath -Tail 200 | Where-Object { $_ -match "DepersonalizationUnlock|Harmony.*patch" }
    
    if ($logContent.Count -gt 0) {
        Write-Host "✅ 找到相关日志条目:" -ForegroundColor Green
        $logContent | ForEach-Object { 
            Write-Host "  $_" -ForegroundColor White
        }
    } else {
        Write-Host "❌ 未找到插件相关日志" -ForegroundColor Red
        Write-Host "💡 可能的原因:" -ForegroundColor Yellow
        Write-Host "  - 插件未被加载"
        Write-Host "  - 插件加载失败"
        Write-Host "  - 游戏版本不兼容"
        Write-Host "  - 依赖文件缺失"
    }
}

Write-Host "`n📋 建议检查步骤:" -ForegroundColor Cyan
Write-Host "1. 确保游戏启动时显示BepInEx控制台窗口"
Write-Host "2. 查看控制台中是否有红色错误信息"
Write-Host "3. 检查LogOutput.log文件中的详细错误"
Write-Host "4. 确认游戏版本与插件兼容"

Write-Host "`n🚀 如需启用控制台日志，请编辑 BepInEx\config\BepInEx.cfg" -ForegroundColor Green
Write-Host "   将 [Logging.Console] 部分的 Enabled = false 改为 Enabled = true" -ForegroundColor Yellow