using System.Threading.Tasks;
using Volo.Abp.DependencyInjection;

namespace venteImmoApp.Data;

/* This is used if database provider does't define
 * IventeImmoAppDbSchemaMigrator implementation.
 */
public class NullventeImmoAppDbSchemaMigrator : IventeImmoAppDbSchemaMigrator, ITransientDependency
{
    public Task MigrateAsync()
    {
        return Task.CompletedTask;
    }
}
