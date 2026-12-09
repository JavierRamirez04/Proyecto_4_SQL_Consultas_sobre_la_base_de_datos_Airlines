-- ============================================================================
-- PROYECTO 4: SQL - CONSULTAS SOBRE LA BASE DE DATOS AIRLINES
-- Archivo principal de entrega: IntroBBDD.sql
-- Autor: Francisco Javier Ramirez
-- ============================================================================
-- Nota de compatibilidad entre Version A (clasica) y Version B (actualizada):
-- Las consultas activas estan escritas para la Version A (aircrafts_data,
-- airports_data, aircraft_code, codigo Boeing 737 = '733').
-- Si tu base de datos usa la Version B (airplanes_data, routes, airplane_code,
-- codigo Boeing 737 = '7M7'), tienes la variante lista justo debajo comentada.
-- ============================================================================


-- Ejercicio 1: Vuelos con status 'On Time'
SELECT flight_id, flight_no, status
FROM flights
WHERE status = 'On Time';


-- Ejercicio 2: Reservas de importe elevado (mayor a 1.000.000 de rublos)
SELECT *
FROM bookings
WHERE total_amount > 1000000;
-- Comentario: En la base demo-small puede devolver 0 filas porque ninguna reserva
-- supera 1.000.000. El importe maximo real se consulta con: SELECT MAX(total_amount) FROM bookings;


-- Ejercicio 3: Modelos de avion disponibles
-- Version A:
SELECT *
FROM aircrafts_data;
-- Version B:
-- SELECT * FROM airplanes_data;


-- Ejercicio 4: Vuelos operados por un Boeing 737
-- Version A (codigo '733' en flights):
SELECT flight_id
FROM flights
WHERE aircraft_code = '733';

-- Version B (codigo '7M7' enlazando flights con routes y evitando duplicados con DISTINCT):
-- SELECT DISTINCT f.flight_id
-- FROM flights f
-- JOIN routes r ON f.route_no = r.route_no
-- WHERE r.airplane_code = '7M7';


-- Ejercicio 5: Tickets de las pasajeras/os llamados "Irina"
SELECT *
FROM tickets
WHERE passenger_name ILIKE '%Irina%';


-- Ejercicio 6: Ciudades con mas de un aeropuerto
-- Version A (airports_data con JSON):
SELECT city ->> 'en' AS ciudad,
       COUNT(*) AS total_aeropuertos
FROM airports_data
GROUP BY city ->> 'en'
HAVING COUNT(*) > 1;

-- Version B (si la tabla es airports con texto plano):
-- SELECT city AS ciudad, COUNT(*) AS total_aeropuertos
-- FROM airports
-- GROUP BY city
-- HAVING COUNT(*) > 1;


-- Ejercicio 7: Numero de vuelos por modelo de avion
-- Version A:
SELECT a.aircraft_code,
       a.model ->> 'en' AS modelo_avion,
       COUNT(f.flight_id) AS total_vuelos
FROM flights f
JOIN aircrafts_data a ON f.aircraft_code = a.aircraft_code
GROUP BY a.aircraft_code, a.model ->> 'en'
ORDER BY total_vuelos DESC;

-- Version B:
-- SELECT ap.airplane_code,
--        ap.model ->> 'en' AS modelo_avion,
--        COUNT(DISTINCT f.flight_id) AS total_vuelos
-- FROM flights f
-- JOIN routes r ON f.route_no = r.route_no
-- JOIN airplanes_data ap ON r.airplane_code = ap.airplane_code
-- GROUP BY ap.airplane_code, ap.model ->> 'en'
-- ORDER BY total_vuelos DESC;


-- Ejercicio 8: Reservas con mas de un billete
SELECT book_ref,
       COUNT(ticket_no) AS cantidad_billetes
FROM tickets
GROUP BY book_ref
HAVING COUNT(ticket_no) > 1
ORDER BY cantidad_billetes DESC;


-- Ejercicio 9: Vuelos con retraso de salida superior a una hora
SELECT flight_id,
       flight_no,
       scheduled_departure,
       actual_departure,
       (actual_departure - scheduled_departure) AS retraso_salida
FROM flights
WHERE actual_departure IS NOT NULL
  AND (actual_departure - scheduled_departure) > INTERVAL '1 hour';


-- Ejercicio 10: Las 10 rutas con mas vuelos
SELECT departure_airport,
       arrival_airport,
       COUNT(*) AS total_vuelos
FROM flights
GROUP BY departure_airport, arrival_airport
ORDER BY total_vuelos DESC
LIMIT 10;


-- Ejercicio 11: Pasajeros de un vuelo concreto (ejemplo con flight_id = 1)
SELECT tf.flight_id,
       t.ticket_no,
       t.passenger_name
FROM ticket_flights tf
JOIN tickets t ON tf.ticket_no = t.ticket_no
WHERE tf.flight_id = 1;


-- Ejercicio 12: Aeropuertos sin ningun vuelo de salida
-- Version A (airports_data):
SELECT airport_code,
       airport_name ->> 'en' AS nombre_aeropuerto,
       city ->> 'en' AS ciudad
FROM airports_data
WHERE airport_code NOT IN (
    SELECT DISTINCT departure_airport
    FROM flights
    WHERE departure_airport IS NOT NULL
);

-- Version B (si la tabla de aeropuertos se llama airports con columnas en texto):
-- SELECT airport_code, airport_name, city
-- FROM airports
-- WHERE airport_code NOT IN (
--     SELECT DISTINCT departure_airport
--     FROM flights
--     WHERE departure_airport IS NOT NULL
-- );
