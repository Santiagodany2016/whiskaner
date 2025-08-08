# 🖥️ HOSTING - Backend API & Admin Panel

## Estructura del Backend

```
whisky-news-api/
├── server.js                 # Servidor principal
├── package.json              # Dependencias Node.js
├── .env                      # Variables de entorno
├── routes/
│   ├── news.js              # Endpoints de noticias
│   └── auth.js              # Autenticación admin
├── models/
│   └── NewsItem.js          # Modelo de base de datos
├── middleware/
│   ├── auth.js              # Middleware JWT
│   ├── cors.js              # Configuración CORS
│   └── validation.js        # Validación de datos
├── config/
│   ├── database.js          # Configuración DB
│   └── constants.js         # Constantes del servidor
├── controllers/
│   ├── newsController.js    # Lógica de noticias
│   └── authController.js    # Lógica de autenticación
├── utils/
│   ├── logger.js            # Sistema de logs
│   └── helpers.js           # Funciones auxiliares
├── admin-panel/             # Panel de administración
│   ├── index.html
│   ├── css/
│   ├── js/
│   └── assets/
└── docs/
    └── api-documentation.md  # Documentación API
```

## Tecnologías Recomendadas

### Backend API
- **Node.js + Express** (Rápido y fácil)
- **MySQL/PostgreSQL** (Base de datos)
- **JWT** (Autenticación)
- **Multer** (Subida de archivos)

### Hosting Options
1. **Heroku** (Fácil deploy, gratis para empezar)
2. **Railway** (Moderno, fácil configuración)
3. **DigitalOcean** (Más control, $5/mes)
4. **Vercel** (Para APIs simples)

### Base de Datos
1. **PlanetScale** (MySQL, gratis)
2. **Supabase** (PostgreSQL, gratis)
3. **AWS RDS** (Más robusto)

## Endpoints API

### Públicos (Sin autenticación)
```
GET  /api/news              # Todas las noticias
GET  /api/news/breaking     # Solo breaking news
GET  /api/news/type/:type   # Por tipo (video, podcast, etc.)
GET  /api/news/:id          # Noticia específica
```

### Privados (Requieren autenticación)
```
POST   /api/auth/login      # Login admin
POST   /api/news            # Crear noticia
PUT    /api/news/:id        # Actualizar noticia
DELETE /api/news/:id        # Eliminar noticia
```

## Base de Datos Schema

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

CREATE TABLE admin_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

## Variables de Entorno (.env)

```env
# Base de datos
DB_HOST=localhost
DB_PORT=3306
DB_NAME=whisky_news
DB_USER=your_user
DB_PASSWORD=your_password

# JWT
JWT_SECRET=your_super_secret_key
JWT_EXPIRES_IN=24h

# Servidor
PORT=3000
NODE_ENV=production

# CORS
ALLOWED_ORIGINS=https://your-app.com,http://localhost:3000

# Cloudinary (para imágenes)
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret
```

## Panel de Administración

### Funcionalidades
- ✅ Login seguro con JWT
- ✅ CRUD completo de noticias
- ✅ Subida de imágenes
- ✅ Preview de noticias
- ✅ Marcar como "breaking news"
- ✅ Programar publicaciones
- ✅ Estadísticas básicas

### Tecnología
- **HTML/CSS/JavaScript** (Simple y efectivo)
- **Bootstrap** (Para diseño responsive)
- **Chart.js** (Para gráficos)

## Archivos a Crear

### 1. Backend Core
- `server.js` - Servidor principal
- `package.json` - Dependencias
- `.env.example` - Ejemplo de variables

### 2. Rutas y Controladores
- `routes/news.js` - Endpoints de noticias
- `controllers/newsController.js` - Lógica de negocio

### 3. Base de Datos
- `config/database.js` - Conexión DB
- `migrations/001_create_tables.sql` - Scripts SQL

### 4. Panel Admin
- `admin-panel/index.html` - Interfaz principal
- `admin-panel/js/app.js` - Lógica frontend

### 5. Documentación
- `docs/api-documentation.md` - Documentación completa
- `docs/deployment-guide.md` - Guía de despliegue

## Deploy Checklist

### Preparación
- [ ] Configurar variables de entorno
- [ ] Crear base de datos en la nube
- [ ] Configurar CORS para dominios específicos
- [ ] Generar JWT secret seguro

### Despliegue
- [ ] Subir código a GitHub
- [ ] Conectar con servicio de hosting
- [ ] Configurar dominio personalizado
- [ ] Configurar HTTPS/SSL

### Post-Deploy
- [ ] Probar todos los endpoints
- [ ] Verificar panel de administración
- [ ] Configurar monitoreo y logs
- [ ] Crear usuario admin inicial

## Costos Estimados

### Opción Gratuita
- **Heroku** (Free tier)
- **PlanetScale** (Free tier)
- **Cloudinary** (Free tier)
- **Total**: $0/mes

### Opción Profesional
- **DigitalOcean Droplet**: $5/mes
- **Managed Database**: $15/mes
- **CDN/Storage**: $5/mes
- **Total**: $25/mes

## Estado Actual
- ⏳ Pendiente: Crear todos los archivos del backend
- ⏳ Pendiente: Configurar base de datos
- ⏳ Pendiente: Implementar panel admin
- ⏳ Pendiente: Deploy y configuración