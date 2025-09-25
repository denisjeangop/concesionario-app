-- ========================================
-- SCRIPT DE CONSULTAS DE PRUEBA
-- Concesionario App - Arquitectura Hexagonal
-- ========================================

-- Usar la base de datos
USE concesionario_db;

-- ========================================
-- CONSULTAS BÁSICAS
-- ========================================

-- 1. Ver todos los coches
SELECT * FROM coches ORDER BY marca, modelo;

-- 2. Ver todos los motores con información de coche asignado
SELECT 
    m.id,
    m.tipo,
    m.potencia,
    m.cilindrada,
    m.kilometraje,
    CASE 
        WHEN m.coche_id IS NULL THEN 'DISPONIBLE'
        ELSE CONCAT(c.marca, ' ', c.modelo)
    END AS estado_asignacion
FROM motores m
LEFT JOIN coches c ON m.coche_id = c.id
ORDER BY m.coche_id, m.tipo;

-- 3. Ver todas las ruedas con información de coche asignado
SELECT 
    r.id,
    r.marca,
    r.modelo,
    r.diametro,
    CASE 
        WHEN r.coche_id IS NULL THEN 'EN STOCK'
        ELSE CONCAT(c.marca, ' ', c.modelo)
    END AS estado_asignacion
FROM ruedas r
LEFT JOIN coches c ON r.coche_id = c.id
ORDER BY r.coche_id, r.marca;

-- ========================================
-- CONSULTAS AVANZADAS CON JOINS
-- ========================================

-- 4. Coches con sus motores asignados
SELECT 
    c.id AS coche_id,
    c.marca,
    c.modelo,
    c.anio_fabricacion,
    m.tipo AS motor_tipo,
    m.potencia,
    m.cilindrada,
    COALESCE(m.kilometraje, 0) AS kilometraje
FROM coches c
LEFT JOIN motores m ON c.id = m.coche_id
ORDER BY c.marca, c.modelo;

-- 5. Coches con cantidad de ruedas asignadas
SELECT 
    c.id,
    c.marca,
    c.modelo,
    COUNT(r.id) AS total_ruedas,
    CASE 
        WHEN COUNT(r.id) = 4 THEN 'COMPLETO'
        WHEN COUNT(r.id) > 0 THEN 'INCOMPLETO'
        ELSE 'SIN RUEDAS'
    END AS estado_ruedas
FROM coches c
LEFT JOIN ruedas r ON c.id = r.coche_id
GROUP BY c.id, c.marca, c.modelo
ORDER BY c.marca, c.modelo;

-- 6. Vista completa: Coche + Motor + Ruedas
SELECT 
    c.id AS coche_id,
    CONCAT(c.marca, ' ', c.modelo, ' (', c.anio_fabricacion, ')') AS coche_completo,
    CONCAT(m.tipo, ' - ', m.potencia, 'CV') AS motor_info,
    COUNT(r.id) AS total_ruedas,
    GROUP_CONCAT(
        CONCAT(r.marca, ' ', r.modelo, ' ', r.diametro, '"') 
        SEPARATOR ', '
    ) AS ruedas_detalle
FROM coches c
LEFT JOIN motores m ON c.id = m.coche_id
LEFT JOIN ruedas r ON c.id = r.coche_id
GROUP BY c.id, c.marca, c.modelo, c.anio_fabricacion, m.tipo, m.potencia
ORDER BY c.marca, c.modelo;

-- ========================================
-- CONSULTAS DE INVENTARIO
-- ========================================

-- 7. Motores disponibles (sin asignar)
SELECT 
    'MOTORES DISPONIBLES' AS inventario,
    m.id,
    m.tipo,
    m.potencia,
    m.cilindrada,
    COALESCE(m.kilometraje, 0) AS kilometraje
FROM motores m
WHERE m.coche_id IS NULL
ORDER BY m.tipo, m.potencia;

-- 8. Ruedas en stock (sin asignar)
SELECT 
    'RUEDAS EN STOCK' AS inventario,
    r.id,
    r.marca,
    r.modelo,
    r.diametro
FROM ruedas r
WHERE r.coche_id IS NULL
ORDER BY r.diametro, r.marca;

-- ========================================
-- ESTADÍSTICAS GENERALES
-- ========================================

-- 9. Resumen por tipo de motor
SELECT 
    m.tipo,
    COUNT(*) AS total_motores,
    SUM(CASE WHEN m.coche_id IS NOT NULL THEN 1 ELSE 0 END) AS asignados,
    SUM(CASE WHEN m.coche_id IS NULL THEN 1 ELSE 0 END) AS disponibles,
    AVG(m.potencia) AS potencia_promedio
FROM motores m
GROUP BY m.tipo
ORDER BY total_motores DESC;

-- 10. Estadísticas por marca de coche
SELECT 
    c.marca,
    COUNT(DISTINCT c.id) AS total_coches,
    COUNT(DISTINCT m.id) AS motores_asignados,
    COUNT(r.id) AS ruedas_asignadas,
    AVG(c.anio_fabricacion) AS año_promedio
FROM coches c
LEFT JOIN motores m ON c.id = m.coche_id
LEFT JOIN ruedas r ON c.id = r.coche_id
GROUP BY c.marca
ORDER BY total_coches DESC;