# 🔑 TUS CREDENCIALES DE PLANETSCALE
## Información Extraída de tu Pantalla

---

## 📊 DATOS DE CONEXIÓN IDENTIFICADOS

Basándome en lo que veo en tu pantalla, aquí están tus credenciales:

### 🌐 **HOST**
```
aws.connect.psdb.cloud
```

### 👤 **USERNAME** 
```
ughmxhojmivgj9lvcihm
```

### 🔐 **PASSWORD**
```
pscale_pw_KPfahvcEOctUZHDbidGG36AqoC3820bDQa3yokjVnZk
```

### 🗄️ **DATABASE**
```
whisky-news
```

### 🔌 **SSL**
```
Requerido (ya configurado automáticamente)
```

---

## 📝 ARCHIVO .ENV LISTO PARA USAR

Copia y pega este contenido en un archivo llamado `.env`:

```env
# Credenciales de PlanetScale para whisky-news
DB_HOST=aws.connect.psdb.cloud
DB_USER=ughmxhojmivgj9lvcihm
DB_PASSWORD=pscale_pw_KPfahvcEOctUZHDbidGG36AqoC3820bDQa3yokjVnZk
DB_NAME=whisky-news
DB_PORT=3306

# Configuración adicional
JWT_SECRET=whisky_news_super_secret_key_2025_planetscale
NODE_ENV=development
PORT=3000
ALLOWED_ORIGINS=http://localhost:3000,https://tu-app.com

# SSL (requerido para PlanetScale)
DB_SSL=true
```

---

## 🚀 SCRIPT DE CONFIGURACIÓN AUTOMÁTICA

Crea un archivo llamado `setup-planetscale.js` y pega este código:

