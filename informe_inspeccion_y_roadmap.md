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
   - ~~Componentes más lógicos/duros como `Calculate.razor` o `RegisterPage.razor` acumularán líneas masivas de código en su bloque `@code {}`.~~ **(COMPLETADO)** Todos los componentes de la aplicación fueron exitosamente migrados a sus clases parciales `*.razor.cs`.

---

## 3. Evolución Natural del Proyecto (Roadmap)

Con el fin de estabilizar el producto y prepararlo para producción/lanzamiento, sugiere esta ruta de acción fija a tu Inteligencia Artificial para los siguientes sprints.

### **Fase 1: Limpieza del Repositorio (Sprint Técnico)**
- [x] Confirmar la eliminación de `/ViewModels` y de archivos como `GenericClass.cs`, `Counter.razor`, y `Weather.razor`.
- [x] Limpiar las rutas obsoletas y referencias en el `NavMenu.razor`.
- [x] Centralizar todas las rutas estáticas y nombre de base de datos (`SQLite`) en un archivo nuevo `Constants.cs` en la raíz.

### **Fase 2: Refactorización y Patrón de inyección de componentes (Arquitectura)**
- [x] Migrar el `LoggerService` estático a Dependecy Injection (`ILoggerService`).
- [x] Desacoplamiento de componentes MudBlazor del UI hacia Componentes Reutilizables ubicados en `/Shared/UI/`.
- [x] Aislar la validación de Entidades. Usar herramientas como *FluentValidation* en la aplicación con MudBlazor (En lugar de validar manual en Register/Login).

### **Fase 3: Refinamiento de Interfaz e Integración de Datos Reales**
- [x] Integración de un gráfico básico dinámico para visualizar los resultados de los cálculos guardados mediante **MudBlazor Charts** (Gráfico semanal de progreso basado en Metas `PhysicGoals`).
- [x] Implementar Notificaciones de background (Local Notifications) en la app nativa (Platform > Android/iOS) que avise beber agua con respecto al `BiometryService`.
- [ ] **Data Fetching Historial:** Actualizar la página `History.razor` para reemplazar el bucle de carga de `MudProgressCircular` e instanciar y mapear los datos reales previamente registrados por el usuario logueado.
- [ ] **Revitalización del Dashboard Principal:** Transformar el tablero de inicio en un centro analítico que muestre un resumen del usuario logueado. Para diferenciarnos, se sugiere añadir: progreso interactivo mediante gráficos de anillos (Donuts), registro de consumo de agua, y un *Trackeador de Ánimo Emocional* ligado a la alimentación (para correlacionar cómo se sienten tras ciertos alimentos o planes).

#### Evaluación de Fase 3 (inspección actual)

1. **Punto 1 (Gráfico semanal por metas):** Todavía no implementado. El dashboard actual solo muestra un donut con una estimación de macros del último registro; no existe aún la serie semanal agrupada por `PhysicGoal`.
2. **Punto 2 (Notificaciones locales):** Implementado en esta iteración para Android con programación de recordatorios de hidratación en segundo plano.
3. **Punto 3 (History con datos reales):** Parcial. Ya existen servicios y consultas de logs, pero falta ajustar experiencia de carga y mapeo final de UI.
4. **Punto 4 (Dashboard analítico):** Parcial. Existe base visual inicial, faltan módulos de agua y estado emocional persistente.

#### Cambios aplicados en esta iteración (Punto 2 Fase 3)

- Se agregó la abstracción `ILocalNotificationService` para desacoplar notificaciones de la UI.
- Se implementó `LocalNotificationService` con control para evitar programar recordatorios duplicados el mismo día.
- Se creó `AndroidLocalReminderScheduler` en `Platforms/Android/` para:
  - crear el canal de notificaciones,
  - programar alarmas locales (`AlarmManager`) en background.
- Se creó `HydrationReminderReceiver` (`BroadcastReceiver`) para mostrar la notificación cuando la alarma se dispara.
- Se registró el servicio en DI (`MauiProgram.cs`) con `AddSingleton<ILocalNotificationService, LocalNotificationService>()`.
- Se conectó el flujo desde `Dashboard.razor.cs` al inicializar, llamando `ScheduleHydrationReminders()`.

> Nota: iOS queda pendiente de implementación nativa equivalente para cerrar paridad multiplataforma del Punto 2.

#### Cambios aplicados en esta iteración (Punto 1 Fase 3)

