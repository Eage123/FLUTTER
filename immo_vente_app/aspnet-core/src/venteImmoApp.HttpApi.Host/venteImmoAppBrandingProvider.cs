using Microsoft.Extensions.Localization;
using venteImmoApp.Localization;
using Volo.Abp.DependencyInjection;
using Volo.Abp.Ui.Branding;

namespace venteImmoApp;

[Dependency(ReplaceServices = true)]
public class venteImmoAppBrandingProvider : DefaultBrandingProvider
{
    private IStringLocalizer<venteImmoAppResource> _localizer;

    public venteImmoAppBrandingProvider(IStringLocalizer<venteImmoAppResource> localizer)
    {
        _localizer = localizer;
    }

    public override string AppName => _localizer["AppName"];
}
