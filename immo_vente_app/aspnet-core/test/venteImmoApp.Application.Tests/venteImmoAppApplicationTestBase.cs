using Volo.Abp.Modularity;

namespace venteImmoApp;

public abstract class venteImmoAppApplicationTestBase<TStartupModule> : venteImmoAppTestBase<TStartupModule>
    where TStartupModule : IAbpModule
{

}
