using System.Text.Json.Serialization;

namespace HealthandLife_App.Models {
    public class FoodApiResponse {
        [JsonPropertyName("code")]
        public string? BarCode { get; set; }

        [JsonPropertyName("product")]
        public FoodProduct? Product { get; set; }

        [JsonPropertyName("status")]
        public int Status { get; set; }
    }

    public class FoodSearchResponse {
        [JsonPropertyName("products")]
        public List<FoodProduct> Products { get; set; } = new();
    }

    public class FoodProduct {
        [JsonPropertyName("product_name")]
        public string ProductName { get; set; }

        [JsonPropertyName("code")]
        public string? Code { get; set; }

        [JsonPropertyName("nutriments")]
        public FoodNutriments? Nutrients { get; set; }
    }

    //Macros localizados en la propiedad del Json
    public class FoodNutriments {
        [JsonPropertyName("energy-kcal_100g")]
        public double? EnergyKcal { get; set; }

        [JsonPropertyName("proteins_100g")]
        public double? Proteins { get; set; }

        [JsonPropertyName("carbohydrates_100g")]
        public double? Carbohidrates { get; set; }

        [JsonPropertyName("fat_100g")]
        public double? Fat { get; set; }
    }
}
