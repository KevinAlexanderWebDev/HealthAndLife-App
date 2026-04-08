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

            //Se encarga de enviar las peticiones a la api que contiene los alimentos a consumirse
            builder.Services.AddSingleton<FoodService>();

            //Es la encargada de crear y gestionar la base de datos
            builder.Services.AddSingleton<DataService>();

            //Servicio de Logueo /  Registro de Usuarios
            builder.Services.AddSingleton<AuthService>();

            //Se encarga del calculo del BMR y calorias >/<
            builder.Services.AddSingleton<BiometryService>();

            //Servicio de Logueo de actividades
            builder.Services.AddSingleton<ILoggerService, LoggerService>();

#if DEBUG
    		builder.Services.AddBlazorWebViewDeveloperTools();
    		builder.Logging.AddDebug();
#endif

            return builder.Build();
        }
    }
}
