-- ============================================================================
-- EJERCICIOS 6, 7, 8, 10 Y 11: GROUP BY, HAVING, ORDER BY, LIMIT Y JOINS
-- ============================================================================

-- Ejercicio 6: Ciudades con más de un aeropuerto
-- Muestra las ciudades que tienen más de un aeropuerto, indicando cuántos tiene cada una.
-- Version A (airports_data con columna JSON city -> extraemos 'en' con ->>):
SELECT city ->> 'en' AS ciudad,
       COUNT(*) AS total_aeropuertos
FROM airports_data
GROUP BY city ->> 'en'
HAVING COUNT(*) > 1;

-- Version B (si tu tabla se llama airports y city ya es texto plano):
-- SELECT city AS ciudad,
--        COUNT(*) AS total_aeropuertos
-- FROM airports
-- GROUP BY city
-- HAVING COUNT(*) > 1;


-- Ejercicio 7: Número de vuelos por modelo de avión
-- Muestra cuántos vuelos hay por cada modelo de avión.
-- Version A (cruzando flights con aircrafts_data):
SELECT a.aircraft_code,
       a.model ->> 'en' AS modelo_avion,
       COUNT(f.flight_id) AS total_vuelos
FROM flights f
JOIN aircrafts_data a ON f.aircraft_code = a.aircraft_code
GROUP BY a.aircraft_code, a.model ->> 'en'
ORDER BY total_vuelos DESC;

-- Version B (cruzando flights con routes y airplanes_data):
-- SELECT ap.airplane_code,
--        ap.model ->> 'en' AS modelo_avion,
--        COUNT(DISTINCT f.flight_id) AS total_vuelos
-- FROM flights f
-- JOIN routes r ON f.route_no = r.route_no
-- JOIN airplanes_data ap ON r.airplane_code = ap.airplane_code
-- GROUP BY ap.airplane_code, ap.model ->> 'en'
-- ORDER BY total_vuelos DESC;


-- Ejercicio 8: Reservas con más de un billete
-- Muestra las reservas que incluyen más de un billete (más de un ticket).
SELECT book_ref,
       COUNT(ticket_no) AS cantidad_billetes
FROM tickets
GROUP BY book_ref
HAVING COUNT(ticket_no) > 1
ORDER BY cantidad_billetes DESC;


-- Ejercicio 10: Las 10 rutas con más vuelos
-- Muestra las 10 combinaciones de aeropuerto de origen y destino con mayor número de vuelos,
-- ordenadas de más a menos.
SELECT departure_airport,
       arrival_airport,
       COUNT(*) AS total_vuelos
FROM flights
GROUP BY departure_airport, arrival_airport
ORDER BY total_vuelos DESC
LIMIT 10;


-- Ejercicio 11: Pasajeros de un vuelo concreto
-- Muestra el nombre de los pasajeros que viajaron en un vuelo concreto (flight_id = 1).
-- Puedes sustituir 1 por cualquier flight_id valido de tu tabla flights.
SELECT tf.flight_id,
       t.ticket_no,
       t.passenger_name
FROM ticket_flights tf
JOIN tickets t ON tf.ticket_no = t.ticket_no
WHERE tf.flight_id = 1;
