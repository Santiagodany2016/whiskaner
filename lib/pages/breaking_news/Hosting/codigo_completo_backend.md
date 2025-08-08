# 🖥️ Código Completo Backend - Breaking News API

## 1. Configuración del Proyecto (`package.json`)

```json
{
  "name": "whisky-news-api",
  "version": "1.0.0",
  "description": "API REST para Breaking News de Whiskaner",
  "main": "server.js",
  "scripts": {
    "start": "node server.js",
    "dev": "nodemon server.js",
    "test": "jest",
    "migrate": "node scripts/migrate.js"
  },
  "dependencies": {
    "express": "^4.18.2",
    "cors": "^2.8.5",
    "helmet": "^7.1.0",
    "dotenv": "^16.3.1",
    "mysql2": "^3.6.5",
    "bcryptjs": "^2.4.3",
    "jsonwebtoken": "^9.0.2",
    "multer": "^1.4.5-lts.1",
    "cloudinary": "^1.41.0",
    "express-rate-limit": "^7.1.5",
    "express-validator": "^7.0.1",
    "morgan": "^1.10.0",
    "compression": "^1.7.4"
  },
  "devDependencies": {
    "nodemon": "^3.0.2",
    "jest": "^29.7.0"
  },
  "engines": {
    "node": ">=18.0.0"
  }
}
```

## 2. Servidor Principal (`server.js`)

```javascript
const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const compression = require('compression');
const morgan = require('morgan');
const rateLimit = require('express-rate-limit');
require('dotenv').config();

const newsRoutes = require('./routes/news');
const authRoutes = require('./routes/auth');
const { errorHandler } = require('./middleware/errorHandler');

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware de seguridad
app.use(helmet());
app.use(compression());

// CORS configuración
const corsOptions = {
  origin: process.env.ALLOWED_ORIGINS?.split(',') || ['http://localhost:3000'],
  credentials: true,
  optionsSuccessStatus: 200
};
app.use(cors(corsOptions));

// Rate limiting
const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutos
  max: 100, // máximo 100 requests por IP
  message: {
    error: 'Too many requests from this IP, please try again later.'
  }
});
app.use('/api/', limiter);

// Middleware de parsing
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true }));

// Logging
if (process.env.NODE_ENV !== 'production') {
  app.use(morgan('dev'));
}

// Servir archivos estáticos (panel admin)
app.use('/admin', express.static('admin-panel'));

// Health check
app.get('/health', (req, res) => {
  res.json({ 
    status: 'OK', 
    timestamp: new Date().toISOString(),
    version: '1.0.0'
  });
});

// Rutas API
app.use('/api/news', newsRoutes);
app.use('/api/auth', authRoutes);

// Ruta por defecto
app.get('/', (req, res) => {
  res.json({
    message: 'Whisky News API',
    version: '1.0.0',
    endpoints: {
      news: '/api/news',
      auth: '/api/auth',
      admin: '/admin',
      health: '/health'
    }
  });
});

// Middleware de manejo de errores
app.use(errorHandler);

// Iniciar servidor
app.listen(PORT, () => {
  console.log(`🚀 Server running on port ${PORT}`);
  console.log(`📱 Admin panel: http://localhost:${PORT}/admin`);
  console.log(`🔗 API docs: http://localhost:${PORT}/api`);
});

module.exports = app;
```

## 3. Configuración de Base de Datos (`config/database.js`)

```javascript
const mysql = require('mysql2/promise');

const dbConfig = {
  host: process.env.DB_HOST || 'localhost',
  port: process.env.DB_PORT || 3306,
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME || 'whisky_news',
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
  acquireTimeout: 60000,
  timeout: 60000,
  reconnect: true
};

// Crear pool de conexiones
const pool = mysql.createPool(dbConfig);

// Función para ejecutar queries
async function executeQuery(query, params = []) {
  try {
    const [results] = await pool.execute(query, params);
    return results;
  } catch (error) {
    console.error('Database query error:', error);
    throw error;
  }
}

// Función para verificar conexión
async function testConnection() {
  try {
    const connection = await pool.getConnection();
    console.log('✅ Database connected successfully');
    connection.release();
    return true;
  } catch (error) {
    console.error('❌ Database connection failed:', error);
    return false;
  }
}

