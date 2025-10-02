using BepInEx;
using HarmonyLib;
using UnityEngine;

namespace DepersonalizationUnlock
{
    [BepInPlugin(PluginGUID, PluginName, PluginVersion)]
    public class DepersonalizationUnlockPlugin : BaseUnityPlugin
    {
        public const string PluginGUID = "com.yourname.depersonalizationunlock";
        public const string PluginName = "DepersonalizationUnlock";
        public const string PluginVersion = "1.0.0";

        private static DepersonalizationUnlockPlugin Instance;
        private Harmony harmony;

        void Awake()
        {
            Instance = this;
            Logger.LogInfo($"Plugin {PluginName} is loaded!");
            
            // 初始化 Harmony
            harmony = new Harmony(PluginGUID);
            harmony.PatchAll();
            
            Logger.LogInfo("Harmony patches applied successfully!");
        }

        void OnDestroy()
        {
            harmony?.UnpatchSelf();
        }

        public static void LogInfo(string message)
        {
            Instance?.Logger.LogInfo(message);
        }

        public static void LogWarning(string message)
        {
            Instance?.Logger.LogWarning(message);
        }

        public static void LogError(string message)
        {
            Instance?.Logger.LogError(message);
        }
    }
}