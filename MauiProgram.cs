using HealthandLife_App.Data;
using HealthandLife_App.Services;
using Microsoft.Extensions.Logging;
using MudBlazor.Services;

namespace HealthandLife_App
{
    public static class MauiProgram
    {
        public static MauiApp CreateMauiApp()
        {
            var builder = MauiApp.CreateBuilder();
            builder
                .UseMauiApp<App>()
                .ConfigureFonts(fonts =>
                {
                    fonts.AddFont("OpenSans-Regular.ttf", "OpenSansRegular");
                });
            /* Registro de Servicios */
            builder.Services.AddMauiBlazorWebView();

            /* Agrega los servicio de MUD */
            builder.Services.AddMudServices();

            //// Cliente HTTP tipado para Open Food Facts (User-Agent para la API pública)
            //builder.Services.AddHttpClient<FoodService>(client =>
            //{
            //    client.BaseAddress = new Uri("https://world.openfoodfacts.org/");
            //    client.DefaultRequestHeaders.UserAgent.ParseAdd(
            //        "HealthandLife-App/1.0 (com.companyname.healthandlifeapp)");
            //});

            //Es la encargada de crear y gestionar la base de datos
            builder.Services.AddSingleton<DataService>();

            builder.Services.AddHttpClient();

            //Servicio de Logueo /  Registro de Usuarios
            builder.Services.AddSingleton<AuthService>();

            //Se encarga del calculo del BMR y calorias >/<
            builder.Services.AddSingleton<BiometryService>();

            //Servicio que conecta con la Api Global de OpenFoods
            builder.Services.AddSingleton<FoodService>();

            //Servicio de Logueo de actividades
            builder.Services.AddSingleton<ILoggerService, LoggerService>();
            builder.Services.AddSingleton<ILocalNotificationService, LocalNotificationService>();

#if DEBUG
    		builder.Services.AddBlazorWebViewDeveloperTools();
    		builder.Logging.AddDebug();
#endif

            return builder.Build();
        }
    }
}
