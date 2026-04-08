using HealthandLife_App.Enums;
using MudBlazor.Extensions;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Security.Cryptography.X509Certificates;
using System.Text;
using System.Threading.Tasks;

namespace HealthandLife_App.Services {
    public class BiometryService {
        private readonly ILoggerService _loggerService;

        public BiometryService(ILoggerService loggerService) {
            _loggerService = loggerService;
        }
        /* BMR Calculation */
        public double CalculateBMR(double weight, double height, int age, bool isMale) {
            if (weight <= 0 || height <= 0 || age <= 0) {
                _loggerService.newLog("[CALCULATE BMR STATUS] - Error, los valores no pueden ser inferiores a 0");
                return 0;
            }

            double bmr = (10 * weight) + (6.25 * height) - (5 * age);
            double finalBmr = isMale ? bmr + 5 : bmr - 161;
            _loggerService.newLog($"[CALCULATE BMR STATUS] - Resultado del Calculo: {finalBmr}");
            return finalBmr;
        }

        /* TDEE (Mantein Kcal) */
        public double CalculateMainteinceKcal(double bmr) => bmr * 1.6;

        /* A little function for Calcule Final Kcal's */
        public double CalculeFinalKcal(double factor, double bmr) => factor * bmr;

        /* Kcal for activity level */ 
        public double CalculeKcalForActivity(string calculeFactor, double bmr) {
            double activityZero = 1.2;
            double lightActivity = 1.4;
            double normalActivity = 1.6;
            double hightActiviity = 1.8;
            double hardActivity = 2.0;

            if (string.IsNullOrEmpty(calculeFactor)) {
                Debug.WriteLine(("[KCAL FOR ACTIVITY STATUS] - Factor de Calculo Calorico es Nulo o Vacio..."));
                _loggerService.newLog("[KCAL FOR ACTIVITY STATUS] - Factor de Calculo Calorico es Nulo o Vacio...");
                return 0;
            }

            if (calculeFactor == "1.2") {
                Debug.WriteLine($"[KCAL FOR ACTIVITY STATUS] - Kcal segun actividad: {CalculeFinalKcal(activityZero, bmr)} kcal");
                _loggerService.newLog($"[KCAL FOR ACTIVITY STATUS] - Kcal segun actividad: {CalculeFinalKcal(activityZero, bmr)} kcal");
                return CalculeFinalKcal(activityZero, bmr);    
            } 
            else if (calculeFactor == "1.4") {
                Debug.WriteLine($"[KCAL FOR ACTIVITY STATUS] - Kcal segun actividad: {CalculeFinalKcal(lightActivity, bmr)} kcal");
                _loggerService.newLog($"[KCAL FOR ACTIVITY STATUS] - Kcal segun actividad: {CalculeFinalKcal(lightActivity, bmr)} kcal");
                return CalculeFinalKcal(lightActivity, bmr);
            } 
            else if (calculeFactor == "1.6") {
                Debug.WriteLine($"[KCAL FOR ACTIVITY STATUS] - Kcal segun actividad: {CalculeFinalKcal(normalActivity, bmr)} kcal");
                _loggerService.newLog($"[KCAL FOR ACTIVITY STATUS] - Kcal segun actividad: {CalculeFinalKcal(normalActivity, bmr)} kcal");
                return CalculeFinalKcal(normalActivity, bmr);
            } 
            else if (calculeFactor == "1.8") {
                Debug.WriteLine($"[KCAL FOR ACTIVITY STATUS] - Kcal segun actividad: {CalculeFinalKcal(hightActiviity, bmr)} kcal");
                _loggerService.newLog($"[KCAL FOR ACTIVITY STATUS] - Kcal segun actividad: {CalculeFinalKcal(hightActiviity, bmr)} kcal");
                return CalculeFinalKcal(hightActiviity, bmr);
            } 
            else {
                Debug.WriteLine($"[KCAL FOR ACTIVITY STATUS] - Kcal segun actividad: {CalculeFinalKcal(hardActivity, bmr)} kcal");
                _loggerService.newLog($"[KCAL FOR ACTIVITY STATUS] - Kcal segun actividad: {CalculeFinalKcal(hardActivity, bmr)} kcal");
                return CalculeFinalKcal(hardActivity, bmr);
            }
        }

        /* Finals Kcal Calcule */
        // Según la fórmula de Mifflin-St Jeor y el Compendio de Actividades Físicas, los factores específicos son:
        //1.2: Poco o ningún ejercicio.
        //1.4: Ejercicio ligero 1-2 veces por semana.
        //1.6: Ejercicio moderado 2-3 veces por semana.
        //1.75: Ejercicio intenso 3-5 veces por semana.
        //2.0: Trabajo físico o ejercicio intenso 6-7 veces por semana.
        //2.4: Atleta profesional.
        public double FinalsKcalCalculate(double kcalForFactor, PhysicGoal goal) {
            return goal switch {
                PhysicGoal.Deficit => kcalForFactor - 500, //el entero representa las calorias que se restan ( factor -> 500kcal )
                PhysicGoal.Superavit => kcalForFactor + 300,
                _ => kcalForFactor
            };
        }

        /* Corporal Dense Calcule */
        public double CorporalPercentCalcule(double fouldAddittion, int age, bool isMale) {
            if (fouldAddittion <= 0) return 0;

            double corporalDensity;

            if (isMale) {
                //Pliegues del Pecho, Abdomen y Muslo
                corporalDensity = 1.10938 - (0.0008267 * fouldAddittion)    // ---> Son contantes que sirven para el calculo
                                + (0.0000016 * Math.Pow(fouldAddittion, 2))
                                - (0.0002574 * age);
            } else {
                //Pliegues del Triceps, Suprailiaco, Muslo
                corporalDensity = 1.0994921 - (0.0009929 * fouldAddittion)  // ---> Son contantes que sirven para el calculo
                                + (0.0000023 * Math.Pow(fouldAddittion, 2))
                                - (0.0001392 * age);
            }

            /* Density to Percent with Siri Formule */
            double fatPercent = (495 / corporalDensity) - 450;
            return Math.Max(2, fatPercent);
        }

        /* Calculo de Porcentaje de Grasa Coporal Con los 3 principales pliegues */
        public double FatFouldCalculate(double p1, double p2, double p3, int age, bool isMale) {
            double add = p1 + p2 + p3;
            double density;

            if (isMale) {
                density = 1.10938 - (0.0008267 * add)    // ---> Son contantes que sirven para el calculo
                                + (0.0000016 * Math.Pow(add, 2))
                                - (0.0002574 * age);
            } else {
               density = 1.10938 - (0.0008267 * add)    // ---> Son contantes que sirven para el calculo
                                + (0.0000016 * Math.Pow(add, 2))
                                - (0.0002574 * age);
            }

            double fatPercent = (495 / density) - 450;
            return Math.Max(2, fatPercent);
        }

        /* Corporal Composition */
        public (double fatKg, double massFreeKg) CorporalCompositionCalcule(double totalWeight, double fatPercent) {
            double fatKg = totalWeight * (fatPercent / 100);
            double massFreeKg = totalWeight - fatKg;
            _loggerService.newLog("[CORPORAL COMPOSITION] - Resultados de los calculos: " +
                                  $"Kilos de Tejido Adiposo: {fatKg}" +
                                  $"Masa Libre de Grasa: {massFreeKg}");
            return (fatKg, massFreeKg);
        }


    }
}
