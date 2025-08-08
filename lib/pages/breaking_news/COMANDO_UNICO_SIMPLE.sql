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