module.exports = {
  pool,
  executeQuery,
  testConnection
};
```

## 4. Rutas de Noticias (`routes/news.js`)

```javascript
const express = require('express');
const { body, validationResult } = require('express-validator');
const newsController = require('../controllers/newsController');
const { authenticateToken } = require('../middleware/auth');

const router = express.Router();

// Validaciones
const newsValidation = [
  body('title').isLength({ min: 5, max: 255 }).withMessage('Title must be between 5 and 255 characters'),
  body('summary').isLength({ min: 10, max: 1000 }).withMessage('Summary must be between 10 and 1000 characters'),
  body('url').isURL().withMessage('Must be a valid URL'),
  body('type').isIn(['video', 'podcast', 'article', 'book', 'event']).withMessage('Invalid type'),
  body('source').isLength({ min: 2, max: 100 }).withMessage('Source must be between 2 and 100 characters'),
];

// Rutas públicas
router.get('/', newsController.getAllNews);
router.get('/breaking', newsController.getBreakingNews);
router.get('/type/:type', newsController.getNewsByType);
router.get('/:id', newsController.getNewsById);

// Rutas protegidas (requieren autenticación)
router.post('/', authenticateToken, newsValidation, newsController.createNews);
router.put('/:id', authenticateToken, newsValidation, newsController.updateNews);
router.delete('/:id', authenticateToken, newsController.deleteNews);

module.exports = router;
```

## 5. Controlador de Noticias (`controllers/newsController.js`)

```javascript
const { executeQuery } = require('../config/database');
const { validationResult } = require('express-validator');

class NewsController {
  // Obtener todas las noticias
  async getAllNews(req, res) {
    try {
      const page = parseInt(req.query.page) || 1;
      const limit = Math.min(parseInt(req.query.limit) || 20, 50);
      const offset = (page - 1) * limit;

      // Query principal
      const query = `
        SELECT * FROM news_items 
        ORDER BY published_date DESC, created_at DESC 
        LIMIT ? OFFSET ?
      `;

      // Query para contar total
      const countQuery = 'SELECT COUNT(*) as total FROM news_items';

      const [news, countResult] = await Promise.all([
        executeQuery(query, [limit, offset]),
        executeQuery(countQuery)
      ]);

      const total = countResult[0].total;
      const totalPages = Math.ceil(total / limit);

      res.json({
        success: true,
        data: news.map(item => ({
          ...item,
          tags: JSON.parse(item.tags || '[]')
        })),
        pagination: {
          page,
          limit,
          total,
          totalPages,
          hasNext: page < totalPages,
          hasPrev: page > 1
        },
        meta: {
          timestamp: new Date().toISOString(),
          version: '1.0'
        }
      });
    } catch (error) {
      console.error('Error fetching news:', error);
      res.status(500).json({
        success: false,
        error: 'Internal server error'
      });
    }
  }

  // Obtener breaking news
  async getBreakingNews(req, res) {
    try {
      const query = `
        SELECT * FROM news_items 
        WHERE is_breaking = true 
        ORDER BY published_date DESC, created_at DESC 
        LIMIT 10
      `;

      const news = await executeQuery(query);

      res.json({
        success: true,
        data: news.map(item => ({
          ...item,
          tags: JSON.parse(item.tags || '[]')
        })),
        meta: {
          timestamp: new Date().toISOString(),
          count: news.length
        }
      });
    } catch (error) {
      console.error('Error fetching breaking news:', error);
      res.status(500).json({
        success: false,
        error: 'Internal server error'
      });
    }
  }

  // Obtener noticias por tipo
  async getNewsByType(req, res) {
    try {
      const { type } = req.params;
      const validTypes = ['video', 'podcast', 'article', 'book', 'event'];

      if (!validTypes.includes(type)) {
        return res.status(400).json({
          success: false,
          error: 'Invalid news type'
        });
      }

      const query = `
        SELECT * FROM news_items 
        WHERE type = ? 
        ORDER BY published_date DESC, created_at DESC 
        LIMIT 20
      `;

      const news = await executeQuery(query, [type]);

      res.json({
        success: true,
        data: news.map(item => ({
          ...item,
          tags: JSON.parse(item.tags || '[]')
        })),
        meta: {
          timestamp: new Date().toISOString(),
          type,
          count: news.length
        }
      });
    } catch (error) {
      console.error('Error fetching news by type:', error);
      res.status(500).json({
        success: false,
        error: 'Internal server error'
      });
    }
  }

