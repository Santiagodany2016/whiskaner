# 🎯 COMANDOS SQL PASO A PASO PARA PLANETSCALE

## PASO 1: Borrar todo y empezar
1. **Selecciona todo el código** (Ctrl+A)
2. **Bórralo** (Delete)
3. **Pega SOLO este primer comando:**

```sql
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
    INDEX idx_published (published_date DESC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

4. **Presiona Enter** para ejecutar
5. **Dime qué pasa** (¿se ejecuta correctamente?)

## PASO 2: Segunda tabla (después del paso 1)
```sql
CREATE TABLE IF NOT EXISTS admin_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

## PASO 3: Primera noticia (después del paso 2)
```sql
INSERT INTO news_items (id, title, summary, url, type, source, image_url, tags, is_breaking, region) VALUES 
('whisky_001', 'Macallan Lanza Edición Limitada de 50 Años', 'The Macallan presenta un whisky excepcional de 50 años con solo 200 botellas disponibles mundialmente.', 'https://www.themacallan.com', 'article', 'Whisky Magazine', 'https://images.unsplash.com/photo-1569529465841-dfecdab7503b', '["macallan", "edicion-limitada", "escocia"]', true, 'scotland');
```

## PASO 4: Segunda noticia
```sql
INSERT INTO news_items (id, title, summary, url, type, source, image_url, tags, is_breaking, region) VALUES 
('whisky_002', 'Yamazaki 18 Años Gana Premio Mundial', 'El whisky japonés Yamazaki 18 años se corona como el Mejor Whisky del Mundo 2025.', 'https://www.suntory.com', 'article', 'World Whisky Awards', 'https://images.unsplash.com/photo-1582735689369-4fe89db7114c', '["yamazaki", "japon", "premios"]', false, 'japan');
```

## PASO 5: Tercera noticia
```sql
INSERT INTO news_items (id, title, summary, url, type, source, image_url, tags, is_breaking, region) VALUES 
('whisky_003', 'Podcast: Tendencias de Inversión en Whisky 2025', 'Expertos analizan las mejores oportunidades de inversión en whisky para 2025.', 'https://open.spotify.com/show/whisky-investment', 'podcast', 'Whisky Investment Weekly', 'https://images.unsplash.com/photo-1478737270239-2f02b77fc618', '["inversion", "podcast", "tendencias"]', false, 'global');
```

## PASO 6: Verificar
```sql
SELECT COUNT(*) as total_noticias FROM news_items;
```

---

**EMPIEZA CON EL PASO 1** - borra todo, pega solo el primer comando y presiona Enter.