# 🍎 GUÍA COMPLETA: SUBIR APP A APPLE APP STORE

## 📋 **REQUISITOS PREVIOS**

### 1. **Hardware y Software Necesario**
- ✅ **Mac** (MacBook, iMac, Mac Mini, etc.)
- ✅ **Xcode** (última versión desde Mac App Store)
- ✅ **Flutter** instalado y configurado
- ✅ **Cuenta de Apple Developer** ($99 USD/año)

### 2. **Cuentas Necesarias**
- 🔑 **Apple ID** personal
- 💳 **Apple Developer Account** (pago anual $99 USD)
- 📱 **App Store Connect** (incluido con Developer Account)

---

## 🛠️ **PASO 1: CONFIGURAR ENTORNO iOS**

### 1.1 Instalar Xcode
```bash
# Descargar desde Mac App Store
# O desde Apple Developer Portal
```

### 1.2 Instalar Herramientas de Línea de Comandos
```bash
sudo xcode-select --install
```

### 1.3 Verificar Flutter para iOS
```bash
flutter doctor
```

---

## 📱 **PASO 2: CONFIGURAR PROYECTO iOS**

### 2.1 Abrir Proyecto iOS
```bash
cd "tu-proyecto-flutter"
open ios/Runner.xcworkspace
```

### 2.2 Configurar Bundle Identifier
1. En Xcode, selecciona **Runner** en el navegador
2. Ve a **General** tab
3. Cambia **Bundle Identifier** a algo único:
   ```
   com.tuempresa.whiskaner
   ```

### 2.3 Configurar Team y Signing
1. En **Signing & Capabilities**
2. Selecciona tu **Team** (Apple Developer Account)
3. Habilita **Automatically manage signing**

---

## 🎨 **PASO 3: CONFIGURAR METADATOS DE LA APP**

### 3.1 Actualizar Info.plist
Editar `ios/Runner/Info.plist`:
```xml
<key>CFBundleDisplayName</key>
<string>Whiskaner</string>

<key>CFBundleName</key>
<string>Whiskaner</string>

<key>CFBundleShortVersionString</key>
<string>1.0.3</string>

<key>CFBundleVersion</key>
<string>7</string>
```

### 3.2 Configurar Iconos
1. Crear iconos en diferentes tamaños:
   - 1024x1024 (App Store)
   - 180x180 (iPhone)
   - 167x167 (iPad Pro)
   - 152x152 (iPad)
   - 120x120 (iPhone)
   - Y más...