  // Obtener noticia por ID
  async getNewsById(req, res) {
    try {
      const { id } = req.params;
      const query = 'SELECT * FROM news_items WHERE id = ?';
      const news = await executeQuery(query, [id]);

      if (news.length === 0) {
        return res.status(404).json({
          success: false,
          error: 'News item not found'
        });
      }

      res.json({
        success: true,
        data: {
          ...news[0],
          tags: JSON.parse(news[0].tags || '[]')
        }
      });
    } catch (error) {
      console.error('Error fetching news by ID:', error);
      res.status(500).json({
        success: false,
        error: 'Internal server error'
      });
    }
  }

  // Crear nueva noticia
  async createNews(req, res) {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(400).json({
          success: false,
          error: 'Validation failed',
          details: errors.array()
        });
      }

      const {
        title,
        summary,
        url,
        type,
        source,
        image_url = '',
        published_date,
        tags = [],
        is_breaking = false,
        region = 'global'
      } = req.body;

      const id = `news_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`;

      const query = `
        INSERT INTO news_items 
        (id, title, summary, url, type, source, image_url, published_date, tags, is_breaking, region)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `;

      await executeQuery(query, [
        id,
        title,
        summary,
        url,
        type,
        source,
        image_url,
        published_date || new Date(),
        JSON.stringify(tags),
        is_breaking,
        region
      ]);

      res.status(201).json({
        success: true,
        data: {
          id,
          message: 'News item created successfully'
        }
      });
    } catch (error) {
      console.error('Error creating news:', error);
      res.status(500).json({
        success: false,
        error: 'Internal server error'
      });
    }
  }

  // Actualizar noticia
  async updateNews(req, res) {
    try {
      const errors = validationResult(req);
      if (!errors.isEmpty()) {
        return res.status(400).json({
          success: false,
          error: 'Validation failed',
          details: errors.array()
        });
      }

      const { id } = req.params;
      const {
        title,
        summary,
        url,
        type,
        source,
        image_url,
        published_date,
        tags,
        is_breaking,
        region
      } = req.body;

      const query = `
        UPDATE news_items 
        SET title = ?, summary = ?, url = ?, type = ?, source = ?, 
            image_url = ?, published_date = ?, tags = ?, is_breaking = ?, 
            region = ?, updated_at = CURRENT_TIMESTAMP
        WHERE id = ?
      `;

      const result = await executeQuery(query, [
        title,
        summary,
        url,
        type,
        source,
        image_url,
        published_date,
        JSON.stringify(tags || []),
        is_breaking,
        region,
        id
      ]);

      if (result.affectedRows === 0) {
        return res.status(404).json({
          success: false,
          error: 'News item not found'
        });
      }

      res.json({
        success: true,
        data: {
          id,
          message: 'News item updated successfully'
        }
      });
    } catch (error) {
      console.error('Error updating news:', error);
      res.status(500).json({
        success: false,
        error: 'Internal server error'
      });
    }
  }

  // Eliminar noticia
  async deleteNews(req, res) {
    try {
      const { id } = req.params;
      const query = 'DELETE FROM news_items WHERE id = ?';
      const result = await executeQuery(query, [id]);

      if (result.affectedRows === 0) {
        return res.status(404).json({
          success: false,
          error: 'News item not found'
        });
      }

      res.json({
        success: true,
        data: {
          id,
          message: 'News item deleted successfully'
        }
      });
    } catch (error) {
      console.error('Error deleting news:', error);
      res.status(500).json({
        success: false,
        error: 'Internal server error'
      });
    }
  }
}

module.exports = new NewsController();
```

## 6. Middleware de Autenticación (`middleware/auth.js`)

```javascript
const jwt = require('jsonwebtoken');
const { executeQuery } = require('../config/database');

async function authenticateToken(req, res, next) {
  const authHeader = req.headers['authorization'];
  const token = authHeader && authHeader.split(' ')[1];

  if (!token) {
    return res.status(401).json({
      success: false,
      error: 'Access token required'
    });
  }

  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    
    // Verificar que el usuario existe
    const query = 'SELECT id, username, email FROM admin_users WHERE id = ?';
    const users = await executeQuery(query, [decoded.userId]);

    if (users.length === 0) {
      return res.status(401).json({
        success: false,
        error: 'Invalid token'
      });
    }

    req.user = users[0];
    next();
  } catch (error) {
    console.error('Token verification error:', error);
    return res.status(403).json({
      success: false,
      error: 'Invalid or expired token'
    });
  }
}

