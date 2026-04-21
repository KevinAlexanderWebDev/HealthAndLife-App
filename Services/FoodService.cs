using HealthandLife_App.Models;
using System.Net.Http.Json;
using System.Text.Json;

namespace HealthandLife_App.Services {
    public class FoodService {
        private readonly HttpClient _httpClient;

        public FoodService(HttpClient httpClient) {
            _httpClient = httpClient;
        }

        public async Task<FoodApiResponse?> GetFoodByBarcodeAsync(string barcode) {
            if (string.IsNullOrWhiteSpace(barcode))
                return null;

            var path = $"https://world.openfoodfacts.org/api/v0/product/{barcode}.json";
            var res = await _httpClient.GetFromJsonAsync<FoodApiResponse>(path);
            return res;
        }

        //Busqueda real de productos por su nombre 
        public async Task<FoodSearchResponse?> SearchProductByNameAsync(string query) {
            if (string.IsNullOrWhiteSpace(query)) return null;

            var path = $"https://world.openfoodfacts.org/cgi/search.pl?search_terms={query}&search_simple=1&action=process&json=1";
            return await _httpClient.GetFromJsonAsync<FoodSearchResponse>(path); //Retorna la lista de productos que coinciden con la consulta (query)
        }
    }
}
