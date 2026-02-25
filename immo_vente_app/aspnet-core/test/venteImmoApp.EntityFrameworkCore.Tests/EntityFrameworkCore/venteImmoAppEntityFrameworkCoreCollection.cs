using Xunit;

namespace venteImmoApp.EntityFrameworkCore;

[CollectionDefinition(venteImmoAppTestConsts.CollectionDefinitionName)]
public class venteImmoAppEntityFrameworkCoreCollection : ICollectionFixture<venteImmoAppEntityFrameworkCoreFixture>
{

}
