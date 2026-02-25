using Volo.Abp.Settings;

namespace venteImmoApp.Settings;

public class venteImmoAppSettingDefinitionProvider : SettingDefinitionProvider
{
    public override void Define(ISettingDefinitionContext context)
    {
        //Define your own settings here. Example:
        //context.Add(new SettingDefinition(venteImmoAppSettings.MySetting1));
    }
}
