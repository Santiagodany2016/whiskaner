# 🚀 GUÍA COMPLETA: PWA CON NOTICIAS FUNCIONANDO

## 📋 **PASOS PARA HACER PWA QUE FUNCIONE**

### **PASO 1: Subir Backend a Railway**

#### **1.1 Instalar Railway CLI:**
```bash
npm install -g @railway/cli
```

#### **1.2 Ir al directorio del backend:**
```bash
cd "C:\VSC SITES\Flutterflow\whiskaner\whisky-news-api"
```

#### **1.3 Inicializar Railway:**
```bash
railway login
railway init
```

#### **1.4 Configurar variables de entorno en Railway:**
En el dashboard de Railway, agregar estas variables:
```
DB_HOST=aws.connect.psdb.cloud
DB_USERNAME=tu_usuario_planetscale
DB_PASSWORD=tu_password_planetscale
DB_NAME=whisky-news
DB_PORT=3306
PORT=3001
NODE_ENV=production
```

#### **1.5 Subir a Railway:**
```bash
railway up
```

#### **1.6 Obtener URL de producción:**
Railway te dará una URL como: `https://whisky-news-api-production.up.railway.app`

---

### **PASO 2: Actualizar URL en Flutter (YA HECHO)**

✅ **Ya actualizado** en `lib/services/whisky_news_api_service.dart`:
```dart
static const String _baseUrl = 'https://whisky-news-api-production.up.railway.app/api';
```

**⚠️ IMPORTANTE:** Cambiar `whisky-news-api-production.up.railway.app` por tu URL real de Railway.

---

### **PASO 3: Hacer Build PWA**

#### **3.1 Limpiar Flutter:**
```bash
cd "C:\VSC SITES\Flutterflow\whiskaner\whiskaner_chat"
C:\flutter\bin\flutter clean
C:\flutter\bin\flutter pub get
```

#### **3.2 Hacer build web:**
```bash
C:\flutter\bin\flutter build web --release
```

#### **3.3 Resultado:**
Los archivos PWA estarán en: `build/web/`

---

### **PASO 4: Probar PWA**

#### **4.1 Servir localmente para probar:**
```bash
cd build/web
python -m http.server 8000
```

#### **4.2 Abrir en navegador:**
```
http://localhost:8000
```

#### **4.3 Probar en móvil:**
1. Conectar móvil a misma WiFi
2. Obtener IP de tu PC: `ipconfig`
3. Abrir en móvil: `http://TU_IP:8000`
4. Agregar a pantalla de inicio (PWA)

---

### **PASO 5: Subir PWA a Hosting (Opcional)**

#### **Opción A: Vercel**
```bash
cd build/web
npx vercel --prod
```

#### **Opción B: Netlify**
```bash
cd build/web
npx netlify deploy --prod --dir .
```

---

## 🎯 **VERIFICACIONES**

### **✅ Backend funcionando:**
- Visitar: `https://tu-url-railway.app/health`
- Debe responder: `{"status": "OK", "message": "API funcionando correctamente"}`

### **✅ Noticias funcionando:**
- Visitar: `https://tu-url-railway.app/api/news`
- Debe mostrar las 18 noticias de PlanetScale

### **✅ PWA funcionando:**
- Abrir PWA en móvil
- Ir a sección "NEWS"
- Debe cargar las noticias sin errores

---

## 🔧 **SOLUCIÓN DE PROBLEMAS**

### **Error CORS:**
Agregar en Railway variables:
```
CORS_ORIGIN=*
```

### **Error de conexión a PlanetScale:**
Verificar variables de entorno en Railway dashboard.

### **PWA no carga noticias:**
1. Verificar que backend esté funcionando
2. Verificar URL en `whisky_news_api_service.dart`
3. Hacer nuevo build: `flutter build web --release`

---

## 📱 **RESULTADO FINAL**

✅ **PWA instalable** en móvil
✅ **Cámara funcionando** para escanear whiskies
✅ **Noticias funcionando** desde PlanetScale
✅ **Accesible desde web** en cualquier dispositivo
✅ **Sin dependencia de localhost**

---

## 🚨 **IMPORTANTE**

**ANTES de hacer `flutter build web`:**
1. ✅ Backend subido a Railway
2. ✅ URL actualizada en Flutter
3. ✅ Variables de entorno configuradas
4. ✅ Backend respondiendo en `/health`

**Solo entonces hacer el build PWA.**