# API REST Personalizada — Master Plan
## Sistema Breaking News para Whiskaner

### 🎯 Objetivo
Implementar una sección "Breaking News" que se actualice automáticamente desde una API REST externa, permitiendo publicar:
- 🎥 Videos de whisky
- 🎧 Podcasts especializados
- 📰 Artículos de noticias
- 📚 Libros y publicaciones
- 🎪 Eventos y actividades mundiales

### 🏗️ Arquitectura del Sistema

#### 1. **Frontend (Flutter App)**
- **Modelo**: `NewsItem` ✅
- **Servicio**: `NewsApiService` 🔄
- **Página**: `BreakingNewsPage` ⏳
- **Integración**: Con blog existente ⏳

#### 2. **Backend API REST**
- **Endpoints**:
  - `GET /api/news` - Obtener todas las noticias
  - `GET /api/news/breaking` - Solo noticias breaking
  - `GET /api/news/type/{type}` - Por tipo (video, podcast, etc.)
  - `POST /api/news` - Crear nueva noticia (admin)
  - `PUT /api/news/{id}` - Actualizar noticia (admin)
  - `DELETE /api/news/{id}` - Eliminar noticia (admin)

#### 3. **Base de Datos**
```sql
CREATE TABLE news_items (
    id VARCHAR(50) PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    summary TEXT,
    url VARCHAR(500),
    type ENUM('video', 'podcast', 'article', 'book', 'event'),
    source VARCHAR(100),
    image_url VARCHAR(500),
    published_date DATETIME,
    tags JSON,
    is_breaking BOOLEAN DEFAULT FALSE,
    region VARCHAR(50) DEFAULT 'global',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

### 📱 Funcionalidades de la App

#### **Breaking News Page**
- Lista de noticias ordenadas por fecha
- Filtros por tipo de contenido
- Indicador visual para noticias "breaking"
- Pull-to-refresh para actualizar
- Navegación a enlaces externos
- Diseño consistente con el blog existente

#### **Integración con Blog**
- Sección "Latest News" en la página principal del blog
- Enlaces cruzados entre blog y breaking news
- Diseño visual homogéneo

### 🔧 Tecnologías Sugeridas para Backend

#### **Opción 1: Node.js + Express**
```javascript
// Ejemplo de endpoint
app.get('/api/news', async (req, res) => {
  const { type, breaking, limit = 20 } = req.query;
  // Lógica de filtrado y paginación
});
```

#### **Opción 2: Python + FastAPI**
```python
@app.get("/api/news")
async def get_news(type: str = None, breaking: bool = None):
    # Lógica de consulta
    return news_items
```

#### **Opción 3: PHP + Laravel**
```php
Route::get('/api/news', [NewsController::class, 'index']);
```

### 🚀 Plan de Implementación Detallado

## **FASE 1: PREPARACIÓN Y FUNDAMENTOS** ⚙️

### **Paso 1.1: Configuración de Dependencias**
```yaml
# Agregar a pubspec.yaml
dependencies:
  http: ^1.1.0
  connectivity_plus: ^5.0.2
  shared_preferences: ^2.2.2
```

### **Paso 1.2: Estructura de Archivos**
```
lib/
├── models/
│   └── news_item.dart ✅
├── services/
│   ├── news_api_service.dart 🔄
│   └── connectivity_service.dart ⏳
├── pages/
│   └── breaking_news/
│       ├── breaking_news_page.dart ⏳
│       └── news_detail_page.dart ⏳
└── utils/
    └── constants.dart ⏳
