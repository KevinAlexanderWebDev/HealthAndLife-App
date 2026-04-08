using HealthandLife_App.Models;
using HealthandLife_App.Services;
using Microsoft.Extensions.Logging;
using SQLite;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Text;
using System.Threading.Tasks;
using static MudBlazor.CategoryTypes;

namespace HealthandLife_App.Data {
    public class DataService {
        private SQLiteAsyncConnection _db;
        private readonly ILoggerService _loggerService;

        public DataService(ILoggerService loggerService) {
            _loggerService = loggerService;
        }

        async Task Init() {
            if (_db is not null) {
                Debug.WriteLine("[DATA BASE STATUS] - Archivo de Base de Datos Existe!");
                _loggerService.newLog("[DATA BASE STATUS] - Archivo de Base de Datos Existe!");
                return;
            }

            // Ruta especial para app Multiplataforma
            var dbPath = Path.Combine(FileSystem.AppDataDirectory, "HealthandLife.db3");

            _db = new SQLiteAsyncConnection(dbPath);

            await _db.CreateTableAsync<User>();
            await _db.CreateTableAsync<UserLog>();
        }

        //Metodos de Usuarios
        public async Task<int> RegisterUserAsync(User user) {
            await Init();
            return await _db.InsertAsync(user);
        }

        public async Task<User> LoginUserAsync(string user, string pass) {
            await Init();
            try {
                Debug.WriteLine("[LOGIN STATUS] - Intentando logueo...");
                return await _db.Table<User>().
                    Where(u => u.UserName == user && u.Password == pass).
                    FirstOrDefaultAsync();
            } catch (Exception ex) {
                Debug.WriteLine("Error al intentar loguear: " + ex.ToString());
                return null;
            }
        }

        // Son operaciones del CRUD genericas
        public async Task<List<UserLog>> GetLogsAsync(int userId) {
            await Init();
            Debug.WriteLine("[GET LOGS STATUS] - Obteniendo los logs...");
            _loggerService.newLog($"[GET LOGS STATUS] - Obteniendo los logs...");
            return await _db.Table<UserLog>().Where(x => x.Userid == userId).OrderByDescending(x => x.Date).ToListAsync();
        }

        public async Task<int> SaveLogAsync(UserLog item) {
            await Init();
            if (item.Id != 0) {
                Debug.WriteLine($"[SAVE LOG STATUS] - Actualizando {item.Id}");
                _loggerService.newLog($"[SAVE LOG STATUS] - Actualizando {item.Id}");
                return await _db.UpdateAsync(item);
            } else {
                Debug.WriteLine("[SAVE LOG STATUS] - Usuario inexistente, creando uno...");
                _loggerService.newLog("[SAVE LOG STATUS] - Usuario inexistente, creando uno...");
                return await _db.InsertAsync(item);
            }
        }

        public async Task<int> DeleteLogAsync(UserLog item) {
            await Init();
            Debug.WriteLine($"[DELETE LOG STATUS] - Eliminando log solicitado: {item}");
            _loggerService.newLog($"[DELETE LOG STATUS] - Eliminando log solicitado: {item}");
            return await _db.DeleteAsync(item);
        }
    }
}
