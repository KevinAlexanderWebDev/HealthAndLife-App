using System.Threading.Tasks;
using Microsoft.AspNetCore.Components;
using MudBlazor;
using HealthandLife_App.Models;
using HealthandLife_App.Enums;
using HealthandLife_App.Data;
using HealthandLife_App.Services;

namespace HealthandLife_App.Components.Pages
{
    public partial class Calculate : ComponentBase
    {
        private UserLog userModel = new();
        private double weight, height;
        private double p1, p2, p3;
        private int userAge;
        private string calculeFactor = string.Empty;
        private bool isMale = true;
        private PhysicGoal selectedGoal = PhysicGoal.Mantenimiento;
        private double calculeFat;

        [Inject] private DataService DataService { get; set; } = default!;
        [Inject] private AuthService AuthService { get; set; } = default!;
        [Inject] private ISnackbar Snackbar { get; set; } = default!;
        [Inject] private NavigationManager NavigationManager { get; set; } = default!;

        //Propiedades calculadas
        private double CurrentBMR => BM.CalculateBMR(weight, height, userAge, isMale);  //--> Manda parametros para calcular BMR
        private double Mainteinance => BM.CalculateMainteinceKcal(CurrentBMR);          //--> Parametros para Kcal de Mantenimiento
        private double KcalForFactor => BM.CalculeKcalForActivity(calculeFactor, CurrentBMR);//Calcula las kcal de acuerdo al factor de Actividad 
        private double FinalCalories => BM.FinalsKcalCalculate(KcalForFactor, selectedGoal);// Parametros para calcular las calorias finales                                         

        //Calculo de Porcentaje Graso
        private void AdvanceFatCalcule()
        {
            calculeFat = BM.FatFouldCalculate(p1, p2, p3, userAge, isMale);
        }

        private async Task RegisterSave()
        {
            if (!AuthService.IsAutheticated || AuthService.CurrentUser is null)
            {
                Snackbar.Add("Tu sesión no es válida. Inicia sesión nuevamente.", Severity.Warning);
                NavigationManager.NavigateTo("/");
                return;
            }

            if (CurrentBMR <= 0)
            {
                Snackbar.Add("Completa datos válidos para guardar tu cálculo.", Severity.Warning);
                return;
            }

            userModel = new UserLog
            {
                Userid = AuthService.CurrentUser.Id,
                Weight = weight,
                Height = height,
                Age = userAge,
                BMR = CurrentBMR,
                MaintenanceCalories = FinalCalories,
                FatPercentage = calculeFat,
                Goal = selectedGoal,
                Notes = $"Factor actividad: {calculeFactor}"
            };

            await DataService.SaveLogAsync(userModel);
            Snackbar.Add("Cálculo guardado correctamente.", Severity.Success);
        }
    }
}
