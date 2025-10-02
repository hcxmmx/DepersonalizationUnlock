using HarmonyLib;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;

namespace DepersonalizationUnlock
{
    /// <summary>
    /// 用于移除角色卡重复使用限制的补丁类
    /// 基于游戏分析，主要针对 HallWorld 和 RoleData 类的限制检查方法
    /// </summary>
    public static class CharacterCardPatches
    {
        /// <summary>
        /// 补丁 HallWorld.LibRoleInModuleCheck 方法
        /// 这个方法似乎检查角色是否已经在模组中使用过
        /// </summary>
        [HarmonyPatch]
        public static class HallWorldLibRoleInModuleCheckPatch
        {
            static bool Prepare()
            {
                var hallWorldType = AccessTools.TypeByName("HallWorld");
                var method = AccessTools.Method(hallWorldType, "LibRoleInModuleCheck");
                bool exists = hallWorldType != null && method != null;
                
                DepersonalizationUnlockPlugin.LogInfo($"检查 HallWorld.LibRoleInModuleCheck: 类={hallWorldType != null}, 方法={method != null}");
                
                return exists;
            }

            static MethodBase TargetMethod()
            {
                var hallWorldType = AccessTools.TypeByName("HallWorld");
                return AccessTools.Method(hallWorldType, "LibRoleInModuleCheck");
            }

            [HarmonyPostfix]
            public static void Postfix(ref bool __result)
            {
                // 总是返回 false，表示角色没有在模组中使用过
                if (__result)
                {
                    __result = false;
                    LogPatchInfo("HallWorld.LibRoleInModuleCheck", "Removed role usage limitation");
                }
            }
        }

        /// <summary>
        /// 补丁 HallWorld.RoleFinishModuleCheck 方法
        /// 这个方法可能检查角色是否已经完成了某个模组
        /// </summary>
        [HarmonyPatch]
        public static class HallWorldRoleFinishModuleCheckPatch
        {
            static bool Prepare()
            {
                var hallWorldType = AccessTools.TypeByName("HallWorld");
                if (hallWorldType == null)
                {
                    DepersonalizationUnlockPlugin.LogInfo($"检查 HallWorld.RoleFinishModuleCheck: 类=False");
                    return false;
                }

                // 获取所有同名方法
                var methods = AccessTools.GetDeclaredMethods(hallWorldType)
                    .Where(m => m.Name == "RoleFinishModuleCheck")
                    .ToArray();
                
                DepersonalizationUnlockPlugin.LogInfo($"检查 HallWorld.RoleFinishModuleCheck: 类=True, 找到{methods.Length}个重载方法");
                
                // 记录所有重载的参数信息
                for (int i = 0; i < methods.Length; i++)
                {
                    var paramTypes = methods[i].GetParameters().Select(p => p.ParameterType.Name);
                    DepersonalizationUnlockPlugin.LogInfo($"  重载{i}: ({string.Join(", ", paramTypes)}) -> {methods[i].ReturnType.Name}");
                }
                
                return methods.Length > 0;
            }

            static IEnumerable<MethodBase> TargetMethods()
            {
                var hallWorldType = AccessTools.TypeByName("HallWorld");
                return AccessTools.GetDeclaredMethods(hallWorldType)
                    .Where(m => m.Name == "RoleFinishModuleCheck" && m.ReturnType == typeof(bool));
            }

            [HarmonyPostfix]
            public static void Postfix(ref bool __result, MethodBase __originalMethod)
            {
                // 总是返回 false，表示角色没有完成模组
                if (__result)
                {
                    __result = false;
                    var paramTypes = __originalMethod.GetParameters().Select(p => p.ParameterType.Name);
                    LogPatchInfo($"HallWorld.RoleFinishModuleCheck({string.Join(", ", paramTypes)})", "Removed role finish module limitation");
                }
            }
        }

        /// <summary>
        /// 补丁 RoleData.IsTraitOverLimit 属性
        /// 移除角色特质数量限制
        /// </summary>
        [HarmonyPatch]
        public static class RoleDataIsTraitOverLimitPatch
        {
            static bool Prepare()
            {
                var roleDataType = AccessTools.TypeByName("RoleData");
                var method = AccessTools.Method(roleDataType, "get_IsTraitOverLimit");
                bool exists = roleDataType != null && method != null;
                
                DepersonalizationUnlockPlugin.LogInfo($"检查 RoleData.get_IsTraitOverLimit: 类={roleDataType != null}, 方法={method != null}");
                
                return exists;
            }

            static MethodBase TargetMethod()
            {
                var roleDataType = AccessTools.TypeByName("RoleData");
                return AccessTools.Method(roleDataType, "get_IsTraitOverLimit");
            }

            [HarmonyPostfix]
            public static void Postfix(ref bool __result)
            {
                // 总是返回 false，表示特质没有超过限制
                if (__result)
                {
                    __result = false;
                    LogPatchInfo("RoleData.get_IsTraitOverLimit", "Removed trait over limit restriction");
                }
            }
        }

        /// <summary>
        /// 补丁 HallWorld.RecyclebinLibRoleCheck 方法
        /// 这可能是回收站中角色的检查
        /// </summary>
        [HarmonyPatch]
        public static class HallWorldRecyclebinLibRoleCheckPatch
        {
            static bool Prepare()
            {
                var hallWorldType = AccessTools.TypeByName("HallWorld");
                if (hallWorldType == null)
                {
                    DepersonalizationUnlockPlugin.LogInfo($"检查 HallWorld.RecyclebinLibRoleCheck: 类=False");
                    return false;
                }

                var methods = AccessTools.GetDeclaredMethods(hallWorldType)
                    .Where(m => m.Name == "RecyclebinLibRoleCheck")
                    .ToArray();
                
                DepersonalizationUnlockPlugin.LogInfo($"检查 HallWorld.RecyclebinLibRoleCheck: 类=True, 找到{methods.Length}个方法");
                
                return methods.Length > 0;
            }

            static MethodBase TargetMethod()
            {
                var hallWorldType = AccessTools.TypeByName("HallWorld");
                return AccessTools.GetDeclaredMethods(hallWorldType)
                    .FirstOrDefault(m => m.Name == "RecyclebinLibRoleCheck" && m.ReturnType == typeof(bool));
            }

            [HarmonyPostfix]
            public static void Postfix(ref bool __result)
            {
                // 允许使用回收站中的角色
                if (__result)
                {
                    __result = false;
                    LogPatchInfo("HallWorld.RecyclebinLibRoleCheck", "Removed recyclebin role limitation");
                }
            }
        }

        /// <summary>
        /// 日志记录方法
        /// </summary>
        private static void LogPatchInfo(string methodName, string action)
        {
            DepersonalizationUnlockPlugin.LogInfo($"Patched {methodName}: {action}");
        }
    }
}