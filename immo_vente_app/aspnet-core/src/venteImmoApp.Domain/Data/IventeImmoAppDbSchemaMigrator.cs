using System.Threading.Tasks;

namespace venteImmoApp.Data;

public interface IventeImmoAppDbSchemaMigrator
{
    Task MigrateAsync();
}
