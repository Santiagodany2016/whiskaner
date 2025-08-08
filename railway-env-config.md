# Configuración de Variables de Entorno para Railway

## Variables de Entorno Necesarias

Para solucionar el problema CORS, necesitas configurar estas variables de entorno en Railway:

### 1. Variables de Base de Datos
```
DB_HOST=<tu-host-de-base-de-datos>
DB_PORT=3306
DB_NAME=whisky_news
DB_USER=<tu-usuario>
DB_PASSWORD=<tu-password>
```

### 2. Variables de Seguridad
```
JWT_SECRET=tu_super_secreto_jwt_key_aqui_hazlo_largo_y_aleatorio_123456789
JWT_EXPIRES_IN=24h
```

### 3. Variables de Servidor
```
PORT=3000
NODE_ENV=production
```

### 4. **CORS - CRÍTICO PARA SOLUCIONAR EL PROBLEMA**
```
ALLOWED_ORIGINS=https://appsiss.com
```

### 5. Variables de Rate Limiting
```
RATE_LIMIT_WINDOW_MS=900000
RATE_LIMIT_MAX_REQUESTS=100
```

## Pasos para Configurar en Railway:

1. Ve a tu proyecto en Railway
2. Selecciona tu servicio backend
3. Ve a la pestaña "Variables"
4. Agrega cada variable de entorno listada arriba
5. **IMPORTANTE**: Asegúrate de que `ALLOWED_ORIGINS` incluya `https://appsiss.com`
6. Redeploy el servicio

## Verificación:

Después de configurar las variables, el endpoint `/health` debería responder correctamente desde `https://appsiss.com`.

## Código CORS del Backend:

El backend ya tiene la configuración CORS correcta en `server.js` líneas 65-70:

```javascript
const corsOptions = {
  origin: process.env.ALLOWED_ORIGINS?.split(',') || ['https://appsiss.com'],
  credentials: true,
  optionsSuccessStatus: 200
};
app.use(cors(corsOptions));
```

Solo necesita que la variable `ALLOWED_ORIGINS` esté configurada correctamente.