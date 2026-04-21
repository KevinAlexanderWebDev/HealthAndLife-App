using SQLite;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HealthandLife_App.Models {
    public class FoodLog {
        [PrimaryKey, AutoIncrement]
        public int Id { get; set; }
        public int UserId { get; set; } //Foreign Key
        public string Barcode { get; set; } = string.Empty;
        public string ProductName { get; set; } = string.Empty;
        public double Kcal { get; set; }
        public double Proteins { get; set; }
        public double Carbs { get; set; }
        public double Fat { get; set; }
        public DateTime Date { get; set; } = DateTime.Today;
    }
}
