using HealthandLife_App.Enums;
using HealthandLife_App.Models;
using HealthandLife_App.Services;
using SQLite;
using System.Diagnostics;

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

            // Usando Constantes centralizadas desde Constants.cs
            _db = new SQLiteAsyncConnection(Constants.DatabasePath, Constants.Flags);

            await _db.CreateTableAsync<User>();
            await _db.CreateTableAsync<UserLog>();
            await _db.CreateTableAsync<FoodLog>();
            await EnsureUserLogSchemaAsync();
        }

        private async Task EnsureUserLogSchemaAsync() {
            try {
                // SQLite-net no migra columnas nuevas automaticamente al usar CreateTableAsync.
                // En instalaciones existentes, agregamos Goal si aun no existe.
                var userLogColumns = await _db.QueryAsync<TableInfo>("PRAGMA table_info('UserLog');");
                var hasGoal = userLogColumns.Any(c => string.Equals(c.Name, "Goal", StringComparison.OrdinalIgnoreCase));

                if (!hasGoal) {
                    await _db.ExecuteAsync($"ALTER TABLE UserLog ADD COLUMN Goal INTEGER NOT NULL DEFAULT {(int)PhysicGoal.Mantenimiento};");
                    _loggerService.newLog("[DB MIGRATION] - Column 'Goal' added to UserLog.");
                }

                var hasWater = userLogColumns.Any(c => string.Equals(c.Name, "WaterGlasses", StringComparison.OrdinalIgnoreCase));
                if (!hasWater) {
                    await _db.ExecuteAsync("ALTER TABLE UserLog ADD COLUMN WaterGlass INTEGER NOT NULL DEFAULT 0");
                    await _db.ExecuteAsync("ALTER TABLE UserLog ADD COLUMN EmotionState INTEGER NOT NULL DEFAULT 0");

                    _loggerService.newLog("[DB MIGRATION] - Columns 'Water Glasses' & 'EmotionState' addded to UserLog");
                }
            } catch (Exception ex) {
                _loggerService.newLog($"[DB MIGRATION] - Error ensuring UserLog schema: {ex.Message}");
                throw;
            }
        }

        private sealed class TableInfo {
            public int Cid { get; set; }
            public string Name { get; set; } = string.Empty;
            public string Type { get; set; } = string.Empty;
            public int NotNull { get; set; }
            public string DfltValue { get; set; } = string.Empty;
            public int Pk { get; set; }
        }

        //Metodos de Usuarios
        public async Task<int> RegisterUserAsync(User user) {
            await Init();
            return await _db.InsertAsync(user);
        }

        public async Task<User?> LoginUserAsync(string user, string pass) {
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

        public async Task<List<UserLog>> GetWeeklyLogsByGoalAsync(int userId, PhysicGoal goal) {
            await Init();
            var start = DateTime.Today.AddDays(-6); //(7 dias, hoy incluido)
            var end = DateTime.Today.AddDays(1);

            return await _db.Table<UserLog>().Where(
                    x => x.Userid == userId
                    && x.Goal == goal
                    && x.Date >= start
                    && x.Date < end
                ).OrderBy(x => x.Date).ToListAsync();
        }

        public async Task<List<FoodLog>> GetDailyFoodsAsync(int userId) {
            await Init();
            return await _db.Table<FoodLog>().Where(x => x.UserId == userId && x.Date >= DateTime.Today).ToListAsync();
        }

        public async Task<int> SaveFoodLogAsync(FoodLog item) {
            await Init();
            return await _db.InsertAsync(item);
        }
    }
}
