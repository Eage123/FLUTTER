using Volo.Abp.Modularity;

namespace venteImmoApp;

[DependsOn(
    typeof(venteImmoAppApplicationModule),
    typeof(venteImmoAppDomainTestModule)
)]
public class venteImmoAppApplicationTestModule : AbpModule
{

}
