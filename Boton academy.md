# Botón Whiskaner Academy - Especificaciones de Diseño

## 📍 Ubicación en la Landing Page

El botón de Whiskaner Academy se encuentra posicionado en la **esquina superior derecha** de la sección Hero de la página Landing.

- **Posición:** `Positioned(top: 40.0, right: 24.0)`
- **Archivo componente:** [`lib/components/academy_app_bar_button.dart`](lib/components/academy_app_bar_button.dart)
- **Implementación en Landing:** [`lib/pages/landing/landing_widget.dart`](lib/pages/landing/landing_widget.dart:140-144)

## 🎨 Estructura Visual

### Contenedor Principal
```dart
Container(
  padding: EdgeInsetsDirectional.fromSTEB(10.0, 6.0, 10.0, 6.0),
  decoration: BoxDecoration(
    gradient: LinearGradient(...),
    borderRadius: BorderRadius.circular(25.0),
    border: Border.all(...),
    boxShadow: [...]
  )
)
```

### Elementos Internos
- **Ícono:** `Icons.school` (tamaño: 12.0px)
- **Texto:** "ACADEMY" 
- **Layout:** Row horizontal con ícono + texto

## 🌈 Esquema de Colores

### Gradiente Principal
```dart
LinearGradient(
  colors: [
    Color(0xFFFA9038), // Naranja
    Color(0xFFE8822A), // Naranja más oscuro  
    Color(0xFFB8860B), // Dorado
    Color(0xFF8A2BE2), // Violeta
  ],
  stops: [0.0, 0.3, 0.7, 1.0],
  begin: AlignmentDirectional(-1.0, -1.0),
  end: AlignmentDirectional(1.0, 1.0),
)
```

### Colores Específicos
- **Borde:** `Color(0xFFFFD700)` (Dorado) - 1.5px
- **Texto:** `Colors.white` 
- **Ícono:** `Colors.white`
- **Fondo del ícono:** `Color(0x30FFFFFF)` (Blanco semi-transparente)

## ✨ Efectos 3D y Sombras

### Sombras Múltiples
1. **Sombra Principal (Profundidad)**
   ```dart
   BoxShadow(
     blurRadius: 8.0,
     color: Color(0x60000000), // Negro 60% opacidad
     offset: Offset(0.0, 4.0),
     spreadRadius: 0.0,
   )
   ```

2. **Sombra Interna (Efecto 3D)**
   ```dart
   BoxShadow(
     blurRadius: 4.0,
     color: Color(0x80FA9038), // Naranja 80% opacidad
     offset: Offset(0.0, -2.0),
     spreadRadius: -2.0,
   )
   ```

3. **Brillo Superior**
   ```dart
   BoxShadow(
     blurRadius: 6.0,
     color: Color(0x40FFFFFF), // Blanco 40% opacidad
     offset: Offset(0.0, -1.0),
     spreadRadius: -1.0,
   )
   ```

### Overlay de Profundidad
```dart
LinearGradient(
  colors: [
    Color(0x20FFFFFF), // Brillo superior
    Color(0x00FFFFFF), // Transparente en el medio
    Color(0x30000000), // Sombra inferior
  ],
  stops: [0.0, 0.5, 1.0],
  begin: AlignmentDirectional(0.0, -1.0),
  end: AlignmentDirectional(0.0, 1.0),
)
```

## 📝 Tipografía

### Texto "ACADEMY"
- **Fuente:** Product Sans
- **Tamaño:** 9.0px
- **Peso:** FontWeight.bold
- **Color:** Colors.white
- **Espaciado de letras:** 0.8
- **Sombra del texto:**
  ```dart
  Shadow(
    color: Color(0x80000000),
    offset: Offset(1.0, 1.0),
    blurRadius: 2.0,
  )
  ```

## 🔧 Dimensiones y Espaciado

### Padding y Márgenes
- **Padding del contenedor:** `EdgeInsetsDirectional.fromSTEB(10.0, 6.0, 10.0, 6.0)`
- **Padding externo:** `EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0)`
- **Separación ícono-texto:** `SizedBox(width: 8.0)`

### Bordes Redondeados
- **Contenedor principal:** `BorderRadius.circular(25.0)`
- **Overlay interno:** `BorderRadius.circular(24.0)`
- **Fondo del ícono:** `BorderRadius.circular(12.0)`

## 🎯 Funcionalidad

### Interacción
- **Tipo:** `InkWell` (efecto ripple)
- **Acción:** Navegación a `WhiskanerAcademyPage()`
- **Evento Firebase:** `'ACADEMY_APPBAR_BUTTON_PRESSED'`

### Navegación
```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => WhiskanerAcademyPage(),
  ),
);
```

## 📱 Responsividad

- **Tamaño:** Adaptativo (`MainAxisSize.min`)
- **Posicionamiento:** Absoluto en la esquina superior derecha
- **Comportamiento:** Mantiene proporciones en diferentes tamaños de pantalla

## 🎨 Características Visuales Destacadas

1. **Gradiente Multi-Color:** Transición suave de naranja a violeta
2. **Efecto 3D:** Múltiples sombras para crear profundidad
3. **Borde Dorado:** Contorno elegante que resalta el botón
4. **Ícono Educativo:** `Icons.school` que representa la academia
5. **Tipografía Bold:** Texto en mayúsculas con espaciado amplio
6. **Overlay de Brillo:** Gradiente interno para efecto de iluminación

## 🔗 Archivos Relacionados

- **Componente:** [`lib/components/academy_app_bar_button.dart`](lib/components/academy_app_bar_button.dart)
- **Página destino:** [`lib/pages/whiskaner_academy/whiskaner_academy_page.dart`](lib/pages/whiskaner_academy/whiskaner_academy_page.dart)
- **Implementación:** [`lib/pages/landing/landing_widget.dart`](lib/pages/landing/landing_widget.dart:6) (import)
- **Uso:** [`lib/pages/landing/landing_widget.dart`](lib/pages/landing/landing_widget.dart:143) (implementación)