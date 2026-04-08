using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.IO;

namespace HealthandLife_App.Services {
    /* Interfaz para el servicio de logueo */
    public interface ILoggerService {
        void newLog(string message);
    }

    /* Clase que permite la creacion de comentarios personalizados para su guardado */
    public class LoggerService : ILoggerService {
        private readonly string LogDirectory = FileSystem.Current.AppDataDirectory; //Se hace de esta manera porque aplicamos cambios en Multiplatform Devices
        private readonly string logPath;

        public LoggerService() {
            logPath = Path.Combine(LogDirectory, "logs");
        }

        public void newLog(string message) {
            try {
                if (!Directory.Exists(logPath)) {
                    Debug.WriteLine($"[DIRECTORY LOG STATUS] - Creando directorio en '{logPath}'");
                    Directory.CreateDirectory(logPath);
                }

                string fileName = string.Format($"NewLog_AppProfile_{DateTime.Now.ToString("yyyyMdd")}");
                string path = Path.Combine(logPath, fileName);
                string entry = string.Format($"[{DateTime.Now.ToString("HH:mm:ss.fff")}] {message} {Environment.NewLine}");

                File.AppendAllText(path, entry);
            } catch (Exception ex) {
                string errorName = string.Format($"NewLog_AppProfile_Error_{DateTime.Now.ToString("yyyyMdd")}");
                string path = Path.Combine(logPath, errorName);
                string entry = string.Format($"[{DateTime.Now.ToString("HH:mm:ss.fff")}] - Mensaje de error: {ex.Message} {Environment.NewLine}");

                File.AppendAllText(path, entry);
            }
        }
    }
}
