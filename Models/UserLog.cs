using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using HealthandLife_App.Enums;
using SQLite;

namespace HealthandLife_App.Models {
    /* Modelo de Datos Biometricos para Usuarios Registrados */
    public class UserLog {
        [PrimaryKey, AutoIncrement]
        public int Id { get; set; }
        public int Userid { get; set; } //🗝️ Foranea...
        public DateTime Date { get; set; } = DateTime.Now;

        /* Datos Biometricos Basicos */
        public double Weight { get; set; }
        public double Height { get; set; }
        public int Age { get; set; }

        /* Resultados calculados para historial */
        public double BMR { get; set; }
        public double MaintenanceCalories { get; set; }
        public double FatPercentage { get; set; }

        public PhysicGoal Goal { get; set; } = PhysicGoal.Mantenimiento; //Default Value

        /* Metadatos */
        public string Notes { get; set; } = string.Empty;

        public int WaterGlasses { get; set; } = 0;
        public Emotion EmotionState { get; set; } = Emotion.Neutral; //Default Value
    }
}
