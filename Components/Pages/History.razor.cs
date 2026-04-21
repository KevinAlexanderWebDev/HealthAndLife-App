using System.Collections.Generic;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Components;
using HealthandLife_App.Models;
using HealthandLife_App.Services;
using HealthandLife_App.Data;
using System.ComponentModel.DataAnnotations.Schema;

namespace HealthandLife_App.Components.Pages
{
    public partial class History : ComponentBase
    {
        /* 1. Inyectamos los servicios - En lugar de usar un @inject en la vista */
        [Inject] private DataService DataService { get; set; }
        [Inject] private AuthService AuthService { get; set; }

        private List<UserLog> logs;

        protected override async Task OnInitializedAsync() 
        {
            /* 2. Comprobacion de sesion para no hacer llamadas nulas a la DB */
            if (AuthService.IsAutheticated) {
                logs = await DataService.GetLogsAsync(AuthService.CurrentUser.Id);
            } else {
                //Por si acaso se llega a ingresar sin hacer un login (recargar la pagina o algun bug espontaneo)
                logs = new List<UserLog>();
            }
        }
    }
}