- Se completó la persistencia del objetivo fisiológico (`PhysicGoal`) en cada `UserLog` guardado desde `Calculate`.
- Se terminó la operación de guardado de cálculos en `Calculate.razor.cs`:
  - validación de sesión,
  - validación de entrada biométrica,
  - persistencia de datos calculados (`BMR`, calorías objetivo, grasa),
  - feedback de usuario con `Snackbar`.
- Se corrigió el formulario de `Calculate.razor`:
  - `MudNumericField` con `@bind-Value` en lugar de `@bind-Field`,
  - `OnClick` correcto en botones,
  - botón "Guardar Resultados" ahora ejecuta `RegisterSave`.
- En `DataService` quedó operativo el método `GetWeeklyLogsByGoalAsync` para traer los últimos 7 días por objetivo.
- Se actualizó `Dashboard` para:
  - seleccionar objetivo (`Deficit`, `Mantenimiento`, `Superavit`),
  - consultar datos semanales reales por objetivo seleccionado,
  - renderizar serie semanal de kcal sobre 7 días.

#### Análisis técnico: congelamiento UI al iniciar sesión y entrar al Dashboard

**Síntoma reportado:** congelamiento o bloqueo visual durante flujo Login -> Dashboard.

**Causas raíz identificadas durante la inspección:**

1. **Ruta de navegación inconsistente (intermitente en versiones previas):**
   - Se detectó navegación a rutas no estándar en revisiones previas del flujo de login.
   - Esto puede dejar la app en estado visual ambiguo (pantalla sin contenido esperado) y percibirse como "congelada".

2. **Bindings de MudChart incompatibles con la versión actual de MudBlazor:**
   - El dashboard tenía parámetros de chart con nombres inconsistentes y mezcla de firmas antiguas/nuevas.
   - Esto puede provocar render incompleto del componente o excepciones silenciosas de renderizado.

3. **Guardado de cálculos incompleto:**
   - Al no persistirse datos correctamente desde `Calculate`, el dashboard intentaba renderizar con estado parcial/no confiable, aumentando casos de UI vacía o inconsistente.

**Mitigaciones ya implementadas:**
- Flujo Login -> Dashboard estabilizado.
- Dashboard con control de sesión y redirección preventiva.
- Enlace de gráficos a estructuras de datos concretas y recarga por objetivo.
- Pipeline de persistencia cerrado (input -> cálculo -> guardado -> consulta semanal).

#### Incidencia posterior: Dashboard "congelado" al navegar

**Hallazgo técnico (causa raíz):**
- El modelo `UserLog` ya incluía la propiedad `Goal`, pero en instalaciones existentes la tabla SQLite no contenía esa columna.
- `CreateTableAsync<UserLog>()` **no altera** columnas de tablas ya creadas.
- Al cargar `Dashboard`, la consulta semanal por objetivo (`GetWeeklyLogsByGoalAsync`) intentaba filtrar por `Goal`, disparando excepción SQL en runtime y dejando la UI en estado bloqueado/percibido como "congelado".

**Corrección aplicada:**
- Se implementó migración defensiva en `DataService`:
  - `PRAGMA table_info('UserLog')` para inspeccionar esquema real.
  - `ALTER TABLE UserLog ADD COLUMN Goal INTEGER NOT NULL DEFAULT 0` cuando falta la columna.
- Se añadió manejo de excepciones en `Dashboard.OnInitializedAsync` para evitar caída silenciosa de render y registrar el error en logs.

**Principio arquitectónico reforzado:**
- Cambios de dominio (`Model`) deben ir acompañados de migración de persistencia (`DB schema migration`) para mantener compatibilidad con datos ya desplegados.

### **Fase 4: Módulo de Registro Nutricional Inteligente (Nuevo Core)**
- [x] **Vista de Distribución de Metas:** Crear una nueva vista accesible para personalizar la distribución de macronutrientes (Proteínas, Grasas, Carbos) tomando como límite las kilocalorías objetivo ya computadas.
- [x] **Búsqueda Avanzada de Alimentos:** Habilitar el módulo `FoodsRecord.razor` integrando peticiones HTTP mediante `IHttpClientFactory` hacia la OpenFoodFacts API (`https://world.openfoodfacts.org/api/v0/product/[barcode].json`). 
- [x] **Algoritmo de Consumo Dinámico:** Diseñar la lógica del sistema general donde, una vez registrado el alimento encontrado a la "Dieta de Hoy", se descuenten en tiempo real las calorías y variables nutricionales de las metas diarias permitidas estipuladas por el usuario.
