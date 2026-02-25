using venteImmoApp.Localization;
using Volo.Abp.Authorization.Permissions;
using Volo.Abp.Localization;

namespace venteImmoApp.Permissions;

public class venteImmoAppPermissionDefinitionProvider : PermissionDefinitionProvider
{
    public override void Define(IPermissionDefinitionContext context)
    {
        var myGroup = context.AddGroup(venteImmoAppPermissions.GroupName);
        //Define your own permissions here. Example:
        //myGroup.AddPermission(venteImmoAppPermissions.MyPermission1, L("Permission:MyPermission1"));
    }

    private static LocalizableString L(string name)
    {
        return LocalizableString.Create<venteImmoAppResource>(name);
    }
}
