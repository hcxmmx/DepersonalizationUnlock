# 开发者构建指南

## 环境要求
- .NET SDK 6.0 或更高版本
- Visual Studio Code 或 Visual Studio

## 构建步骤

### 1. 获取游戏程序集
将游戏的 `Assembly-CSharp.dll` 文件复制到 `lib/` 目录：
```
游戏安装目录\人格解体_Data\Managed\Assembly-CSharp.dll
→ 
lib\Assembly-CSharp.dll
```

### 2. 启用游戏程序集引用
编辑 `DepersonalizationUnlock.csproj`，取消注释以下部分：
```xml
<ItemGroup>
  <Reference Include="Assembly-CSharp">
    <HintPath>lib\Assembly-CSharp.dll</HintPath>
    <Private>false</Private>
  </Reference>
</ItemGroup>
```

### 3. 构建插件
```bash
# 恢复依赖包
dotnet restore

# 构建Release版本
dotnet build --configuration Release
```

### 4. 测试插件
1. 将生成的 `bin\Release\netstandard2.1\DepersonalizationUnlock.dll` 复制到游戏的 BepInEx 插件目录
2. 启动游戏测试功能

## 项目结构
```
DepersonalizationUnlock/
├── src/                           # 源代码
│   ├── DepersonalizationUnlockPlugin.cs  # 主插件类
│   └── CharacterCardPatches.cs           # Harmony补丁
├── lib/                           # 依赖库 (开发时需要)
│   └── Assembly-CSharp.dll        # 游戏程序集 (用户需自行添加)
├── build/                         # 构建输出
│   └── DepersonalizationUnlock.dll # 最终插件文件
├── DepersonalizationUnlock.csproj  # 项目配置
└── README.md                      # 项目说明
```

## 调试技巧
1. 使用 `dotnet build --configuration Debug` 构建调试版本
2. 启用 BepInEx 控制台查看实时日志
3. 检查 `BepInEx\LogOutput.log` 获取详细错误信息