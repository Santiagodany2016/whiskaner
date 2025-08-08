-- ============================================
-- WHISKY NEWS - CONFIGURACIÓN DE BASE DE DATOS
-- ============================================

-- Crear tabla de noticias de whisky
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
    
    -- Índices para optimizar consultas
    INDEX idx_type (type),
    INDEX idx_breaking (is_breaking),
    INDEX idx_published (published_date DESC),
    INDEX idx_region (region),
    INDEX idx_created (created_at DESC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Crear tabla de administradores
CREATE TABLE IF NOT EXISTS admin_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- INSERTAR NOTICIAS DE EJEMPLO
-- ============================================

-- Noticia 1: Macallan Edición Limitada (Breaking News)
INSERT INTO news_items (
    id, title, summary, url, type, source, image_url, 
    tags, is_breaking, region
) VALUES (
    'whisky_001_macallan_50',
    'Macallan Lanza Edición Limitada de 50 Años',
    'The Macallan presenta un whisky excepcional de 50 años con solo 200 botellas disponibles mundialmente. Cada botella está valorada en $35,000 y representa cinco décadas de maduración en barricas de roble sazonadas con jerez.',
    'https://www.themacallan.com/en-us/the-macallan-50-years-old',
    'article',
    'Whisky Magazine',
    'https://images.unsplash.com/photo-1569529465841-dfecdab7503b?w=800&q=80',
    '["macallan", "edicion-limitada", "escocia", "lujo", "coleccion", "50-anos"]',
    true,
    'scotland'
);

-- Noticia 2: Premio Mundial Yamazaki
INSERT INTO news_items (
    id, title, summary, url, type, source, image_url, 
    tags, is_breaking, region
) VALUES (
    'whisky_002_yamazaki_award',
    'Yamazaki 18 Años Gana Premio Mundial de Whisky 2025',
    'El whisky japonés Yamazaki 18 años se corona como el Mejor Whisky del Mundo por segundo año consecutivo en los World Whisky Awards, consolidando la reputación de Japón en la industria mundial del whisky.',
    'https://www.suntory.com/news/yamazaki-world-award-2025',
    'article',
    'World Whisky Awards',
    'https://images.unsplash.com/photo-1582735689369-4fe89db7114c?w=800&q=80',
    '["yamazaki", "japon", "premios", "suntory", "world-whisky-awards", "18-anos"]',
    false,
    'japan'
);

-- Noticia 3: Podcast de Inversión
INSERT INTO news_items (
    id, title, summary, url, type, source, image_url, 
    tags, is_breaking, region
) VALUES (
    'whisky_003_investment_podcast',
    'Podcast: Tendencias de Inversión en Whisky 2025',
    'Expertos de la industria analizan las mejores oportunidades de inversión en whisky, discuten subastas de botellas raras y comparten predicciones sobre el mercado de coleccionistas para el año 2025.',
    'https://open.spotify.com/show/whisky-investment-weekly-2025',
    'podcast',
    'Whisky Investment Weekly',
    'https://images.unsplash.com/photo-1478737270239-2f02b77fc618?w=800&q=80',
    '["inversion", "podcast", "tendencias", "finanzas", "coleccionismo", "mercado"]',
    false,
    'global'
);

-- Noticia 4: Tour Virtual Glenfiddich
INSERT INTO news_items (
    id, title, summary, url, type, source, image_url, 
    tags, is_breaking, region
) VALUES (
    'whisky_004_glenfiddich_tour',
    'Video: Tour Virtual Exclusivo por Destilería Glenfiddich',
    'Recorrido inmersivo por las históricas instalaciones de Glenfiddich en Dufftown, Escocia. El video muestra el proceso tradicional de destilación, las bodegas de maduración y los secretos detrás de uno de los single malts más reconocidos del mundo.',
    'https://www.youtube.com/watch?v=glenfiddich-virtual-tour-2025',
    'video',
    'Glenfiddich Official',
    'https://images.unsplash.com/photo-1569529465841-dfecdab7503b?w=800&q=80',
    '["glenfiddich", "destileria", "escocia", "produccion", "video", "tour", "dufftown"]',
    false,
    'scotland'
);

-- Noticia 5: WhiskyFest Nueva York
INSERT INTO news_items (
    id, title, summary, url, type, source, image_url, 
    tags, is_breaking, region
) VALUES (
    'whisky_005_whiskyfest_ny',
    'WhiskyFest Nueva York 2025 - Marzo 15-17',
    'El evento de degustación de whisky más prestigioso de América regresa a Nueva York con más de 300 whiskies de todo el mundo, masterclasses exclusivas con maestros destiladores y lanzamientos mundiales en primicia.',
    'https://www.whiskyfest.com/new-york-2025',
    'event',
    'WhiskyFest Official',
    'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=800&q=80',
    '["whiskyfest", "nueva-york", "degustacion", "evento", "masterclass", "marzo-2025"]',
    false,
    'usa'
);

-- Noticia 6: Libro sobre Historia del Whisky
INSERT INTO news_items (
    id, title, summary, url, type, source, image_url, 
    tags, is_breaking, region
) VALUES (
    'whisky_006_history_book',
    'Nuevo Libro: "La Historia Secreta del Whisky Escocés"',
    'El reconocido historiador Charles MacLean publica una investigación exhaustiva sobre los orígenes ocultos del whisky escocés, revelando documentos históricos inéditos y tradiciones familiares guardadas por siglos.',
    'https://www.amazon.com/secret-history-scottish-whisky',
    'book',
    'Whisky History Press',
    'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=800&q=80',
    '["libro", "historia", "escocia", "charles-maclean", "tradiciones", "investigacion"]',
    false,
    'scotland'
);

-- ============================================
-- VERIFICAR INSTALACIÓN
-- ============================================

-- Mostrar estadísticas de la base de datos
SELECT 
    'WHISKY NEWS DATABASE STATS' as info,
    (SELECT COUNT(*) FROM news_items) as total_noticias,
    (SELECT COUNT(*) FROM news_items WHERE is_breaking = 1) as breaking_news,
    (SELECT COUNT(DISTINCT type) FROM news_items) as tipos_contenido,
    (SELECT COUNT(DISTINCT source) FROM news_items) as fuentes_diferentes,
    (SELECT COUNT(DISTINCT region) FROM news_items) as regiones;

-- Mostrar las noticias insertadas
SELECT 
    id,
    title,
    type,
    source,
    is_breaking,
    region,
    created_at
FROM news_items 
ORDER BY created_at DESC;