@echo off
echo ============================================
echo BUILD PWA AUTOMATICO
echo ============================================
echo.

echo 1. Limpiando Flutter...
C:\flutter\bin\flutter clean

echo.
echo 2. Obteniendo dependencias...
C:\flutter\bin\flutter pub get

echo.
echo 3. Construyendo PWA para produccion...
C:\flutter\bin\flutter build web --release

echo.
echo 4. PWA construido exitosamente!
echo Archivos en: build/web/
echo.

echo 5. ¿Quieres probar el PWA localmente? (s/n)
set /p choice=
if /i "%choice%"=="s" (
    echo.
    echo Iniciando servidor local en puerto 8000...
    echo Abre tu navegador en: http://localhost:8000
    echo Para probar en movil: http://TU_IP:8000
    echo.
    cd build/web
    python -m http.server 8000
)

echo.
echo ============================================
echo ✅ PWA LISTO PARA USAR
echo ============================================
echo.
echo SIGUIENTE PASO:
echo 1. Probar en navegador: http://localhost:8000
echo 2. Probar en movil conectado a misma WiFi
echo 3. Agregar a pantalla de inicio (PWA)
echo 4. Verificar que las noticias cargan correctamente
echo.
pause