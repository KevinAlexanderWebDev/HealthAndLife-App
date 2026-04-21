using HealthandLife_App.Models;
using HealthandLife_App.Services;
using Microsoft.AspNetCore.Components;
using MudBlazor;

namespace HealthandLife_App.Components.Pages {
    public partial class FoodDetails : ComponentBase{
        [Parameter] public string Barcode { get; set; } = string.Empty;
        public FoodProduct? Product { get; set; }
        public int Grams { get; set; } = 100; //Es el defecto base de la API OpenFactFoods

        public double CalculatedKcal => ((Product?.Nutrients?.EnergyKcal ?? 0) / 100) * Grams;
        public double CalculatedProts => ((Product?.Nutrients?.Proteins ?? 0) / 100) * Grams;
        public double CalculatedCarbs => ((Product?.Nutrients?.Carbohidrates ?? 0) / 100) * Grams;
        public double CalculatedFats => ((Product?.Nutrients?.Fat ?? 0) / 100) * Grams;

        protected override async Task OnInitializedAsync() {
            var res = await FoodService.GetFoodByBarcodeAsync(Barcode);
            Product = res?.Product;
        }

        private async Task SaveToDiet() {
            if (AuthService.CurrentUser == null || Product == null) return;

            var foodLog = new FoodLog {
                UserId = AuthService.CurrentUser.Id,
                Barcode = Barcode,
                ProductName = Product.ProductName ?? "Desconocido",
                Kcal = CalculatedKcal,
                Proteins = CalculatedProts,
                Carbs = CalculatedCarbs,
                Fat = CalculatedFats,
                Date = DateTime.Today
            };

            await DataService.SaveFoodLogAsync(foodLog);
            Snackbar.Add($"¡{Product.ProductName} agregado exitosamente!", Severity.Success);
            NM.NavigateTo("/foodsRecord");
        }
    }
}
