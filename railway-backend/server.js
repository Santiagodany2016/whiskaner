const express = require('express');
const cors = require('cors');
const mysql = require('mysql2/promise');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;

// Configuración CORS actualizada para appsiss.com
const corsOptions = {
  origin: [
    'https://appsiss.com',
    'http://localhost:3000',
    'http://localhost:8080'
  ],
  credentials: true,
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  allowedHeaders: ['Content-Type', 'Authorization', 'X-Requested-With']
};

app.use(cors(corsOptions));
app.use(express.json());

// Configuración de conexión a PlanetScale
const dbConfig = {
  host: process.env.DB_HOST || 'aws.connect.psdb.cloud',
  port: process.env.DB_PORT || 3306,
  user: process.env.DB_USER || 'ughmxhojmivgj9lvcihm',
  password: process.env.DB_PASSWORD || 'pscale_pw_KPfahvcEOctUZHDbidGG36AqoC3820bDQa3yokjVnZk',
  database: process.env.DB_NAME || 'whisky-news',
  ssl: {
    rejectUnauthorized: false
  },
  connectTimeout: 60000,
  acquireTimeout: 60000,
  timeout: 60000
};

// Pool de conexiones para mejor rendimiento
let pool;

async function initializeDatabase() {
  try {
    pool = mysql.createPool({
      ...dbConfig,
      waitForConnections: true,
      connectionLimit: 10,
      queueLimit: 0
    });

    // Probar la conexión
    const connection = await pool.getConnection();
    console.log('✅ Conectado exitosamente a PlanetScale');
    console.log('📊 Base de datos: whisky-news');
    console.log('🌍 Host: aws.connect.psdb.cloud');
    connection.release();

    // Crear tablas si no existen
    await createTablesIfNotExist();
    await insertSampleDataIfEmpty();

  } catch (error) {
    console.error('❌ Error conectando a PlanetScale:', error.message);
    console.log('🔄 Intentando usar datos de ejemplo como fallback...');
  }
}

async function createTablesIfNotExist() {
  try {
    const connection = await pool.getConnection();
    
    // Crear tabla de noticias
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

    console.log('📰 Tabla news_items creada/verificada');
    connection.release();
  } catch (error) {
    console.error('❌ Error creando tablas:', error.message);
  }
}

