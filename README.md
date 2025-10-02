# DepersonalizationUnlock - 人格解体角色卡限制解除插件

> 一个现代化的BepInEx插件，用于解除《人格解体》游戏中角色卡的重复使用限制

[![GitHub release](https://img.shields.io/github/release/yourusername/DepersonalizationUnlock.svg)](https://github.com/yourusername/DepersonalizationUnlock/releases)
[![GitHub license](https://img.shields.io/github/license/yourusername/DepersonalizationUnlock.svg)](https://github.com/yourusername/DepersonalizationUnlock/blob/main/LICENSE)
[![Steam Workshop](https://img.shields.io/badge/Steam-Workshop-blue)](https://steamcommunity.com/sharedfiles/filedetails/?id=YOUR_WORKSHOP_ID)

## 🎯 功能特性

- **解除角色卡使用限制** - 允许同一角色卡重复用于不同模组
- **移除模组完成限制** - 可以重复体验同一模组内容  
- **扩展角色特质上限** - 突破角色特质数量限制
- **启用回收站角色** - 允许使用回收站中的角色卡
- **现代化架构** - 基于最新BepInEx框架和HarmonyX

## 📋 系统要求

- **游戏**: 人格解体 (Depersonalization) - Steam版本
- **依赖**: BepInEx 5.4.17+ (通过Steam创意工坊安装)
- **平台**: Windows (64位)
- **Unity版本**: 6.0+ (自动兼容)

## 🚀 快速安装

### 方法1: Steam创意工坊 (推荐)
1. 订阅 [BepInEx插件支持](https://steamcommunity.com/sharedfiles/filedetails/?id=2925170762)
2. 订阅 [DepersonalizationUnlock插件](https://steamcommunity.com/sharedfiles/filedetails/?id=YOUR_WORKSHOP_ID)
3. 启动游戏即可使用

### 方法2: 手动安装
1. 确保已安装BepInEx框架
2. 下载 [最新版本](https://github.com/yourusername/DepersonalizationUnlock/releases)
3. 将 `DepersonalizationUnlock.dll` 复制到 `BepInEx/plugins/` 目录
4. 启动游戏

## 📖 详细说明

### 功能原理
插件通过Harmony框架在运行时修改游戏的限制检查逻辑：

- `HallWorld.LibRoleInModuleCheck` - 绕过"角色已在模组中使用"检查
- `HallWorld.RoleFinishModuleCheck` - 绕过"角色已完成模组"检查  
- `RoleData.IsTraitOverLimit` - 移除角色特质数量上限
- `HallWorld.RecyclebinLibRoleCheck` - 允许使用回收站角色

### 安全性
- ✅ **非破坏性** - 仅修改运行时逻辑，不改变存档文件
- ✅ **可逆操作** - 移除插件即可恢复原始游戏行为
- ✅ **内存安全** - 使用成熟的Harmony框架，避免内存错误

### 兼容性
- 支持所有游戏版本（基于动态类型查找）
- 与其他BepInEx插件兼容
- 自动适配Unity引擎更新

## 🔧 开发者信息

### 构建环境
```bash
# 克隆仓库
git clone https://github.com/yourusername/DepersonalizationUnlock.git
cd DepersonalizationUnlock

# 构建插件
dotnet build --configuration Release

# 输出位置
# bin/Release/netstandard2.1/DepersonalizationUnlock.dll
```

### 技术架构
- **目标框架**: .NET Standard 2.1
- **依赖**: BepInEx.Core 5.4.21, HarmonyX 2.10.2
- **代码注入**: Harmony Postfix补丁
- **类型安全**: 运行时动态类型解析

## 🐛 故障排除

### 插件未生效
1. 检查BepInEx控制台是否显示插件加载信息
2. 确认 `BepInEx/config/BepInEx.cfg` 中启用了控制台日志
3. 查看 `BepInEx/LogOutput.log` 获取详细错误信息

### 常见问题
- **找不到类型错误** - 游戏版本可能不兼容，请报告Issue
- **方法未找到错误** - 需要更新插件以适配新版本游戏
- **与其他MOD冲突** - 尝试禁用其他插件逐一排查

## ⚠️ 重要提醒

1. **备份存档** - 使用前请备份游戏存档以防万一
2. **游戏平衡** - 此插件会显著降低游戏难度
3. **成就影响** - 可能影响某些成就的解锁逻辑
4. **版权声明** - 仅供学习研究，请遵守游戏使用条款

## 📝 更新日志

### v1.0.0 (2025-10-02)
- 🎉 初始版本发布
- ✅ 支持角色卡重复使用解锁
- ✅ 支持模组重复游玩
- ✅ 支持特质数量限制移除
- ✅ 支持回收站角色启用
- ✅ 完整的Unity 6.0兼容性

## 🤝 贡献

欢迎提交Issue和Pull Request！

1. Fork本仓库
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 🙏 致谢

- [BepInEx](https://github.com/BepInEx/BepInEx) - .NET插件框架
- [Harmony](https://github.com/pardeike/Harmony) - 运行时代码修改库
- [人格解体](https://store.steampowered.com/app/1477070) 游戏开发团队

---

⭐ 如果这个项目对你有帮助，请给一个星标！