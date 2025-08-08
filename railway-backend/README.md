# Whiskaner News API - Railway Deployment

## Archivos necesarios para Railway:

1. **package.json** - Configuración del proyecto Node.js
2. **server.js** - Servidor principal con CORS configurado

## Variables de entorno requeridas:

```
ALLOWED_ORIGINS=https://appsiss.com
```

## Deployment en Railway:

1. Subir los archivos `package.json` y `server.js`
2. Configurar la variable de entorno `ALLOWED_ORIGINS`
3. Railway detectará automáticamente que es un proyecto Node.js
4. El servidor se iniciará con `npm start`

## Endpoints disponibles:

- `/health` - Health check
- `/api/news` - Todas las noticias
- `/api/news/breaking` - Solo breaking news
- `/api/stats` - Estadísticas

## CORS configurado para:
- https://appsiss.com