2. Agregar a `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

### 3.3 Configurar Launch Screen
Editar `ios/Runner/Base.lproj/LaunchScreen.storyboard`

---

## 🔐 **PASO 4: CERTIFICADOS Y PROVISIONING**

### 4.1 Crear App ID
1. Ve a [Apple Developer Portal](https://developer.apple.com)
2. **Certificates, Identifiers & Profiles**
3. **Identifiers** → **App IDs**
4. Crear nuevo App ID con tu Bundle Identifier

### 4.2 Crear Certificados
```bash
# Xcode lo hace automáticamente si tienes "Automatically manage signing"
# O manualmente en Apple Developer Portal
```

### 4.3 Crear Provisioning Profile
- **Development** (para testing)
- **Distribution** (para App Store)

---

## 🏗️ **PASO 5: COMPILAR PARA iOS**

### 5.1 Limpiar Proyecto
```bash
flutter clean
flutter pub get
cd ios
pod install
cd ..
```

### 5.2 Compilar Release para iOS
```bash
flutter build ios --release
```

### 5.3 Crear Archive en Xcode
1. Abrir `ios/Runner.xcworkspace` en Xcode
2. Seleccionar **Any iOS Device** como destino
3. **Product** → **Archive**
4. Esperar a que compile

---

## 📤 **PASO 6: SUBIR A APP STORE CONNECT**

### 6.1 Crear App en App Store Connect
1. Ve a [App Store Connect](https://appstoreconnect.apple.com)
2. **My Apps** → **+** → **New App**
3. Llenar información:
   - **Name**: Whiskaner
   - **Bundle ID**: tu bundle identifier
   - **SKU**: código único
   - **User Access**: Full Access

### 6.2 Upload desde Xcode
1. En **Xcode Organizer** (después del Archive)
2. Seleccionar tu archive
3. **Distribute App**
4. **App Store Connect**
5. **Upload**
6. Seguir el wizard

### 6.3 Alternativa: Application Loader
```bash
# O usar altool desde terminal
xcrun altool --upload-app -f "path/to/app.ipa" -u "tu-apple-id" -p "app-specific-password"
```

---

## 📝 **PASO 7: CONFIGURAR METADATOS EN APP STORE CONNECT**

### 7.1 Información de la App
- **Nombre**: Whiskaner
- **Subtítulo**: Professional Tools for Whisky Enthusiasts
- **Descripción**: Descripción detallada de tu app
- **Palabras clave**: whisky, whiskey, tasting, notes, etc.
- **URL de soporte**: tu website
- **URL de marketing**: tu website

### 7.2 Screenshots Requeridos
**iPhone 6.7"** (iPhone 14 Pro Max, 15 Pro Max):
- 1290 x 2796 pixels
- Mínimo 3 screenshots, máximo 10

**iPhone 6.5"** (iPhone 11 Pro Max, XS Max):
- 1242 x 2688 pixels

**iPhone 5.5"** (iPhone 8 Plus):
- 1242 x 2208 pixels

**iPad Pro (6th gen) 12.9"**:
- 2048 x 2732 pixels

### 7.3 Información Adicional
- **Categoría**: Food & Drink
- **Clasificación de contenido**: Completar cuestionario
- **Información de contacto**
- **Notas de revisión** (para Apple)

---

## 🔍 **PASO 8: REVISIÓN Y ENVÍO**

### 8.1 Preparar para Revisión
1. **Pricing and Availability**:
   - Precio: Gratis o de pago
   - Disponibilidad por países

2. **App Review Information**:
   - Información de contacto
   - Notas para el revisor
   - Credenciales de prueba (si requiere login)

### 8.2 Enviar para Revisión
1. Verificar que todo esté completo
2. **Submit for Review**
3. Esperar respuesta de Apple (1-7 días típicamente)

---

## ⚠️ **CONSIDERACIONES ESPECIALES PARA TU APP**

### 8.1 Sin Firebase
✅ **Ventaja**: No necesitas configurar Firebase para iOS
✅ **Menos dependencias**: Compilación más rápida

### 8.2 OpenAI Integration
⚠️ **Importante**: Mencionar en las notas de revisión que usas OpenAI
⚠️ **Política**: Asegúrate de cumplir con las políticas de Apple sobre AI

### 8.3 Funcionalidades Específicas
- **Camera**: Agregar permisos en Info.plist
- **Photo Library**: Agregar permisos
- **Internet**: Ya incluido por defecto

---

## 📋 **CHECKLIST FINAL**

### Antes de Enviar:
- [ ] App compila sin errores en Release
- [ ] Iconos en todos los tamaños
- [ ] Screenshots de calidad
- [ ] Descripción completa y atractiva
- [ ] Información de contacto correcta
- [ ] Política de privacidad (si recolectas datos)
- [ ] Términos de servicio
- [ ] Probado en dispositivos reales
- [ ] Cumple con App Store Guidelines

### Información Requerida:
- [ ] Bundle Identifier único
- [ ] Certificados válidos
- [ ] Provisioning profiles
- [ ] App Store Connect configurado
- [ ] Metadatos completos
- [ ] Screenshots en todos los tamaños requeridos

---

## 🚀 **COMANDOS RÁPIDOS**

### Compilar y Preparar:
```bash
# Limpiar
flutter clean && flutter pub get

# Compilar iOS
flutter build ios --release

# Abrir en Xcode
open ios/Runner.xcworkspace
```

### Verificar Configuración:
```bash
# Verificar Flutter
flutter doctor

# Verificar dispositivos iOS
flutter devices

# Ejecutar en simulador
flutter run -d "iPhone 15 Pro"
```

---

## 💡 **TIPS IMPORTANTES**

1. **Tiempo**: El proceso completo puede tomar 1-2 semanas la primera vez
2. **Paciencia**: Apple puede rechazar por detalles menores
3. **Testing**: Prueba exhaustivamente antes de enviar
4. **Documentación**: Mantén notas detalladas del proceso
5. **Backup**: Guarda todos los certificados y profiles

---

## 🆘 **PROBLEMAS COMUNES**

### Error de Signing:
```bash
# Limpiar derived data
rm -rf ~/Library/Developer/Xcode/DerivedData
```

### Error de Provisioning:
- Verificar Bundle ID coincide
- Regenerar provisioning profiles
- Verificar certificados no expirados

### Error de Upload:
- Verificar versión no existe ya
- Incrementar build number
- Verificar tamaño de app < 4GB

---

## 📞 **RECURSOS ADICIONALES**

- [Apple Developer Documentation](https://developer.apple.com/documentation/)
- [App Store Review Guidelines](https://developer.apple.com/app-store/review/guidelines/)
- [Flutter iOS Deployment](https://docs.flutter.dev/deployment/ios)
- [App Store Connect Help](https://help.apple.com/app-store-connect/)

---

**¡Éxito con tu app en la App Store! 🎉**