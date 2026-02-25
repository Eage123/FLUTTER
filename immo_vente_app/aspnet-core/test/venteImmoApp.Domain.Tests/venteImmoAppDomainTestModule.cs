using Volo.Abp.Modularity;

namespace venteImmoApp;

[DependsOn(
    typeof(venteImmoAppDomainModule),
    typeof(venteImmoAppTestBaseModule)
)]
public class venteImmoAppDomainTestModule : AbpModule
{

}
