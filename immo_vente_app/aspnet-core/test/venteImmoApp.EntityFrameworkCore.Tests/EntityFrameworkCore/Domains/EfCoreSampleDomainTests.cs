using venteImmoApp.Samples;
using Xunit;

namespace venteImmoApp.EntityFrameworkCore.Domains;

[Collection(venteImmoAppTestConsts.CollectionDefinitionName)]
public class EfCoreSampleDomainTests : SampleDomainTests<venteImmoAppEntityFrameworkCoreTestModule>
{

}
