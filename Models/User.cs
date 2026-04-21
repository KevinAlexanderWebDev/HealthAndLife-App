using SQLite;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HealthandLife_App.Models {
    /* Modelo de datos de Usuario para Login / Registro */
    public class User {
        [PrimaryKey, AutoIncrement]
        public int Id { get; set; }
        public string UserName { get; set; }
        public string Email { get; set; }
        public string Password { get; set; }
        public string Name { get; set; }
        public int CustomProteinPct { get; set; } = 30;
        public int CustomCarbsPct { get; set; } = 50;
        public int CustomFatPct { get; set; } = 20;
    }
}
