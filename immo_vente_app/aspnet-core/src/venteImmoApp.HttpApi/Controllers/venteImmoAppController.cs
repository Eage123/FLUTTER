using venteImmoApp.Localization;
using Volo.Abp.AspNetCore.Mvc;

namespace venteImmoApp.Controllers;

/* Inherit your controllers from this class.
 */
public abstract class venteImmoAppController : AbpControllerBase
{
    protected venteImmoAppController()
    {
        LocalizationResource = typeof(venteImmoAppResource);
    }
}
