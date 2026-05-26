using System.Threading.Tasks;
using Microsoft.AspNetCore.Components;
using MudBlazor;
using HealthandLife_App.Models;
using HealthandLife_App.Validators;

namespace HealthandLife_App.Components.Pages
{
    public partial class LoginPage : ComponentBase
    {
        private MudForm form = default!;
        private LoginRequest loginRequest = new();
        private LoginValidator loginValidator = new();

        private async Task HandleLogin() {
            await form.ValidateAsync();
            
            if (!form.IsValid) {
                Snackbar.Add("¡Oh No!, corrige los errores antes de continuar.", Severity.Warning);
                return;
            }

            var user = await DB.LoginUserAsync(loginRequest.UserName, loginRequest.Password);

            if (user != null) {
                AuthService.Login(user);
                Snackbar.Add($"Hola de Nuevo {user.Name}", Severity.Success);
                NavigationManager.NavigateTo("/dashboard");
            } else {
                Snackbar.Add($"Error, el usuario {loginRequest.UserName} no existe o tu contraseña es incorrecta.", Severity.Error);
            }
        }
    }
}

/*<MudNumericField @bind-Value="p1" Label="Pliegue 1(mm)" Variant="Variant.Text" />
<MudNumericField @bind-Value="p2" Label="Pliegue 2(mm)" Variant="Variant.Text" />
<MudNumericField @bind-Value="p3" Label="Pliegue 3(mm)" Variant="Variant.Text" />
<MudButton OnClick="AdvanceFatCalcule" Variant="Variant.Outlined" Color="Color.Secondary" FullWidth="true" Class="mt-2">
    Aplicar Pliegues
</MudButton>

<MudButton Variant="Variant.Filled" Color="Color.Primary" FullWidth="true" Class="mt-6" OnClick="RegisterSave">
    Guardar Resultados
</MudButton>*/
