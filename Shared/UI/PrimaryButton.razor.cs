using Microsoft.AspNetCore.Components;
using Microsoft.AspNetCore.Components.Web;

namespace HealthandLife_App.Shared.UI
{
    public partial class PrimaryButton : ComponentBase
    {
        [Parameter]
        public string Text { get; set; }

        [Parameter]
        public EventCallback<MouseEventArgs> OnClick { get; set; }

        [Parameter]
        public string Class { get; set; }
    }
}
