using Microsoft.AspNetCore.Components;
using HealthandLife_App.Models;
using HealthandLife_App.Services;

namespace HealthandLife_App.Components.Pages {
    public partial class FoodsSearch : ComponentBase{
        public string SearchQuery { get; set; } = "";
        public bool IsLoading { get; set; } = false;
        public bool IsScannerActive { get; set; } = false;
        public List<FoodProduct> Results { get; set; } = new();

        private async Task SearchAction() {
            if (string.IsNullOrWhiteSpace(SearchQuery)) return;

            IsLoading = true;
            Results.Clear();

            bool isNumeric = long.TryParse(SearchQuery, out _);

            if (isNumeric) {
                var res = await FoodService.GetFoodByBarcodeAsync(SearchQuery);
                if (res?.Product != null) {
                    res.Product.Code = SearchQuery;
                    Results.Add(res.Product);
                } 
            } else {
                var list = await FoodService.SearchProductByNameAsync(SearchQuery);
                if (list?.Products != null) {
                    Results = list.Products;
                }
            }
            IsLoading = false;
        }

        private void ToggleScanner() => IsScannerActive = !IsScannerActive;
        private void GoToDetails(string barcode) => NM.NavigateTo($"/foodDetails/{barcode}");
    }
}
