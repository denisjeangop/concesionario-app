-- ========================================
-- SCRIPT 00 - CREAR BASE DE DATOS
-- Concesionario App - Arquitectura Hexagonal
-- ========================================

-- Eliminar la base de datos si existe (opcional - cuidado en producción)
-- DROP DATABASE IF EXISTS concesionario_db;

-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS concesionario_db 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

-- Mostrar bases de datos disponibles
SHOW DATABASES;

-- Usar la base de datos recién creada
USE concesionario_db;

-- Confirmar que estamos usando la BD correcta
SELECT DATABASE() AS base_datos_actual;

-- ========================================
-- CONFIRMACIÓN
-- ========================================
SELECT 'Base de datos concesionario_db creada y seleccionada exitosamente' AS mensaje;