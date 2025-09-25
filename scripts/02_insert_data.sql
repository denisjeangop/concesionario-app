-- ========================================
-- SCRIPT DML - INSERCIÓN DE DATOS DE PRUEBA
-- Concesionario App - Arquitectura Hexagonal
-- ========================================

-- Usar la base de datos
USE concesionario_db;

-- ========================================
-- PASO 1: INSERTAR COCHES (tabla principal)
-- ========================================
INSERT INTO coches (marca, modelo, anio_fabricacion) VALUES
('Toyota', 'Corolla', 2020),
('Volkswagen', 'Golf', 2019),
('BMW', 'Serie 3', 2021),
('Tesla', 'Model 3', 2022),
('Toyota', 'Prius', 2023),
('Seat', 'Ibiza', 2024),
('Audi', 'A4', 2020),
('Mercedes', 'Clase C', 2022);

-- ========================================
-- PASO 2: INSERTAR MOTORES (con coche_id nullable)
-- ========================================
INSERT INTO motores (tipo, potencia, cilindrada, kilometraje, coche_id) VALUES
-- Motores asignados a coches específicos
('Gasolina', 150, 1.60, 45000, 1),  -- Toyota Corolla
('Diesel', 180, 2.00, 80000, 2),    -- Volkswagen Golf
('Gasolina', 200, 2.50, 25000, 3),  -- BMW Serie 3
('Eléctrico', 300, 0.00, 15000, 4), -- Tesla Model 3
('Híbrido', 220, 1.80, 30000, 5),   -- Toyota Prius
('Gasolina', 120, 1.20, NULL, 6),   -- Seat Ibiza (motor nuevo)
('Diesel', 160, 1.90, 60000, 7),    -- Audi A4
('Gasolina', 250, 3.00, 12000, 8),  -- Mercedes Clase C

-- Motores en stock (sin asignar a ningún coche)
('Gasolina', 110, 1.00, NULL, NULL),  -- Motor disponible
('Diesel', 140, 1.60, NULL, NULL),    -- Motor disponible
('Eléctrico', 200, 0.00, NULL, NULL); -- Motor disponible

-- ========================================
-- PASO 3: INSERTAR RUEDAS (4 ruedas por coche + ruedas en stock)
-- ========================================

-- Ruedas para Toyota Corolla (id=1)
INSERT INTO ruedas (marca, modelo, diametro, coche_id) VALUES
('Michelin', 'Primacy 4', 16, 1),
('Michelin', 'Primacy 4', 16, 1),
('Michelin', 'Primacy 4', 16, 1),
('Michelin', 'Primacy 4', 16, 1);

-- Ruedas para Volkswagen Golf (id=2)
INSERT INTO ruedas (marca, modelo, diametro, coche_id) VALUES
('Continental', 'PremiumContact 6', 17, 2),
('Continental', 'PremiumContact 6', 17, 2),
('Continental', 'PremiumContact 6', 17, 2),
('Continental', 'PremiumContact 6', 17, 2);

-- Ruedas para BMW Serie 3 (id=3)
INSERT INTO ruedas (marca, modelo, diametro, coche_id) VALUES
('Pirelli', 'P Zero', 18, 3),
('Pirelli', 'P Zero', 18, 3),
('Pirelli', 'P Zero', 18, 3),
('Pirelli', 'P Zero', 18, 3);

-- Ruedas para Tesla Model 3 (id=4)
INSERT INTO ruedas (marca, modelo, diametro, coche_id) VALUES
('Goodyear', 'Eagle F1', 19, 4),
('Goodyear', 'Eagle F1', 19, 4),
('Goodyear', 'Eagle F1', 19, 4),
('Goodyear', 'Eagle F1', 19, 4);

-- Ruedas para Toyota Prius (id=5)
INSERT INTO ruedas (marca, modelo, diametro, coche_id) VALUES
('Bridgestone', 'Ecopia EP422', 15, 5),
('Bridgestone', 'Ecopia EP422', 15, 5),
('Bridgestone', 'Ecopia EP422', 15, 5),
('Bridgestone', 'Ecopia EP422', 15, 5);

-- Ruedas para Seat Ibiza (id=6)
INSERT INTO ruedas (marca, modelo, diametro, coche_id) VALUES
('Dunlop', 'Sport BluResponse', 16, 6),
('Dunlop', 'Sport BluResponse', 16, 6),
('Dunlop', 'Sport BluResponse', 16, 6),
('Dunlop', 'Sport BluResponse', 16, 6);

-- Ruedas para Audi A4 (id=7)
INSERT INTO ruedas (marca, modelo, diametro, coche_id) VALUES
('Hankook', 'Ventus S1 evo3', 17, 7),
('Hankook', 'Ventus S1 evo3', 17, 7),
('Hankook', 'Ventus S1 evo3', 17, 7),
('Hankook', 'Ventus S1 evo3', 17, 7);

-- Ruedas para Mercedes Clase C (id=8)
INSERT INTO ruedas (marca, modelo, diametro, coche_id) VALUES
('Yokohama', 'BluEarth-A', 18, 8),
('Yokohama', 'BluEarth-A', 18, 8),
('Yokohama', 'BluEarth-A', 18, 8),
('Yokohama', 'BluEarth-A', 18, 8);

-- Ruedas en stock (sin asignar a ningún coche)
INSERT INTO ruedas (marca, modelo, diametro, coche_id) VALUES
('Firestone', 'Roadhawk', 16, NULL),  -- Rueda disponible
('Kumho', 'Ecsta PS71', 17, NULL),    -- Rueda disponible
('Toyo', 'Proxes R888R', 18, NULL),   -- Rueda disponible
('Falken', 'Azenis FK510', 19, NULL); -- Rueda disponible

-- ========================================
-- CONFIRMACIÓN Y ESTADÍSTICAS
-- ========================================
SELECT 'Datos insertados exitosamente' AS mensaje;

SELECT 
    'Resumen de datos insertados:' AS resumen,
    (SELECT COUNT(*) FROM coches) AS total_coches,
    (SELECT COUNT(*) FROM motores) AS total_motores,
    (SELECT COUNT(*) FROM motores WHERE coche_id IS NOT NULL) AS motores_asignados,
    (SELECT COUNT(*) FROM motores WHERE coche_id IS NULL) AS motores_disponibles,
    (SELECT COUNT(*) FROM ruedas) AS total_ruedas,
    (SELECT COUNT(*) FROM ruedas WHERE coche_id IS NOT NULL) AS ruedas_asignadas,
    (SELECT COUNT(*) FROM ruedas WHERE coche_id IS NULL) AS ruedas_disponibles;