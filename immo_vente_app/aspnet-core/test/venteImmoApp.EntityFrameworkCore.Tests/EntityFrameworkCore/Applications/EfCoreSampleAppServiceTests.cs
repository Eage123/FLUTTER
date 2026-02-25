using venteImmoApp.Samples;
using Xunit;

namespace venteImmoApp.EntityFrameworkCore.Applications;

[Collection(venteImmoAppTestConsts.CollectionDefinitionName)]
public class EfCoreSampleAppServiceTests : SampleAppServiceTests<venteImmoAppEntityFrameworkCoreTestModule>
{

}
