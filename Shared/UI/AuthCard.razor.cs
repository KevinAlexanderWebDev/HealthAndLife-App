using Microsoft.AspNetCore.Components;

namespace HealthandLife_App.Shared.UI
{
    public partial class AuthCard : ComponentBase
    {
        [Parameter]
        public RenderFragment ChildContent { get; set; }
    }
}
