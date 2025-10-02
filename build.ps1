# 构建脚本 - 创建Release版本

Write-Host "🔨 构建DepersonalizationUnlock插件..." -ForegroundColor Cyan

# 清理之前的构建
if (Test-Path "bin") {
    Remove-Item "bin" -Recurse -Force
}
if (Test-Path "obj") {
    Remove-Item "obj" -Recurse -Force  
}

Write-Host "🧹 已清理旧的构建文件" -ForegroundColor Green

# 构建Release版本
Write-Host "⚙️ 正在构建Release版本..." -ForegroundColor Yellow
dotnet build --configuration Release

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ 构建成功!" -ForegroundColor Green
    
    # 确保build目录存在
    if (-not (Test-Path "build")) {
        New-Item -ItemType Directory -Path "build"
    }
    
    # 复制插件文件
    $sourceDll = "bin\Release\netstandard2.1\DepersonalizationUnlock.dll"
    if (Test-Path $sourceDll) {
        Copy-Item $sourceDll "build\DepersonalizationUnlock.dll" -Force
        
        $fileInfo = Get-Item "build\DepersonalizationUnlock.dll"
        Write-Host "📦 插件已复制到: build\DepersonalizationUnlock.dll" -ForegroundColor Green
        Write-Host "📏 文件大小: $($fileInfo.Length) 字节" -ForegroundColor Green
        Write-Host "🕐 修改时间: $($fileInfo.LastWriteTime)" -ForegroundColor Green
    } else {
        Write-Host "❌ 找不到构建的插件文件" -ForegroundColor Red
    }
} else {
    Write-Host "❌ 构建失败!" -ForegroundColor Red
}

Write-Host "`n📋 文件结构:" -ForegroundColor Cyan
if (Test-Path "build") {
    Get-ChildItem "build" | ForEach-Object {
        Write-Host "  📄 build\$($_.Name)" -ForegroundColor White
    }
}

pause