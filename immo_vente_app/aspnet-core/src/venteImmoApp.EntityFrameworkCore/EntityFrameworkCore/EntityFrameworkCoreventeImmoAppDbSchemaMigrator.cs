using System;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using venteImmoApp.Data;
using Volo.Abp.DependencyInjection;

namespace venteImmoApp.EntityFrameworkCore;

public class EntityFrameworkCoreventeImmoAppDbSchemaMigrator
    : IventeImmoAppDbSchemaMigrator, ITransientDependency
{
    private readonly IServiceProvider _serviceProvider;

    public EntityFrameworkCoreventeImmoAppDbSchemaMigrator(
        IServiceProvider serviceProvider)
    {
        _serviceProvider = serviceProvider;
    }

    public async Task MigrateAsync()
    {
        /* We intentionally resolve the venteImmoAppDbContext
         * from IServiceProvider (instead of directly injecting it)
         * to properly get the connection string of the current tenant in the
         * current scope.
         */

        await _serviceProvider
            .GetRequiredService<venteImmoAppDbContext>()
            .Database
            .MigrateAsync();
    }
}
