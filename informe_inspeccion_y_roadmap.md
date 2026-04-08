# Informe de Inspección y Hoja de Ruta (Roadmap) - Health and Life App

Se ha llevado a cabo una inspección detallada del código base en el repositorio de la aplicación. A continuación se presenta un desglose de código redundante, puntos críticos de mejora y una sugerencia real de evolución arquitectónica del proyecto.

---

## 1. Archivos Basura y Código Redundante

Se han detectado los siguientes archivos y carpetas que ensucian el proyecto y no aportan a la lógica global (archivos de plantilla de Blazor o copias arruinadas).

### Carpetas en desuso:
- **`/ViewModels`**: Esta carpeta se encuentra totalmente vacía. Se usa típicamente para MVVM puro de XAML/MAUI, pero al estar migrando o enfocándose en Blazor Components (MudBlazor), se vuelve un recurso sin uso. Se sugiere **eliminar**.

### Archivos Boilerplate (Plantilla de ejemplo de Blazor):
- **`Components/Pages/Counter.razor`**: Boilerplate sobrante.
- **`Components/Pages/Weather.razor`**: FetchData de ejemplo sobrante.
*Recomendación:* Borrar ambos archivos por completo y eliminar los enlaces de navegación (`<NavLink>`) correspondientes a estas vistas ubicados en `Components/Layout/NavMenu.razor` (Líneas 16 - 25).

### Código "Basura" Corrupto:
- **`GenericClass.cs`** (en la raíz): De la inspección de este archivo se determinó que no es una clase utilizable. Contiene una porción de código Razor/MudBlazor (parece ser copiado y pegado erróneamente de `RegisterPage.razor`) dentro de un archivo con extensión `.cs`. Su existencia corre peligro de errores de compilación futuros y no aporta ningún valor. **Debe ser eliminado obligatoriamente.**

---

## 2. Puntos a Mejorar y Sugerencias de Código

1. **Gestión de Servicios y Patrón Singleton**:
   - `LoggerService.cs` está declarado actualmente como una clase completamente estática. Si bien esto simplifica su llamado, impide inyectar o implementar Mocking Testing de manera limpia. En Blazor / .NET las mejores prácticas dictan que dejes de utilizar clases estáticas para lógica que manipula I/O (File.AppendAllText). Refactoriza tu `LoggerService` a una interfaz `ILoggerService` e inyéctalo en `MauiProgram.cs` usando `builder.Services.AddSingleton<ILoggerService, LoggerService>()`.

2. **Seguridad (AuthService)**:
   - Almacenar la identidad, el registro y las claves del sistema no deben hacerse NUNCA en texto plano (en el caso de que la app local sea comprometida). Aplicar librerías como BCrypt o un generador de Hash con `SHA256` en el servicio `AuthService` si creas registros de `User`.

3. **Mantenibilidad con Code-Behinds**:
   - Componentes más lógicos/duros como `Calculate.razor` o `RegisterPage.razor` acumularán líneas masivas de código en su bloque `@code {}`. Sepáralos inmediatamente migrando su lógica del bloque de la vista a archivos parciales (ejemplo: `Calculate.razor.cs`).

---

## 3. Evolución Natural del Proyecto (Roadmap)

Con el fin de estabilizar el producto y prepararlo para producción/lanzamiento, sugiere esta ruta de acción fija a tu Inteligencia Artificial para los siguientes sprints.

### **Fase 1: Limpieza del Repositorio (Sprint Técnico)**
- [ ] Confirmar la eliminación de `/ViewModels` y de archivos como `GenericClass.cs`, `Counter.razor`, y `Weather.razor`.
- [ ] Limpiar las rutas obsoletas y referencias en el `NavMenu.razor`.
- [ ] Centralizar todas las rutas estáticas y nombre de base de datos (`SQLite`) en un archivo nuevo `Constants.cs` en la raíz.

### **Fase 2: Refactorización y Patrón de inyección de componentes (Arquitectura)**
- [ ] Migrar el `LoggerService` estático a Dependecy Injection (`ILoggerService`).
- [ ] Desacoplamiento de componentes MudBlazor del UI hacia Componentes Reutilizables ubicados en `/Shared/UI/`.
- [ ] Aislar la validación de Entidades. Usar herramientas como *FluentValidation* en la aplicación con MudBlazor (En lugar de validar manual en Register/Login).

### **Fase 3: Lógica y Productividad Core**
- [ ] Habilitar y poblar la capa de consumo de Alimentos API usando `IHttpClientFactory` y un Resilience Handler (Polly) para intentos de conexión que fallan desde el móvil.
- [ ] Integración de un gráfico básico dinámico para visualizar los resultados de los cálculos guardados mediante **MudBlazor Charts** (Gráfico semanal de progreso basado en Metas `PhysicGoals`).
- [ ] Implementar Notificaciones de background (Local Notifications) en la app nativa (Platform > Android/iOS) que avise beber agua con respecto al `BiometryService`.
