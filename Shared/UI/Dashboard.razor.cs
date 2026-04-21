using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Components;
using MudBlazor;
using HealthandLife_App.Enums;
using HealthandLife_App.Services;
using HealthandLife_App.Data;
using System.Globalization;
using System.Diagnostics;
using HealthandLife_App.Models;

namespace HealthandLife_App.Shared.UI
{
    public partial class Dashboard : ComponentBase
    {
        [Inject] private AuthService AuthService { get; set; } = default!;
        [Inject] private DataService DataService { get; set; } = default!;
        [Inject] private ILocalNotificationService LocalNotificationService { get; set; } = default!;
        [Inject] private NavigationManager NavigationManager { get; set; } = default!;
        [Inject] private ISnackbar Snackbar { get; set; } = default!;
        [Inject] private ILoggerService LoggerService { get; set; } = default!;

        public double[] chartData = Array.Empty<double>();
        public string[] chartLabels = { "Proteínas", "Carbohidratos", "Grasas" };
        public double TotalKcal { get; set; } = 0;
        public double TotalPtr { get; set; } = 0;
        public double TotalCar { get; set; } = 0;
        public double TotalFat { get; set; } = 0;
        public PhysicGoal SelectedGoal { get; set; } = PhysicGoal.Mantenimiento;
        public UserLog? CurrentLog { get; set; }
        
        public double TodayConsumedKcal { get; set; } = 0;
        public double TodayConsumedPtr { get; set; } = 0;
        public double TodayConsumedCar { get; set; } = 0;
        public double TodayConsumedFat { get; set; } = 0;


        public double[] weeklyKcalData = Array.Empty<double>();
        public string[] weeklyLabels = Array.Empty<string>();
        public List<ChartSeries<double>> donutSeries => new()
        {
            new ChartSeries<double> { Name = "Macros", Data = chartData }
        };
        public List<ChartSeries<double>> weeklySeries => new()
        {
            new ChartSeries<double> { Name = "Kcal objetivo", Data = weeklyKcalData }
        };

        protected override async Task OnInitializedAsync()
        {
            try
            {
                if (!AuthService.IsAutheticated || AuthService.CurrentUser is null)
                {
                    Snackbar.Add("Debes iniciar sesión para acceder al dashboard.", Severity.Warning);
                    NavigationManager.NavigateTo("/");
                    return;
                }

                LocalNotificationService.ScheduleHydrationReminders();
                await LoadDashboardDataAsync();
            }
            catch (Exception ex)
            {
                Debug.WriteLine($"[DASHBOARD INIT ERROR] - {ex.ToString()} ");
                LoggerService.newLog($"[DASHBOARD INIT ERROR] - {ex.Message}");
                Snackbar.Add("No se pudo cargar el Dashboard. Revisa tus datos/migración local.", Severity.Error);
            }
        }

        private async Task LoadDashboardDataAsync()
        {
            var logs = await DataService.GetLogsAsync(AuthService.CurrentUser!.Id);
            var lastLog = logs.OrderByDescending(x => x.Date).FirstOrDefault();
            CurrentLog = lastLog;

            if (lastLog is not null)
            {
                //TotalKcal = lastLog.BMR;  ---> Por si despues queremos usarlo solo para calcularlo con BMR
                TotalKcal = lastLog?.MaintenanceCalories > 0 ? lastLog.MaintenanceCalories : lastLog?.BMR ?? 2000;

                double carbs = TotalKcal * 0.50;
                TotalCar = carbs;

                double protein = TotalKcal * 0.30;
                TotalPtr = protein;

                double fat = TotalKcal * 0.20;
                TotalFat = fat;

                double gCarbs = carbs / 4;
                double gProtein = protein / 4;
                double gFat = fat / 4;
                chartData = new[] { protein, carbs, fat, gCarbs, gProtein, gFat };
            }

            var todayFoods = await DataService.GetDailyFoodsAsync(AuthService.CurrentUser!.Id);

            //Se suman las kcal de todos los registros
            TodayConsumedPtr = todayFoods.Sum(f => f.Proteins);
            TodayConsumedCar = todayFoods.Sum(f => f.Carbs);
            TodayConsumedFat = todayFoods.Sum(f => f.Fat);
            TodayConsumedKcal = todayFoods.Sum(f => f.Kcal);

            await LoadWeeklyGoalChartAsync();
        }

        private async Task AddWater() {
            if (CurrentLog != null) {
                //Agregamos Vasos de Agua
                CurrentLog.WaterGlasses++;
                await DataService.SaveLogAsync(CurrentLog);
                Snackbar.Add("¡Vaso de Agua Registrado!", Severity.Success);
            }
        }

        private async Task SetEmotion(Emotion currentEmotion) {
            if (CurrentLog != null) {
                CurrentLog.EmotionState = currentEmotion;
                await DataService.SaveLogAsync(CurrentLog);
                Snackbar.Add("Estado de Animo Guardado", Severity.Info);
            }
        }

        private async Task OnGoalChanged(PhysicGoal goal)
        {
            SelectedGoal = goal;
            await LoadWeeklyGoalChartAsync();
        }

        private async Task LoadWeeklyGoalChartAsync()
        {
            var logs = await DataService.GetWeeklyLogsByGoalAsync(AuthService.CurrentUser!.Id, SelectedGoal);

            weeklyLabels = Enumerable.Range(0, 7)
                .Select(i => DateTime.Today.AddDays(-6 + i).ToString("ddd", new CultureInfo("es-MX")))
                .ToArray();

            var byDay = logs
                .GroupBy(l => l.Date.Date)
                .ToDictionary(
                    g => g.Key,
                    g => g.OrderByDescending(x => x.Date).First().MaintenanceCalories
                );

            weeklyKcalData = Enumerable.Range(0, 7)
                .Select(i =>
                {
                    var day = DateTime.Today.AddDays(-6 + i).Date;
                    return byDay.TryGetValue(day, out var kcal) ? kcal : 0d;
                })
                .ToArray();
        }
    }
}
