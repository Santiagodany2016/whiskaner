# 📱 FLUTTER - Breaking News Implementation

## Estructura de Archivos Flutter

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
├── utils/
│   └── api_constants.dart ⏳
└── widgets/
    └── news_card_widget.dart ⏳
```

## Dependencias Requeridas

```yaml
# Agregar a pubspec.yaml
dependencies:
  http: ^1.1.0
  connectivity_plus: ^5.0.2
  shared_preferences: ^2.2.2
  url_launcher: ^6.2.2
```

## Archivos a Crear

### 1. Servicios
- `news_api_service.dart` - Consumir API REST
- `connectivity_service.dart` - Manejo de conectividad

### 2. Páginas
- `breaking_news_page.dart` - Lista principal de noticias
- `news_detail_page.dart` - Detalle de noticia individual

### 3. Widgets
- `news_card_widget.dart` - Card reutilizable para noticias
- `news_filter_widget.dart` - Filtros por tipo de contenido

### 4. Utilidades
- `api_constants.dart` - URLs y configuraciones
- `date_formatter.dart` - Formateo de fechas

## Estado Actual
- ✅ Modelo NewsItem creado
- 🔄 Implementando servicio API
- ⏳ Pendiente: páginas y widgets