```

## **FASE 2: DESARROLLO FRONTEND** 📱

### **Paso 2.1: Servicio API REST** 🔄
- **Tiempo estimado**: 2-3 horas
- **Prioridad**: ALTA
- **Archivos**: `lib/services/news_api_service.dart`
- **Funcionalidades**:
  - ✅ Configuración base HTTP client
  - ⏳ Método `fetchAllNews()`
  - ⏳ Método `fetchBreakingNews()`
  - ⏳ Método `fetchNewsByType()`
  - ⏳ Manejo de errores y timeouts
  - ⏳ Cache local con SharedPreferences

### **Paso 2.2: Servicio de Conectividad** ⏳
- **Tiempo estimado**: 1 hora
- **Prioridad**: MEDIA
- **Funcionalidades**:
  - Verificar conexión a internet
  - Modo offline con cache
  - Sincronización automática

### **Paso 2.3: Página Principal Breaking News** ⏳
- **Tiempo estimado**: 4-5 horas
- **Prioridad**: ALTA
- **Componentes**:
  - AppBar con diseño consistente
  - Lista de noticias con pull-to-refresh
  - Filtros por tipo de contenido
  - Indicadores de estado (loading, error, empty)
  - Navegación a enlaces externos

### **Paso 2.4: Página de Detalle de Noticia** ⏳
- **Tiempo estimado**: 2-3 horas
- **Prioridad**: MEDIA
- **Componentes**:
  - Vista completa de la noticia
  - Botón para abrir enlace externo
  - Compartir noticia
  - Noticias relacionadas

## **FASE 3: INTEGRACIÓN CON BLOG EXISTENTE** 🔗

### **Paso 3.1: Modificar Blog List Page** ⏳
- **Tiempo estimado**: 2 horas
- **Archivo**: `lib/pages/blog/blog_list_page.dart`
- **Cambios**:
  - Agregar sección "Latest News" al inicio
  - Mostrar 3-5 noticias más recientes
  - Botón "Ver todas las noticias"

### **Paso 3.2: Actualizar Navegación** ⏳
- **Tiempo estimado**: 1 hora
- **Archivo**: `lib/flutter_flow/nav/nav.dart`
- **Cambios**:
  - Agregar ruta `/breaking-news`
  - Configurar parámetros de navegación

## **FASE 4: BACKEND API DEVELOPMENT** 🖥️

### **Paso 4.1: Configuración del Servidor** ⏳
- **Tiempo estimado**: 3-4 horas
- **Tecnología recomendada**: Node.js + Express
- **Estructura**:
```
whisky-news-api/
├── server.js
├── routes/
│   └── news.js
├── models/
│   └── NewsItem.js
├── middleware/
│   ├── auth.js
│   └── cors.js
└── config/
    └── database.js
