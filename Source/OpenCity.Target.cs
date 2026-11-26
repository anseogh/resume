using UnrealBuildTool;

public class OpenCityTarget : TargetRules
{
	public OpenCityTarget(TargetInfo Target) : base(Target)
	{
		Type = TargetType.Game;
		// Installed UE 5.8 refuses to compile a target that is not exactly V7,
		// which leaves Binaries empty and the editor reports the game module as missing.
		DefaultBuildSettings = BuildSettingsVersion.V7;
		IncludeOrderVersion = EngineIncludeOrderVersion.Unreal5_8;
		ExtraModuleNames.Add("OpenCity");
	}
}