module.exports = {
  authenticateToken
};
```

## 7. Variables de Entorno (`.env.example`)

```env
# Base de datos
DB_HOST=localhost
DB_PORT=3306
DB_NAME=whisky_news
DB_USER=your_username
DB_PASSWORD=your_password

# JWT
JWT_SECRET=your_super_secret_jwt_key_here_make_it_long_and_random
JWT_EXPIRES_IN=24h

# Servidor
PORT=3000
NODE_ENV=development

# CORS
ALLOWED_ORIGINS=http://localhost:3000,https://your-app.com

# Cloudinary (opcional para imágenes)
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret

# Rate limiting
RATE_LIMIT_WINDOW_MS=900000
RATE_LIMIT_MAX_REQUESTS=100
```

## 8. Script de Migración (`scripts/migrate.js`)

```javascript
const mysql = require('mysql2/promise');
require('dotenv').config();

async function createTables() {
  const connection = await mysql.createConnection({
    host: process.env.DB_HOST,
    port: process.env.DB_PORT,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME
  });

  try {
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
        published_date DATETIME,
        tags JSON,
        is_breaking BOOLEAN DEFAULT FALSE,
        region VARCHAR(50) DEFAULT 'global',
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        INDEX idx_type (type),
        INDEX idx_breaking (is_breaking),
        INDEX idx_published (published_date),
        INDEX idx_region (region)
      )
    `);

    // Crear tabla de usuarios admin
    await connection.execute(`
      CREATE TABLE IF NOT EXISTS admin_users (
        id INT AUTO_INCREMENT PRIMARY KEY,
        username VARCHAR(50) UNIQUE NOT NULL,
        password_hash VARCHAR(255) NOT NULL,
        email VARCHAR(100),
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
      )
    `);

    console.log('✅ Tables created successfully');

    // Insertar datos de ejemplo
    await insertSampleData(connection);

  } catch (error) {
    console.error('❌ Error creating tables:', error);
  } finally {
    await connection.end();
  }
}

async function insertSampleData(connection) {
  try {
    // Verificar si ya hay datos
    const [existing] = await connection.execute('SELECT COUNT(*) as count FROM news_items');
    if (existing[0].count > 0) {
      console.log('ℹ️ Sample data already exists');
      return;
    }

    // Datos de ejemplo
    const sampleNews = [
      {
        id: 'news_001',
        title: 'Macallan Releases Limited Edition 50-Year-Old Single Malt',
        summary: 'The Macallan unveils an exclusive 50-year-old single malt with only 200 bottles worldwide, priced at $35,000 each.',
        url: 'https://example.com/macallan-50-year',
        type: 'article',
        source: 'Whisky Magazine',
        image_url: 'https://example.com/images/macallan-50.jpg',
        published_date: new Date(),
        tags: JSON.stringify(['macallan', 'limited-edition', 'single-malt', 'scotland']),
        is_breaking: true,
        region: 'scotland'
      },
      {
        id: 'news_002',
        title: 'Japanese Whisky Wins World Whisky Awards 2025',
        summary: 'Yamazaki 18 Year Old takes home the prestigious World Whisky of the Year award for the second consecutive time.',
        url: 'https://example.com/yamazaki-wins-award',
        type: 'article',
        source: 'World Whisky Awards',
        image_url: 'https://example.com/images/yamazaki-award.jpg',
        published_date: new Date(Date.now() - 86400000), // 1 día atrás
        tags: JSON.stringify(['yamazaki', 'japanese-whisky', 'awards', 'suntory']),
        is_breaking: false,
        region: 'japan'
      },
      {
        id: 'news_003',
        title: 'Whisky Investment Podcast: Market Trends 2025',
        summary: 'Join experts as they discuss the latest trends in whisky investment and what to expect in the coming year.',
        url: 'https://example.com/podcast/investment-trends',
        type: 'podcast',
        source: 'Whisky Investment Weekly',
        image_url: 'https://example.com/images/podcast-cover.jpg',
        published_date: new Date(Date.now() - 172800000), // 2 días atrás
        tags: JSON.stringify(['investment', 'podcast', 'market-trends', 'finance']),
        is_breaking: false,
        region: 'global'
      }
    ];

    // Insertar datos de ejemplo
    for (const news of sampleNews) {
      await connection.execute(`
        INSERT INTO news_items 
        (id, title, summary, url, type, source, image_url, published_date, tags, is_breaking, region)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        news.id,
        news.title,
        news.summary,
        news.url,
        news.type,
        news.source,
        news.image_url,
        news.published_date,
        news.tags,
        news.is_breaking,
        news.region
      ]);
    }

    console.log('✅ Sample data inserted successfully');
  } catch (error) {
    console.error('❌ Error inserting sample data:', error);
  }
}