```

### **Paso 4.2: Base de Datos** ⏳
- **Tiempo estimado**: 2 horas
- **Tecnología**: MySQL/PostgreSQL
- **Scripts**:
  - Crear tabla `news_items`
  - Insertar datos de ejemplo
  - Configurar índices

### **Paso 4.3: Endpoints API** ⏳
- **Tiempo estimado**: 4-5 horas
- **Endpoints**:
  - `GET /api/news` - Todas las noticias
  - `GET /api/news/breaking` - Solo breaking news
  - `GET /api/news/type/:type` - Por tipo
  - `POST /api/news` - Crear (admin)
  - `PUT /api/news/:id` - Actualizar (admin)
  - `DELETE /api/news/:id` - Eliminar (admin)

### **Paso 4.4: Autenticación Admin** ⏳
- **Tiempo estimado**: 3 horas
- **Tecnología**: JWT
- **Funcionalidades**:
  - Login admin
  - Middleware de autenticación
  - Protección de endpoints

## **FASE 5: PANEL DE ADMINISTRACIÓN** 👨‍💼

### **Paso 5.1: Frontend Admin** ⏳
- **Tiempo estimado**: 6-8 horas
- **Tecnología**: React/Vue.js (simple)
- **Funcionalidades**:
  - Login de administrador
  - CRUD completo de noticias
  - Preview de noticias
  - Subida de imágenes

### **Paso 5.2: Gestión de Contenido** ⏳
- **Tiempo estimado**: 2-3 horas
- **Funcionalidades**:
  - Programar publicaciones
  - Marcar como "breaking news"
  - Categorización automática
  - Validación de URLs

## **FASE 6: DESPLIEGUE Y PRODUCCIÓN** 🚀

### **Paso 6.1: Hosting Backend** ⏳
- **Tiempo estimado**: 2-3 horas
- **Opciones recomendadas**:
  - **Heroku** (fácil, gratis para empezar)
  - **DigitalOcean** (más control, $5/mes)
  - **Railway** (moderno, fácil deploy)

### **Paso 6.2: Base de Datos en la Nube** ⏳
- **Tiempo estimado**: 1-2 horas
- **Opciones**:
  - **PlanetScale** (MySQL, gratis)
  - **Supabase** (PostgreSQL, gratis)
  - **AWS RDS** (más robusto)

### **Paso 6.3: Configuración de Producción** ⏳
- **Tiempo estimado**: 2 horas
- **Tareas**:
  - Configurar variables de entorno
  - HTTPS con certificado SSL
  - CORS para dominios específicos
  - Rate limiting
  - Logs y monitoreo

## **FASE 7: TESTING Y OPTIMIZACIÓN** 🧪

### **Paso 7.1: Testing Frontend** ⏳
- **Tiempo estimado**: 3-4 horas
- **Pruebas**:
  - Carga de noticias
  - Filtros y búsqueda
  - Modo offline
  - Navegación entre páginas
  - Responsive design

### **Paso 7.2: Testing Backend** ⏳
- **Tiempo estimado**: 2-3 horas
- **Pruebas**:
  - Endpoints API
  - Autenticación
  - Manejo de errores
  - Performance con muchas noticias

### **Paso 7.3: Optimización** ⏳
- **Tiempo estimado**: 2 horas
- **Mejoras**:
  - Cache de imágenes
  - Paginación de noticias
  - Compresión de respuestas
  - Lazy loading

## **CRONOGRAMA ESTIMADO** 📅

| Fase | Duración | Dependencias |
|------|----------|--------------|
| Fase 1 | 1 día | Ninguna |
| Fase 2 | 2-3 días | Fase 1 |
| Fase 3 | 1 día | Fase 2 |
| Fase 4 | 3-4 días | Ninguna (paralelo) |
| Fase 5 | 2-3 días | Fase 4 |
| Fase 6 | 1-2 días | Fases 4-5 |
| Fase 7 | 1-2 días | Todas las anteriores |

**TOTAL ESTIMADO**: 11-16 días de desarrollo

## **PRIORIDADES PARA MVP** 🎯

### **Versión 1.0 (MVP - 1 semana)**
1. ✅ Modelo NewsItem
2. 🔄 Servicio API básico
3. ⏳ Página Breaking News simple
4. ⏳ Backend con datos estáticos
5. ⏳ Deploy básico

### **Versión 1.1 (2 semanas)**
6. ⏳ Integración con blog
7. ⏳ Panel admin básico
8. ⏳ Cache y offline mode

### **Versión 1.2 (3 semanas)**
9. ⏳ Filtros avanzados
10. ⏳ Notificaciones push
11. ⏳ Analytics y métricas

### 📊 Estructura de Datos de Ejemplo

```json
{
  "id": "news_001",
  "title": "Macallan Releases Limited Edition 50-Year-Old",
  "summary": "The Macallan unveils an exclusive 50-year-old single malt with only 200 bottles worldwide.",
  "url": "https://example.com/macallan-50-year",
  "type": "article",
  "source": "Whisky Magazine",
  "image_url": "https://example.com/images/macallan-50.jpg",
  "published_date": "2025-01-20T10:00:00Z",
  "tags": ["macallan", "limited-edition", "single-malt", "scotland"],
  "is_breaking": true,
  "region": "scotland"
}
```

### 🎨 Diseño UI/UX

#### **Elementos Visuales**
- 🔴 Badge "BREAKING" para noticias urgentes
- 🎥📰🎧📚🎪 Iconos por tipo de contenido
- ⏰ Timestamps relativos ("2h ago", "Yesterday")
- 🌍 Indicadores de región
- 🏷️ Tags con colores temáticos

#### **Navegación**
- Tab "Breaking News" en el menú principal
- Sección destacada en la página de inicio
- Enlaces desde el blog tradicional

### 🔒 Consideraciones de Seguridad

1. **API Rate Limiting**: Prevenir abuso
2. **Autenticación**: JWT para operaciones admin
3. **Validación**: Sanitizar inputs
4. **HTTPS**: Comunicación segura
5. **CORS**: Configurar dominios permitidos

### 📈 Métricas y Analytics

- Clicks en noticias por tipo
- Tiempo de permanencia
- Noticias más populares
- Regiones de mayor interés
- Frecuencia de actualización

---

**Estado Actual**: Implementando servicio API REST en Flutter
**Próximo Paso**: Crear `NewsApiService` para consumir la API
