# Health and Life App

Bienvenido al repositorio de **Health and Life App**, una aplicación híbrida construida con .NET MAUI y Blazor Web UI (MudBlazor). El objetivo de esta aplicación es gestionar perfiles de usuarios, metas físicas y cálculos biométricos de salud y vida.
El nombre Health and Life fue inspirado del negocio de mi papá del mismo nombre solo que en español "Salud y Vida". El fue quien me inspiró a entrar en el mundo de la salud y el bienestar físico y gracias a él me he mantenido en forma y saludable, tanto en mente como en cuerpo.

## Arquitectura y Tecnologías
- **Framework Ocupado**: .NET 8 u superior / MAUI Blazor Hybrid.
- **Frontend / UI**: Blazor Web Assembly con **MudBlazor** para el diseño de componentes (Material Design).
- **Almacenamiento Local**: SQLite a través de un `DataService` robusto para persistencia sin conexión.
- **Servicios Principales**:
  - `AuthService`: Gestión de registro y login de usuarios.
  - `BiometryService`: Cálculos de TMB (Tasa Metabólica Basal) y control de peso/calorías.
  - `FoodService`: Módulo de conexión con APIs externas para obtener información nutricional de alimentos.
  - `LoggerService`: Sistema de logs estático local en el dispositivo para auditoría y depuración.

## Estructura del Proyecto
- **/Components**: Contiene las páginas (`Pages`) y layouts (`Layout`) de la aplicación web incrustada.
- **/Services**: Lógica de negocio y acceso a datos abstrayendo la vista del backend.
- **/Models**: Modelos relacionales o entidades lógicas (`User`, `UserLog`).
- **/Data**: Contiene la lógica del orquestador de base de datos (`DataService`).
- **/Shared/UI**: Contiene componentes modulares para potenciar la reusabilidad del diseño.