-- ============================================================================
-- EJERCICIO 12: SUBCONSULTAS CON NOT IN / NOT EXISTS
-- ============================================================================

-- Ejercicio 12: Aeropuertos sin ningún vuelo de salida
-- Muestra los aeropuertos desde los que no ha salido ningún vuelo.
-- Version A (tabla airports_data):
SELECT airport_code,
       airport_name ->> 'en' AS nombre_aeropuerto,
       city ->> 'en' AS ciudad
FROM airports_data
WHERE airport_code NOT IN (
    SELECT DISTINCT departure_airport
    FROM flights
    WHERE departure_airport IS NOT NULL
);

-- Alternativa equivalente con NOT EXISTS (mas segura ante valores NULL):
-- SELECT a.airport_code,
--        a.airport_name ->> 'en' AS nombre_aeropuerto,
--        a.city ->> 'en' AS ciudad
-- FROM airports_data a
-- WHERE NOT EXISTS (
--     SELECT 1
--     FROM flights f
--     WHERE f.departure_airport = a.airport_code
-- );
