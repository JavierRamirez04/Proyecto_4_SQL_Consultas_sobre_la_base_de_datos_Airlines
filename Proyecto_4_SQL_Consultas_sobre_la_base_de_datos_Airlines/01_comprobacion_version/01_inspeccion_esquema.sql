-- ============================================================================
-- PARTE 2: COMPROBACION DE VERSION DE LA BASE DE DATOS DEMO "AIRLINES"
-- ============================================================================
-- Antes de ejecutar los ejercicios, comprobamos si nuestra base de datos
-- corresponde a la Version A (clasica: aircrafts_data, airports_data, 733)
-- o a la Version B (actualizada: airplanes_data, routes, 7M7).

-- 1. Comprobar tabla de modelos de avion:
SELECT * FROM aircrafts_data; -- Version A (si da error "no existe", usar airplanes_data)
-- SELECT * FROM airplanes_data; -- Version B

-- 2. Comprobar si flights enlaza directo con el avion o pasa por routes:
SELECT * FROM flights LIMIT 5;
-- SELECT * FROM routes LIMIT 5; -- Si esta tabla existe, estas en la Version B

-- 3. Comprobar tabla de aeropuertos y formato de ciudad (JSON o texto):
SELECT * FROM airports_data LIMIT 5;
-- SELECT * FROM airports LIMIT 5;
