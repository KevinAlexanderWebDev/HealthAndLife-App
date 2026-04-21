using HealthandLife_App.Data;
using HealthandLife_App.Models;
using HealthandLife_App.Services;
using Microsoft.AspNetCore.Components;
using MudBlazor;

namespace HealthandLife_App.Components.Pages
{
    public partial class FoodsRecord : ComponentBase
    {
        [Inject] private FoodService FoodService { get; set; } = default!;
        [Inject] private DataService DataService { get; set; } = default!;
        [Inject] private AuthService AuthService { get; set; } = default!;
        [Inject] private ISnackbar Snackbar { get; set; } = default!;

        public string SearchBarcode { get; set; } = "";
        public bool IsLoading { get; set; } = false;

        public FoodApiResponse? SearchedProduct { get; set; }

        //Variables de Estado: Se encuentran vinculadas a la UI.
        public double TargetKcal { get; set; } = 0;
        public double ConsumedKcal { get; set; } = 0;

        public double ProgressPercent => TargetKcal > 0 ? (ConsumedKcal / TargetKcal) * 100 : 0;

        public double ProtsGoal { get; set; } = 0;
        public double CarbsGoal { get; set; } = 0;
        public double FatsGoal { get; set; } = 0;

        public double ProtsLeft {get; set;} = 0;
        public double CarbosLeft {get; set;} = 0;
        public double FatLeft {get; set;} = 0;

        public List<FoodLog> DailyFoods {get; set;} = new();

        protected override async Task OnInitializedAsync() {
            if (AuthService.CurrentUser != null) {
                // 1. Se obtiene el ultimo registro de medida corporal 
                var logs = await DataService.GetLogsAsync(AuthService.CurrentUser.Id);
                var lastLog = logs.OrderByDescending(x => x.Date).FirstOrDefault();
                TargetKcal = lastLog?.MaintenanceCalories > 0 ? lastLog.MaintenanceCalories : lastLog?.BMR ?? 2000;

                //2. Fetching de Datos (Traida de datos desde DataService)
                DailyFoods = await DataService.GetDailyFoodsAsync(AuthService.CurrentUser.Id);

                //3. Operaciones arimeticas 
                await CalculateConsumed();
            }
        }

        public async Task CalculateConsumed() {
            if (AuthService.CurrentUser == null) return;

            //Usamos LINQ para mayor rendimiento al hacer las operaciones 
            ConsumedKcal = DailyFoods.Sum(f => f.Kcal);
            double consumedProts = DailyFoods.Sum(f => f.Proteins);
            double consumedCarbs = DailyFoods.Sum(f => f.Carbs);
            double consumedFats = DailyFoods.Sum(f => f.Fat);

            //Usamos la distribucion de macros que dejo el usuario
            //Se divide en 100 para hacerlo decimal
            double pPct = AuthService.CurrentUser.CustomProteinPct / 100.0;
            double cPct = AuthService.CurrentUser.CustomCarbsPct / 100.0;
            double fPct = AuthService.CurrentUser.CustomFatPct / 100.0;

            //Calculamos enn gramos segun la equivalencia de cuantas kcal son por gramos de Macro
            /* Balance de Macronutrientes: Explicacion
            1 g de Proteina = 4 kcal
            1 g de Carbohidratos = 4 kcal
            1g de Grasas / Lipidos = 9 kcal 
            1g de Alcohol = 7 kcal, no considerado (afecta a la salud y son kcal muertas)*/
            double targetProts = (TargetKcal * pPct) / 4.0;
            double targetCarbs = (TargetKcal * cPct) / 4.0;
            double targetFats = (TargetKcal * fPct) / 9.0;

            ProtsGoal = targetProts;
            CarbsGoal = targetCarbs;
            FatsGoal = targetFats;

            //Restamos lo Consumido con la Meta Diaria 
            //Si la meta diaria es sobrepasada, se mostraran numeros negativos
            ProtsLeft = targetProts - consumedProts;
            CarbosLeft = targetCarbs - consumedCarbs;
            FatLeft = targetFats - consumedFats;
        }

        public async Task SearchProduct() {
            if (string.IsNullOrWhiteSpace(SearchBarcode)) return;

            IsLoading = true;
            try {
                SearchedProduct = await FoodService.GetFoodByBarcodeAsync(SearchBarcode);
                if (SearchedProduct?.Status != 1) {
                    Snackbar.Add("Produucto no encontrado", Severity.Warning);
                    SearchedProduct = null;
                }
            } catch (Exception ex) {
                Snackbar.Add("Error al conectar con la Api de OpenFoods", Severity.Error);
            }
            IsLoading = false;
        }

        private async Task AddFoodToDiet() {
            if (SearchedProduct?.Product?.Nutrients == null || AuthService.CurrentUser == null) return;

            var nutriments = SearchedProduct.Product.Nutrients;
            var foodLog = new FoodLog {
                UserId = AuthService.CurrentUser.Id,
                Barcode = SearchBarcode,
                ProductName = SearchedProduct.Product.ProductName ?? "Gen�rico",
                Kcal = nutriments.EnergyKcal ?? 0,
                Proteins = nutriments.Proteins ?? 0,
                Carbs = nutriments.Carbohidrates ?? 0,
                Fat = nutriments.Fat ?? 0,
                Date = DateTime.Today
            };

            await DataService.SaveFoodLogAsync(foodLog);
            await CalculateConsumed(); //Refrescamos el algoritmo de consumo diario
            SearchedProduct = null;
            SearchBarcode = "";
            Snackbar.Add("�Agregado a tus macros diarios!", Severity.Success);
        }
    }
}
