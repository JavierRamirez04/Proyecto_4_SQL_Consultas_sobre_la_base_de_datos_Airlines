-- ============================================================================
-- EJERCICIOS 4, 5 Y 9: FILTROS AVANZADOS, COMODINES E INTERVALOS DE TIEMPO
-- ============================================================================

-- Ejercicio 4: Vuelos operados por un Boeing 737
-- Devuelve los identificadores de vuelo (flight_id) operados con un Boeing 737.
-- Version A (clasica: codigo '733' directamente en flights):
SELECT flight_id
FROM flights
WHERE aircraft_code = '733';

-- Version B (actualizada: codigo '7M7' enlazando flights con routes y evitando duplicados):
-- SELECT DISTINCT f.flight_id
-- FROM flights f
-- JOIN routes r ON f.route_no = r.route_no
-- WHERE r.airplane_code = '7M7';


-- Ejercicio 5: Tickets de las pasajeras/os llamados "Irina"
-- Muestra la informacion detallada de los tickets comprados por personas cuyo nombre sea Irina.
-- Usamos ILIKE con comodines porque el campo passenger_name contiene nombre + apellido (ej. IRINA IVANOVA).
SELECT *
FROM tickets
WHERE passenger_name ILIKE '%Irina%';


-- Ejercicio 9: Vuelos con retraso de salida superior a una hora
-- Muestra los vuelos cuya salida real (actual_departure) se retraso mas de una hora
-- respecto a la salida programada (scheduled_departure).
SELECT flight_id,
       flight_no,
       scheduled_departure,
       actual_departure,
       (actual_departure - scheduled_departure) AS retraso_salida
FROM flights
WHERE actual_departure IS NOT NULL
  AND (actual_departure - scheduled_departure) > INTERVAL '1 hour';
