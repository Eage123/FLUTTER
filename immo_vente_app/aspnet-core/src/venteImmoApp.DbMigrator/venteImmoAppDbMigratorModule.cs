using venteImmoApp.EntityFrameworkCore;
using Volo.Abp.Autofac;
using Volo.Abp.Modularity;

namespace venteImmoApp.DbMigrator;

[DependsOn(
    typeof(AbpAutofacModule),
    typeof(venteImmoAppEntityFrameworkCoreModule),
    typeof(venteImmoAppApplicationContractsModule)
    )]
public class venteImmoAppDbMigratorModule : AbpModule
{
}
