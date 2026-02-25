using Volo.Abp.Modularity;

namespace venteImmoApp;

/* Inherit from this class for your domain layer tests. */
public abstract class venteImmoAppDomainTestBase<TStartupModule> : venteImmoAppTestBase<TStartupModule>
    where TStartupModule : IAbpModule
{

}
