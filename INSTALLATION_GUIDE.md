# 🎉 DepersonalizationUnlock 插件重新实现完成！

## 📊 项目概况

我们成功地重新实现了"人格解体"游戏的角色卡重复使用限制解除插件！

### 🔍 原插件分析结果
- **原插件名称**: DepersonalizationBgmHelper
- **文件大小**: 5,632 字节
- **主要类**: `DepersonalizationRoleUnlock.HallWorldPath`
- **依赖**: BepInEx 5.4.17.0, Harmony 2.5.5.0

### 🆕 新插件特性
- **新插件名称**: DepersonalizationUnlock
- **文件大小**: 12,288 字节
- **目标框架**: .NET Standard 2.1
- **依赖**: BepInEx 5.4.21, HarmonyX 2.10.2

## 🎯 实现的功能补丁

基于游戏代码分析，我们实现了以下Harmony补丁：

### 1. **HallWorld.LibRoleInModuleCheck** 
- 移除角色在模组中的使用限制
- 总是返回`false`，表示角色没有被使用过

### 2. **HallWorld.RoleFinishModuleCheck**
- 移除角色完成模组的限制
- 允许重复游玩同一模组

### 3. **RoleData.IsTraitOverLimit**
- 移除角色特质数量限制
- 允许更灵活的角色配置

### 4. **HallWorld.RecyclebinLibRoleCheck**
- 允许使用回收站中的角色
- 扩展可用角色范围

## 📦 安装指南

### 步骤 1: 找到正确的BepInEx安装位置

**重要！** BepInEx通常通过Steam创意工坊安装，实际位置在：

**创意工坊BepInEx位置**：
```
D:\youxi\steamapps\workshop\content\1477070\2925170762\BepInEx\
├── plugins/     ← 插件安装位置 (在这里！)
├── core/
└── config/
```

**或者游戏根目录** (如果是手动安装的BepInEx)：
```
游戏目录/
├── BepInEx/
│   ├── plugins/     ← 插件安装位置
│   ├── core/
│   └── config/
└── winhttp.dll
```

### 步骤 2: 安装插件到正确位置
1. 复制 `bin\Release\netstandard2.1\DepersonalizationUnlock.dll`
2. 粘贴到以下位置之一：
   - **创意工坊**: `D:\youxi\steamapps\workshop\content\1477070\2925170762\BepInEx\plugins\`
   - **或游戏目录**: `游戏目录\BepInEx\plugins\`

### 步骤 3: 启用BepInEx控制台日志

**重要：首先需要启用控制台才能看到日志！**

根据你的BepInEx安装位置，编辑配置文件：

**创意工坊BepInEx**：
1. 打开：`D:\youxi\steamapps\workshop\content\1477070\2925170762\BepInEx\config\BepInEx.cfg`

**或游戏目录BepInEx**：
1. 打开：`游戏目录\BepInEx\config\BepInEx.cfg`

**修改配置**：
2. 找到 `[Logging.Console]` 部分
3. 将 `Enabled = false` 改为 `Enabled = true`
4. 保存文件

### 步骤 4: 启动游戏并检查日志
启动游戏，应该会弹出一个黑色控制台窗口。在控制台中查找：
```
[Info   : DepersonalizationUnlock] Plugin DepersonalizationUnlock is loaded!
[Info   : DepersonalizationUnlock] Harmony patches applied successfully!
```

**如果没有控制台窗口**，检查日志文件：
- 打开：`游戏目录\BepInEx\LogOutput.log`
- 搜索：`DepersonalizationUnlock` 或 `Harmony`

### 步骤 5: 测试功能
尝试重复使用同一个角色卡进行模组游玩，应该不再受到限制。

## 🚨 故障排除

### 如果插件没有生效：

1. **检查BepInEx是否正确安装**
   ```
   游戏目录/
   ├── BepInEx/           ← 必须存在
   ├── winhttp.dll        ← 必须存在
   └── [游戏exe文件]
   ```

2. **运行诊断脚本**
   将 `BepInEx_Diagnostic.ps1` 复制到游戏目录，右键"用PowerShell运行"

3. **常见错误及解决方法**：
   
   **错误**: 控制台显示 "Could not load assembly"
   - **解决**: 确保游戏的 `Assembly-CSharp.dll` 版本匹配
   
   **错误**: 没有找到 `HallWorld` 类
   - **解决**: 游戏可能更新了，需要重新分析游戏代码
   
   **错误**: "Method not found" 或 "Type not found"
   - **解决**: 游戏版本不匹配，需要更新补丁代码

4. **获取详细错误信息**：
   ```
   启动参数添加: --enable-console
   或查看: BepInEx\LogOutput.log
   ```

## 🔧 开发环境

如果你需要修改或重新编译插件：

```bash
# 构建Release版本
dotnet build --configuration Release

# 构建Debug版本（包含更多日志）
dotnet build --configuration Debug
```

## 📝 技术细节

### Harmony补丁工作原理
- **Prefix**: 在原方法执行前拦截
- **Postfix**: 在原方法执行后修改返回值
- **Transpiler**: 直接修改IL代码（高级用法）

### 日志记录
插件会在BepInEx控制台中记录所有成功应用的补丁：

**正常加载时的日志**：
```
[Message:   BepInEx] BepInEx 5.4.21.0 - 人格解体 (10/2/2025 8:50:00 PM)
[Info   :   BepInEx] Running under Unity v2022.3.10f1
[Info   :   BepInEx] CLR runtime version: 4.0.30319.42000
[Info   :   BepInEx] Supported runtime version: 4.0.30319
[Info   :   BepInEx] Using downloaded Unity runtime libraries
[Info   : DepersonalizationUnlock] Plugin DepersonalizationUnlock is loaded!
[Info   : DepersonalizationUnlock] Harmony patches applied successfully!
[Info   : DepersonalizationUnlock] Patched HallWorld.LibRoleInModuleCheck: Removed role usage limitation
```

**如果出现错误**，会显示类似：
```
[Error  :   BepInEx] Failed to run preloader!
[Error  : DepersonalizationUnlock] Could not load type 'HallWorld' from assembly 'Assembly-CSharp'
```

## ⚠️ 注意事项

1. **备份存档**: 使用MOD前请备份游戏存档
2. **游戏更新**: 游戏更新可能导致补丁失效，需要重新分析
3. **MOD兼容性**: 注意与其他MOD的兼容性问题
4. **版权合规**: 请遵守游戏的使用条款

## 🚀 未来改进

如果插件需要进一步改进：
1. 添加配置文件支持
2. 实现更细粒度的限制控制
3. 添加GUI配置界面
4. 支持更多游戏版本

---

**恭喜！你现在拥有了一个完全重新实现的、现代化的角色卡限制解除插件！**