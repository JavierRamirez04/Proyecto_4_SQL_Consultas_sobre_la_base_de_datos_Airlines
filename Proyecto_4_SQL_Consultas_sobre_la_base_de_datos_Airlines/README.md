# Proyecto 4: SQL — Consultas sobre la base de datos Airlines

Repositorio con la resolución de los 12 ejercicios obligatorios de SQL sobre la base de datos demo **Airlines** de PostgreSQL.

## Estructura del repositorio

```text
Proyecto_4_SQL_Consultas_sobre_la_base_de_datos_Airlines/
├─ 01_comprobacion_version/
│  └─ 01_inspeccion_esquema.sql
├─ 02_consultas_basicas/
│  └─ 01_select_y_filtros_simples.sql
├─ 03_filtros_y_patrones/
│  └─ 01_patrones_y_fechas.sql
├─ 04_joins_y_agregaciones/
│  └─ 01_agrupaciones_y_enlaces.sql
├─ 05_subconsultas/
│  └─ 01_subconsultas_aeropuertos.sql
├─ IntroBBDD.sql
└─ README.md
```

## Contenido principal

- **`IntroBBDD.sql`**: archivo principal exigido en el enunciado con los 12 ejercicios numerados y comentados listos para ejecutar en pgAdmin 4 (`Query Tool`). Incluye las consultas para la **Versión A** (`aircrafts_data`, `airports_data`, código `733`) y las variantes comentadas para la **Versión B** (`airplanes_data`, `routes`, código `7M7`).
- **Carpetas temáticas (`01_...` a `05_...`)**: organización modular de las consultas por tipo de operación SQL (`SELECT`, filtros con `ILIKE` e intervalos, `JOIN`, `GROUP BY`, `HAVING` y subconsultas con `NOT IN` / `NOT EXISTS`).

## Pasos seguidos

1. Instalación de PostgreSQL y pgAdmin 4 e importación de la base de datos `demo` (`demo-small`).
2. Comprobación de la versión del esquema instalado (`aircrafts_data` vs `airplanes_data` / `routes`).
3. Ejecución y validación de cada una de las 12 consultas en `Query Tool` de pgAdmin 4.
4. Documentación en `IntroBBDD.sql` y subida del proyecto a GitHub.