// Ejecutar migración
createTables();
```

## 9. Panel de Administración (`admin-panel/index.html`)

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Whisky News Admin Panel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #1a1a1a;
            color: #fff;
        }
        .navbar {
            background-color: #000 !important;
        }
        .card {
            background-color: #2d2d2d;
            border: 1px solid #444;
        }
        .btn-primary {
            background-color: #ffd700;
            border-color: #ffd700;
            color: #000;
        }
        .btn-primary:hover {
            background-color: #e6c200;
            border-color: #e6c200;
        }
        .table-dark {
            --bs-table-bg: #2d2d2d;
        }
        .breaking-badge {
            background-color: #dc3545;
            color: white;
            padding: 2px 8px;
            border-radius: 4px;
            font-size: 0.8em;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-dark">
        <div class="container-fluid">
            <span class="navbar-brand mb-0 h1">
                <i class="fas fa-newspaper"></i> Whisky News Admin
            </span>
            <div>
                <span id="adminUser" class="me-3"></span>
                <button class="btn btn-outline-light btn-sm" onclick="logout()">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </button>
            </div>
        </div>
    </nav>

    <div class="container-fluid mt-4">
        <!-- Login Form -->
        <div id="loginForm" class="row justify-content-center">
            <div class="col-md-4">
                <div class="card">
                    <div class="card-header">
                        <h5><i class="fas fa-lock"></i> Admin Login</h5>
                    </div>
                    <div class="card-body">
                        <form onsubmit="login(event)">
                            <div class="mb-3">
                                <label for="username" class="form-label">Username</label>
                                <input type="text" class="form-control" id="username" required>
                            </div>
                            <div class="mb-3">
                                <label for="password" class="form-label">Password</label>
                                <input type="password" class="form-control" id="password" required>
                            </div>
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="fas fa-sign-in-alt"></i> Login
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <!-- Admin Panel -->
        <div id="adminPanel" style="display: none;">
            <!-- Stats Cards -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title">
                                <i class="fas fa-newspaper text-primary"></i> Total News
                            </h5>
                            <h2 id="totalNews">0</h2>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title">
                                <i class="fas fa-exclamation-triangle text-danger"></i> Breaking News
                            </h5>
                            <h2 id="breakingNews">0</h2>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title">
                                <i class="fas fa-calendar text-success"></i> Today
                            </h5>
                            <h2 id="todayNews">0</h2>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title">
                                <i class="fas fa-chart-line text-info"></i> This Week
                            </h5>
                            <h2 id="weekNews">0</h2>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Actions -->
            <div class="row mb-4">
                <div class="col-12">
                    <button class="btn btn-primary me-2" onclick="showCreateForm()">
                        <i class="fas fa-plus"></i> Add News
                    </button>
                    <button class="btn btn-outline-light me-2" onclick="loadNews()">
                        <i class="fas fa-refresh"></i> Refresh
                    </button>
                </div>
            </div>

            <!-- News Table -->
            <div class="card">
                <div class="card-header">
                    <h5><i class="fas fa-list"></i> News Management</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-dark table-striped">
                            <thead>
                                <tr>
                                    <th>Title</th>
                                    <th>Type</th>
                                    <th>Source</th>
                                    <th>Date</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody id="newsTableBody">
                                <!-- News items will be loaded here -->
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Create/Edit Modal -->
    <div class="modal fade" id="newsModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content bg-dark">
                <div class="modal-header">
                    <h5 class="modal-title" id="modalTitle">Add News</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <form id="newsForm">
                        <input type="hidden" id="newsId">
                        <div class="row">
                            <div class="col-md-8">
                                <div class="mb-3">
                                    <label for="newsTitle" class="form