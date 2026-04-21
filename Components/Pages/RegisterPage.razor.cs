using System;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Components;
using MudBlazor;
using HealthandLife_App.Models;
using HealthandLife_App.Validators;

namespace HealthandLife_App.Components.Pages
{
    public partial class RegisterPage : ComponentBase
    {
        private MudForm form;
        private User newUser = new();
        private UserValidator userValidator = new();

        private async Task RegisterUser() {
            await form.ValidateAsync();

            if (!form.IsValid) {
                Snackbar.Add("¡Oh No!, por favor corrige los errores visuales del formulario.", Severity.Warning);
                return;
            }

            try {
                await DB.RegisterUserAsync(newUser);
                LoggerService.newLog($"[NEW USER REQUEST STATUS] - Nueva cuenta creada con el usuario: {newUser.UserName}");
                Snackbar.Add($"¡Cuenta Creada Exitosamente! Ya puedes iniciar sesión.", Severity.Success);

                await Task.Delay(1500);
                NM.NavigateTo("/");
            } catch (Exception ex) {
                Console.WriteLine($"Error al registrar al Usuario: {newUser} con nombre {newUser.UserName}. Codigo de Error: {ex.ToString()}");
                LoggerService.newLog($"[NEW USER REQUEST STATUS] - Error al registrar: {ex.Message}");
                Snackbar.Add($"Error al registrar al Usuario: {newUser.UserName}. Codigo de Error: {ex.Message}", Severity.Error);
            }
        }
    }
}
