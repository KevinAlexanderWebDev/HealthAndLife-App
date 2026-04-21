using HealthandLife_App.Services;
using Microsoft.AspNetCore.Components;
using MudBlazor;

namespace HealthandLife_App.Components.Pages {
    public partial class GoalDistributionPage : ComponentBase {
        [Inject] private AuthService AuthService { get; set; } = default!;
        [Inject] private ISnackbar Snackbar { get; set; } = default!;

        public int ProtPct { get; set; } = 30;                             
        public int CarbPct { get; set; } = 50;
        public int FatPct { get; set; } = 20;

        public int TotalPct => ProtPct + CarbPct + FatPct;

        protected override void OnInitialized() {
            if (AuthService.CurrentUser != null) {
                ProtPct = AuthService.CurrentUser.CustomProteinPct;
                CarbPct = AuthService.CurrentUser.CustomCarbsPct;
                FatPct = AuthService.CurrentUser.CustomFatPct;
            }
        }

        private void SaveDistribution() {
            if (AuthService.CurrentUser != null) {
                AuthService.CurrentUser.CustomProteinPct = ProtPct;
                AuthService.CurrentUser.CustomCarbsPct = CarbPct;
                AuthService.CurrentUser.CustomFatPct = FatPct;
                Snackbar.Add("Distribución guardada exitosamente.", Severity.Success);
            }
        }
    }
}
