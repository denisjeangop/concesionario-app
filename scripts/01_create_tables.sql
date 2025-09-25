-- ========================================
-- SCRIPT DDL - CREACIÓN DE TABLAS
-- Concesionario App - Arquitectura Hexagonal
-- ========================================

-- Usar la base de datos
USE concesionario_db;

-- Crear tabla coches (tabla principal)
CREATE TABLE IF NOT EXISTS coches (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    anio_fabricacion INT NOT NULL
);

-- Crear tabla motores (con FK a coches nullable)
CREATE TABLE IF NOT EXISTS motores (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(30) NOT NULL,
    potencia INT NOT NULL,
    cilindrada DECIMAL(4,2) NOT NULL,
    kilometraje INT NULL,
    coche_id BIGINT NULL,
    FOREIGN KEY (coche_id) REFERENCES coches(id) ON DELETE SET NULL
);

-- Crear tabla ruedas (con FK a coches nullable)
CREATE TABLE IF NOT EXISTS ruedas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    diametro INT NOT NULL,
    coche_id BIGINT NULL,
    FOREIGN KEY (coche_id) REFERENCES coches(id) ON DELETE SET NULL
);

-- Crear índices para mejor rendimiento
CREATE INDEX idx_coches_marca ON coches(marca);
CREATE INDEX idx_coches_modelo ON coches(modelo);
CREATE INDEX idx_coches_anio ON coches(anio_fabricacion);
CREATE INDEX idx_ruedas_coche_id ON ruedas(coche_id);
CREATE INDEX idx_motores_coche_id ON motores(coche_id);
CREATE INDEX idx_motores_tipo ON motores(tipo);

-- ========================================
-- CONFIRMACIÓN
-- ========================================
SELECT 'Tablas creadas exitosamente' AS mensaje;