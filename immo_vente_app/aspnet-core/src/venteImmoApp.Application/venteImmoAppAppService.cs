using System;
using System.Collections.Generic;
using System.Text;
using venteImmoApp.Localization;
using Volo.Abp.Application.Services;

namespace venteImmoApp;

/* Inherit your application services from this class.
 */
public abstract class venteImmoAppAppService : ApplicationService
{
    protected venteImmoAppAppService()
    {
        LocalizationResource = typeof(venteImmoAppResource);
    }
}
