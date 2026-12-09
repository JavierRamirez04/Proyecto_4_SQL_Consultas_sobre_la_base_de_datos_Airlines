-- ============================================================================
-- EJERCICIOS 1, 2 Y 3: SELECT BASICO Y FILTROS NUMERICOS / DE TEXTO EXACTO
-- ============================================================================

-- Ejercicio 1: Vuelos "On Time"
-- Escribe una consulta que recupere los vuelos (flights) con su identificador,
-- que figuren con el status On Time.
SELECT flight_id, flight_no, status
FROM flights
WHERE status = 'On Time';


-- Ejercicio 2: Reservas de importe elevado
-- Escribe una consulta que extraiga todas las columnas de la tabla bookings y
-- muestre las reservas cuyo importe total sea mayor a 1.000.000 (rublos).
SELECT *
FROM bookings
WHERE total_amount > 1000000;

-- Nota explicativa (importe maximo real en la tabla bookings):
-- Si devuelve 0 filas, es correcto en la version demo-small.
-- Consulta auxiliar para comprobar el importe maximo real:
-- SELECT MAX(total_amount) AS importe_maximo_real FROM bookings;


-- Ejercicio 3: Modelos de avion disponibles
-- Escribe una consulta que extraiga todas las columnas de la tabla de modelos de avion.
-- Version A (clasica):
SELECT *
FROM aircrafts_data;

-- Version B (actualizada - descomentar si usas Version B):
-- SELECT *
-- FROM airplanes_data;
