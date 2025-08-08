# 📤 GUÍA: SUBIR PROYECTO FLUTTER A GITHUB

## 🎯 **PASO A PASO DESDE WINDOWS**

### **PASO 1: PREPARAR ARCHIVOS**
```bash
# En tu carpeta WhiskBackup en Windows:
# 1. Abrir Command Prompt o PowerShell
# 2. Navegar a tu carpeta del proyecto
cd "C:\VSC SITES\WhiskBackup"
```

### **PASO 2: INICIALIZAR GIT**
```bash
# Inicializar repositorio Git
git init

# Agregar todos los archivos
git add .

# Hacer primer commit
git commit -m "Initial commit - Flutter app WhiskBackup"
```

### **PASO 3: CONECTAR CON GITHUB**
```bash
# Conectar con tu repositorio remoto
git remote add origin https://github.com/Santiagodany2016/whiskaner.git

# Subir archivos a GitHub
git push -u origin main
```

---

## 🚨 **SI TIENES PROBLEMAS**

### **Error: "git not found"**
1. Instalar Git desde: https://git-scm.com/download/win
2. Reiniciar Command Prompt
3. Intentar de nuevo

### **Error: "authentication failed"**
1. Usar GitHub Desktop (más fácil)
2. O configurar token personal

---

## 💡 **MÉTODO ALTERNATIVO: GITHUB DESKTOP**

### **OPCIÓN MÁS FÁCIL:**
1. **Descargar GitHub Desktop**: https://desktop.github.com/
2. **Instalar y abrir**
3. **Sign in** con tu cuenta GitHub
4. **Add existing repository** → Seleccionar carpeta WhiskBackup
5. **Publish repository** → Seleccionar "whiskaner"
6. **¡Listo!**

---

## 📋 **VERIFICAR QUE FUNCIONA**

### **Después de subir:**
1. **Ir a**: https://github.com/Santiagodany2016/whiskaner
2. **Verificar que aparecen**:
   - ✅ Carpeta `lib/`
   - ✅ Archivo `pubspec.yaml`
   - ✅ Carpetas `android/` e `ios/`
   - ✅ Archivo `README.md`

---

## ⚡ **COMANDOS RÁPIDOS**

### **Si ya tienes Git instalado:**
```bash
cd "C:\VSC SITES\WhiskBackup"
git init
git add .
git commit -m "Flutter app - WhiskBackup"
git remote add origin https://github.com/Santiagodany2016/whiskaner.git
git push -u origin main
```

### **Si prefieres interfaz gráfica:**
1. GitHub Desktop
2. Drag & Drop tu carpeta
3. Commit & Push

---

## 🎉 **RESULTADO ESPERADO**

Una vez subido exitosamente:
- ✅ **GitHub**: Proyecto visible en tu repositorio
- ✅ **Mac**: Podremos clonarlo con `git clone`
- ✅ **iOS**: Compilar para App Store

---

## 🆘 **¿NECESITAS AYUDA?**

**Dime qué método prefieres:**
1. **Línea de comandos** (más rápido)
2. **GitHub Desktop** (más visual)
3. **Otro método**

**¡Una vez subido, continuamos en el Mac!** 🚀