async function insertSampleDataIfEmpty() {
  try {
    const connection = await pool.getConnection();
    
    // Verificar si ya hay datos
    const [existing] = await connection.execute('SELECT COUNT(*) as count FROM news_items');
    
    if (existing[0].count === 0) {
      console.log('📝 Insertando noticias de ejemplo...');
      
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
    
    connection.release();
  } catch (error) {
    console.error('❌ Error insertando datos de ejemplo:', error.message);
  }
}

// Datos de fallback si PlanetScale no está disponible
const fallbackNews = [
  {
    id: 'fallback_001',
    title: 'Conectando a Base de Datos...',
    summary: 'El sistema está configurando la conexión a PlanetScale. Las noticias reales aparecerán en breve.',
    url: 'https://appsiss.com',
    type: 'article',
    source: 'Sistema',
    image_url: 'https://images.unsplash.com/photo-1569529465841-dfecdab7503b?w=800',
    published_date: new Date().toISOString(),
    tags: ['sistema', 'configuracion'],
    is_breaking: false,
    region: 'global'
  }
];

// Rutas de la API

// Health check
app.get('/health', (req, res) => {
  res.json({ 
    status: 'OK', 
    message: 'Whiskaner News API funcionando',
    database: pool ? 'PlanetScale conectado' : 'Usando datos de fallback',
    cors: 'Configurado para appsiss.com',
    timestamp: new Date().toISOString()
  });
});

// Obtener todas las noticias
app.get('/api/news', async (req, res) => {
  try {
    if (pool) {
      const connection = await pool.getConnection();
      const [rows] = await connection.execute(`
        SELECT id, title, summary, url, type, source, image_url, 
               published_date, tags, is_breaking, region
        FROM news_items 
        ORDER BY is_breaking DESC, published_date DESC
      `);
      connection.release();
      
      // Parsear tags JSON o CSV
      const newsWithParsedTags = rows.map(item => {
        let parsedTags = [];
        if (item.tags) {
          try {
            // Intentar parsear como JSON
            parsedTags = typeof item.tags === 'string' ? JSON.parse(item.tags) : item.tags;
          } catch (error) {
            // Si falla, asumir que es CSV y convertir a array
            parsedTags = typeof item.tags === 'string' ? item.tags.split(',').map(tag => tag.trim()) : [];
          }
        }
        return {
          ...item,
          tags: parsedTags
        };
      });
      
      res.json({
        success: true,
        data: newsWithParsedTags,
        total: newsWithParsedTags.length
      });
    } else {
      res.json({
        success: true,
        data: fallbackNews,
        total: fallbackNews.length
      });
    }
  } catch (error) {
    console.error('Error obteniendo noticias:', error);
    res.json({
      success: true,
      data: fallbackNews,
      total: fallbackNews.length
    });
  }
});

// Obtener noticias por tipo
app.get('/api/news/type/:type', async (req, res) => {
  const { type } = req.params;
  
  try {
    if (pool) {
      const connection = await pool.getConnection();
      const [rows] = await connection.execute(`
        SELECT id, title, summary, url, type, source, image_url, 
               published_date, tags, is_breaking, region
        FROM news_items 
        WHERE type = ?
        ORDER BY is_breaking DESC, published_date DESC
      `, [type]);
      connection.release();
      
      const newsWithParsedTags = rows.map(item => {
        let parsedTags = [];
        if (item.tags) {
          try {
            parsedTags = typeof item.tags === 'string' ? JSON.parse(item.tags) : item.tags;
          } catch (error) {
            parsedTags = typeof item.tags === 'string' ? item.tags.split(',').map(tag => tag.trim()) : [];
          }
        }
        return {
          ...item,
          tags: parsedTags
        };
      });
      
      res.json({
        success: true,
        data: newsWithParsedTags,
        total: newsWithParsedTags.length
      });
    } else {
      const filtered = fallbackNews.filter(item => item.type === type);
      res.json({
        success: true,
        data: filtered,
        total: filtered.length
      });
    }
  } catch (error) {
    console.error('Error obteniendo noticias por tipo:', error);
    res.json({
      success: false,
      data: [],
      total: 0
    });
  }
});

// Obtener breaking news
app.get('/api/news/breaking', async (req, res) => {
  try {
    if (pool) {
      const connection = await pool.getConnection();
      const [rows] = await connection.execute(`
        SELECT id, title, summary, url, type, source, image_url, 
               published_date, tags, is_breaking, region
        FROM news_items 
        WHERE is_breaking = true
        ORDER BY published_date DESC
      `);
      connection.release();
      
      const newsWithParsedTags = rows.map(item => {
        let parsedTags = [];
        if (item.tags) {
          try {
            parsedTags = typeof item.tags === 'string' ? JSON.parse(item.tags) : item.tags;
          } catch (error) {
            parsedTags = typeof item.tags === 'string' ? item.tags.split(',').map(tag => tag.trim()) : [];
          }
        }
        return {
          ...item,
          tags: parsedTags
        };
      });
      
      res.json({
        success: true,
        data: newsWithParsedTags,
        total: newsWithParsedTags.length
      });
    } else {
      const breaking = fallbackNews.filter(item => item.is_breaking);
      res.json({
        success: true,
        data: breaking,
        total: breaking.length
      });
    }
  } catch (error) {
    console.error('Error obteniendo breaking news:', error);
    res.json({
      success: false,
      data: [],
      total: 0
    });
  }
});

// Obtener estadísticas
app.get('/api/stats', async (req, res) => {
  try {
    if (pool) {
      const connection = await pool.getConnection();
      const [stats] = await connection.execute(`
        SELECT 
          COUNT(*) as total,
          SUM(CASE WHEN is_breaking = 1 THEN 1 ELSE 0 END) as breaking,
          COUNT(DISTINCT type) as types,
          COUNT(DISTINCT source) as sources
        FROM news_items
      `);
      connection.release();
      
      res.json({
        database: 'PlanetScale',
        ...stats[0],
        last_updated: new Date().toISOString()
      });
    } else {
      res.json({
        database: 'Fallback',
        total: fallbackNews.length,
        breaking: fallbackNews.filter(n => n.is_breaking).length,
        types: [...new Set(fallbackNews.map(n => n.type))].length,
        sources: [...new Set(fallbackNews.map(n => n.source))].length,
        last_updated: new Date().toISOString()
      });
    }
  } catch (error) {
    console.error('Error obteniendo estadísticas:', error);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
});

// Middleware de manejo de errores
app.use((err, req, res, next) => {
  console.error('Error no manejado:', err);
  res.status(500).json({ 
    error: 'Error interno del servidor',
    message: process.env.NODE_ENV === 'development' ? err.message : 'Algo salió mal'
  });
});

// Inicializar base de datos y servidor
initializeDatabase().then(() => {
  app.listen(PORT, () => {
    console.log(`🚀 Servidor corriendo en puerto ${PORT}`);
    console.log(`🌐 CORS configurado para: https://appsiss.com`);
    console.log(`📊 Base de datos: ${pool ? 'PlanetScale' : 'Fallback'}`);
    console.log(`⏰ Iniciado: ${new Date().toISOString()}`);
  });
});

// Manejo de cierre graceful
process.on('SIGINT', async () => {
  console.log('🛑 Cerrando servidor...');
  if (pool) {
    await pool.end();
    console.log('📊 Conexión a base de datos cerrada');
  }
  process.exit(0);
});