```javascript
const mysql = require('mysql2/promise');
require('dotenv').config();

async function setupWhiskyNewsDatabase() {
  console.log('🚀 Configurando base de datos whisky-news en PlanetScale...');
  
  try {
    // Conectar usando tus credenciales
    const connection = await mysql.createConnection({
      host: 'aws.connect.psdb.cloud',
      port: 3306,
      user: 'ughmxhojmivgj9lvcihm',
      password: 'pscale_pw_KPfahvcEOctUZHDbidGG36AqoC3820bDQa3yokjVnZk',
      database: 'whisky-news',
      ssl: { rejectUnauthorized: false }
    });

    console.log('✅ Conectado exitosamente a PlanetScale');
    console.log('📊 Base de datos: whisky-news');
    console.log('🌍 Host: aws.connect.psdb.cloud');

    // Crear tabla de noticias
    console.log('📰 Creando tabla news_items...');
    await connection.execute(`
      CREATE TABLE IF NOT EXISTS news_items (
        id VARCHAR(50) PRIMARY KEY,
        title VARCHAR(255) NOT NULL,
        summary TEXT,
        url VARCHAR(500),
        type ENUM('video', 'podcast', 'article', 'book', 'event') NOT NULL,
        source VARCHAR(100),
        image_url VARCHAR(500),
        published_date DATETIME DEFAULT CURRENT_TIMESTAMP,
        tags JSON,
        is_breaking BOOLEAN DEFAULT FALSE,
        region VARCHAR(50) DEFAULT 'global',
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        
        INDEX idx_type (type),
        INDEX idx_breaking (is_breaking),
        INDEX idx_published (published_date DESC),
        INDEX idx_region (region)
      ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
    `);

    // Crear tabla de administradores
    console.log('👤 Creando tabla admin_users...');
    await connection.execute(`
      CREATE TABLE IF NOT EXISTS admin_users (
        id INT AUTO_INCREMENT PRIMARY KEY,
        username VARCHAR(50) UNIQUE NOT NULL,
        password_hash VARCHAR(255) NOT NULL,
        email VARCHAR(100),
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
      ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
    `);

    // Verificar si ya hay datos
    const [existing] = await connection.execute('SELECT COUNT(*) as count FROM news_items');
    
    if (existing[0].count === 0) {
      console.log('📝 Insertando noticias de ejemplo...');
      
      // Noticias de ejemplo para whisky
      const sampleNews = [
        {
          id: 'news_001_macallan',
          title: 'Macallan Lanza Edición Limitada de 50 Años',
          summary: 'The Macallan presenta un whisky excepcional de 50 años con solo 200 botellas disponibles mundialmente, cada una valorada en $35,000.',
          url: 'https://www.themacallan.com/en-us/the-macallan-50-years-old',
          type: 'article',
          source: 'Whisky Magazine',
          image_url: 'https://images.unsplash.com/photo-1569529465841-dfecdab7503b?w=800',
          tags: '["macallan", "edicion-limitada", "escocia", "lujo", "coleccion"]',
          is_breaking: true
        },
        {
          id: 'news_002_yamazaki',
          title: 'Whisky Japonés Yamazaki Gana Premio Mundial 2025',
          summary: 'Yamazaki 18 años se corona como el Mejor Whisky del Mundo por segundo año consecutivo en los World Whisky Awards.',
          url: 'https://www.suntory.com/news/yamazaki-award-2025',
          type: 'article',
          source: 'World Whisky Awards',
          image_url: 'https://images.unsplash.com/photo-1582735689369-4fe89db7114c?w=800',
          tags: '["yamazaki", "japon", "premios", "suntory", "world-whisky-awards"]',
          is_breaking: false
        },
        {
          id: 'news_003_investment_podcast',
          title: 'Podcast: Inversión en Whisky - Tendencias 2025',
          summary: 'Expertos analizan las mejores oportunidades de inversión en whisky, subastas de botellas raras y predicciones para coleccionistas.',
          url: 'https://open.spotify.com/show/whisky-investment-weekly',
          type: 'podcast',
          source: 'Whisky Investment Weekly',
          image_url: 'https://images.unsplash.com/photo-1478737270239-2f02b77fc618?w=800',
          tags: '["inversion", "podcast", "tendencias", "finanzas", "coleccionismo"]',
          is_breaking: false
        },
        {
          id: 'news_004_glenfiddich_tour',
          title: 'Video: Tour Virtual por la Destilería Glenfiddich',
          summary: 'Recorrido exclusivo por las instalaciones de Glenfiddich en Dufftown, Escocia, mostrando el proceso tradicional de destilación.',
          url: 'https://www.youtube.com/watch?v=glenfiddich-virtual-tour',
          type: 'video',
          source: 'Glenfiddich Official',
          image_url: 'https://images.unsplash.com/photo-1569529465841-dfecdab7503b?w=800',
          tags: '["glenfiddich", "destileria", "escocia", "produccion", "video", "tour"]',
          is_breaking: false
        },
        {
          id: 'news_005_whiskyfest_ny',
          title: 'WhiskyFest New York 2025 - Marzo 15-17',
          summary: 'El evento de degustación de whisky más importante regresa a Nueva York con más de 300 whiskies, masterclasses y lanzamientos exclusivos.',
          url: 'https://www.whiskyfest.com/new-york-2025',
          type: 'event',
          source: 'WhiskyFest',
          image_url: 'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=800',
          tags: '["whiskyfest", "nueva-york", "degustacion", "evento", "masterclass"]',
          is_breaking: false
        }
      ];

      // Insertar cada noticia
      for (const news of sampleNews) {
        await connection.execute(`
          INSERT INTO news_items 
          (id, title, summary, url, type, source, image_url, tags, is_breaking, region)
          VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'global')
        `, [
          news.id, news.title, news.summary, news.url, 
          news.type, news.source, news.image_url, 
          news.tags, news.is_breaking
        ]);
      }

      console.log(`✅ Insertadas ${sampleNews.length} noticias de ejemplo`);
    } else {
      console.log(`ℹ️ Ya existen ${existing[0].count} noticias en la base de datos`);
    }

    // Mostrar estadísticas
    const [stats] = await connection.execute(`
      SELECT 
        COUNT(*) as total,
        SUM(CASE WHEN is_breaking = 1 THEN 1 ELSE 0 END) as breaking,
        COUNT(DISTINCT type) as types,
        COUNT(DISTINCT source) as sources
      FROM news_items
    `);

    console.log('\n📊 ESTADÍSTICAS DE LA BASE DE DATOS:');
    console.log(`📰 Total de noticias: ${stats[0].total}`);
    console.log(`🚨 Breaking news: ${stats[0].breaking}`);
    console.log(`📂 Tipos de contenido: ${stats[0].types}`);
    console.log(`📡 Fuentes diferentes: ${stats[0].sources}`);

    console.log('\n🎉 ¡Base de datos configurada exitosamente!');
    console.log('🔗 Tu base de datos whisky-news está lista para usar');
    console.log('📱 Ahora puedes conectar tu app Flutter');

    await connection.end();

  } catch (error) {
    console.error('❌ Error configurando la base de datos:', error.message);
    console.log('\n🔍 Verifica que:');
    console.log('1. Las credenciales sean correctas');
    console.log('2. Tu base de datos esté activa en PlanetScale');
    console.log('3. Tengas conexión a internet');
  }
}

// Ejecutar configuración
setupWhiskyNewsDatabase();
```

---

## ⚡ COMANDOS PARA EJECUTAR

1. **Instalar dependencias:**
```bash
npm install mysql2 dotenv
```

2. **Ejecutar configuración:**
```bash
node setup-planetscale.js
```

3. **Resultado esperado:**
```
🚀 Configurando base de datos whisky-news en PlanetScale...
✅ Conectado exitosamente a PlanetScale
📊 Base de datos: whisky-news
🌍 Host: aws.connect.psdb.cloud
📰 Creando tabla news_items...
👤 Creando tabla admin_users...
📝 Insertando noticias de ejemplo...
✅ Insertadas 5 noticias de ejemplo

📊 ESTADÍSTICAS DE LA BASE DE DATOS:
📰 Total de noticias: 5
🚨 Breaking news: 1
📂 Tipos de contenido: 4
📡 Fuentes diferentes: 5

🎉 ¡Base de datos configurada exitosamente!
```

---

## 🎯 PRÓXIMOS PASOS

1. ✅ **Base de datos creada** - whisky-news
2. ✅ **Credenciales obtenidas** - Listas para usar
3. ⏳ **Configurar tablas** - Ejecutar script
4. ⏳ **Conectar Flutter** - Usar las credenciales
5. ⏳ **Crear backend API** - Node.js + Express

**¡Tu base de datos PlanetScale está lista para funcionar!** 🚀

---

## 🔒 SEGURIDAD

- ✅ Conexión SSL automática
- ✅ Credenciales únicas y seguras
- ✅ Base de datos aislada
- ✅ Backups automáticos de PlanetScale

**Guarda este archivo en un lugar seguro - contiene tus credenciales de acceso.**