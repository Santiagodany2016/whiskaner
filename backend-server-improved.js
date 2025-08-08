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

// Logging mejorado
console.log('🚀 Starting Whisky News API Server...');
console.log('📍 Environment:', process.env.NODE_ENV || 'development');
console.log('🔗 Allowed Origins:', process.env.ALLOWED_ORIGINS || 'Not configured');

// Middleware de seguridad
app.use(helmet({
  crossOriginEmbedderPolicy: false,
  contentSecurityPolicy: false,
}));
app.use(compression());

// CORS configuración mejorada
const allowedOrigins = process.env.ALLOWED_ORIGINS
  ? process.env.ALLOWED_ORIGINS.split(',').map(origin => origin.trim())
  : ['https://appsiss.com'];

console.log('✅ Configured CORS origins:', allowedOrigins);

const corsOptions = {
  origin: function (origin, callback) {
    // Permitir requests sin origin (mobile apps, postman, etc.)
    if (!origin) return callback(null, true);
    
    console.log('🔍 CORS check for origin:', origin);
    
    if (allowedOrigins.indexOf(origin) !== -1) {
      console.log('✅ CORS allowed for:', origin);
      callback(null, true);
    } else {
      console.log('❌ CORS blocked for:', origin);
      console.log('📋 Allowed origins:', allowedOrigins);
      callback(new Error('Not allowed by CORS'));
    }
  },
  credentials: true,
  optionsSuccessStatus: 200,
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  allowedHeaders: ['Content-Type', 'Authorization', 'Accept', 'Origin', 'X-Requested-With'],
};

app.use(cors(corsOptions));

// Middleware adicional para debugging CORS
app.use((req, res, next) => {
  console.log(`📡 ${req.method} ${req.path} from ${req.get('Origin') || 'no-origin'}`);
  
  // Agregar headers CORS adicionales si es necesario
  res.header('Access-Control-Allow-Origin', req.get('Origin') || '*');
  res.header('Access-Control-Allow-Methods', 'GET,PUT,POST,DELETE,OPTIONS');
  res.header('Access-Control-Allow-Headers', 'Content-Type, Authorization, Content-Length, X-Requested-With, Accept, Origin');
  res.header('Access-Control-Allow-Credentials', 'true');
  
  if (req.method === 'OPTIONS') {
    console.log('🔄 Handling preflight request');
    res.sendStatus(200);
  } else {
    next();
  }
});

// Rate limiting
const limiter = rateLimit({
  windowMs: parseInt(process.env.RATE_LIMIT_WINDOW_MS) || 15 * 60 * 1000, // 15 minutos
  max: parseInt(process.env.RATE_LIMIT_MAX_REQUESTS) || 100, // máximo 100 requests por IP
  message: {
    error: 'Too many requests from this IP, please try again later.'
  },
  standardHeaders: true,
  legacyHeaders: false,
});
app.use('/api/', limiter);

// Middleware de parsing
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true }));

// Logging
if (process.env.NODE_ENV !== 'production') {
  app.use(morgan('dev'));
} else {
  app.use(morgan('combined'));
}

// Servir archivos estáticos (panel admin)
app.use('/admin', express.static('admin-panel'));

// Health check mejorado
app.get('/health', (req, res) => {
  console.log('💓 Health check requested from:', req.get('Origin') || 'no-origin');
  
  const healthData = {
    status: 'OK',
    timestamp: new Date().toISOString(),
    version: '1.0.0',
    environment: process.env.NODE_ENV || 'development',
    cors: {
      allowedOrigins: allowedOrigins,
      requestOrigin: req.get('Origin') || 'no-origin'
    }
  };
  
  console.log('✅ Health check response:', healthData);
  res.json(healthData);
});

// Rutas API
app.use('/api/news', newsRoutes);
app.use('/api/auth', authRoutes);

// Ruta por defecto
app.get('/', (req, res) => {
  res.json({
    message: 'Whisky News API',
    version: '1.0.0',
    timestamp: new Date().toISOString(),
    endpoints: {
      news: '/api/news',
      auth: '/api/auth',
      admin: '/admin',
      health: '/health'
    },
    cors: {
      allowedOrigins: allowedOrigins
    }
  });
});

// Middleware de manejo de errores
app.use(errorHandler);

// Manejo de errores CORS
app.use((err, req, res, next) => {
  if (err.message === 'Not allowed by CORS') {
    console.log('❌ CORS Error for origin:', req.get('Origin'));
    return res.status(403).json({
      error: 'CORS Error',
      message: 'Origin not allowed',
      origin: req.get('Origin'),
      allowedOrigins: allowedOrigins
    });
  }
  next(err);
});

// Iniciar servidor
app.listen(PORT, () => {
  console.log(`🚀 Server running on port ${PORT}`);
  console.log(`📱 Admin panel: https://trustworthy-laughter-production.up.railway.app/admin`);
  console.log(`🔗 API docs: https://trustworthy-laughter-production.up.railway.app/api`);
  console.log(`💓 Health check: https://trustworthy-laughter-production.up.railway.app/health`);
  console.log(`🌍 CORS enabled for: ${allowedOrigins.join(', ')}`);
});

module.exports = app;