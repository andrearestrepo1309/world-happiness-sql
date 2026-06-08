-- ############################################
-- WORLD HAPPINESS REPORT — Andrea Sierra Restrepo
-- PostgreSQL 18
-- Datos: 2015-2019 (Kaggle)
-- ############################################

-- CREATE DATABASE happiness;

-- ############################################
-- TABLA
-- ############################################

CREATE TABLE happiness (
  id SERIAL PRIMARY KEY,
  country VARCHAR(100),
  region VARCHAR(100),
  happiness_rank INTEGER,
  happiness_score DECIMAL(8,5),
  standard_error DECIMAL(8,5),
  lower_ci DECIMAL(8,5),
  upper_ci DECIMAL(8,5),
  gdp_per_capita DECIMAL(8,5),
  family DECIMAL(8,5),
  health DECIMAL(8,5),
  freedom DECIMAL(8,5),
  trust_government DECIMAL(8,5),
  generosity DECIMAL(8,5),
  dystopia_residual DECIMAL(8,5),
  year INTEGER
);

-- ############################################
-- IMPORTAR DATOS (ejecutar desde psql)
-- ############################################

-- 2015
\copy happiness (country, region, happiness_rank, happiness_score, standard_error, gdp_per_capita, family, health, freedom, trust_government, generosity, dystopia_residual) FROM '2015.csv' DELIMITER ',' CSV HEADER;
UPDATE happiness SET year = 2015 WHERE year IS NULL;

-- 2016
\copy happiness (country, region, happiness_rank, happiness_score, lower_ci, upper_ci, gdp_per_capita, family, health, freedom, trust_government, generosity, dystopia_residual) FROM '2016.csv' DELIMITER ',' CSV HEADER;
UPDATE happiness SET year = 2016 WHERE year IS NULL;

-- 2017
\copy happiness (country, happiness_rank, happiness_score, upper_ci, lower_ci, gdp_per_capita, family, health, freedom, generosity, trust_government, dystopia_residual) FROM '2017.csv' DELIMITER ',' CSV HEADER;
UPDATE happiness SET year = 2017 WHERE year IS NULL;

-- 2018
\copy happiness (happiness_rank, country, happiness_score, gdp_per_capita, family, health, freedom, generosity, trust_government) FROM '2018.csv' DELIMITER ',' CSV HEADER;
UPDATE happiness SET year = 2018 WHERE year IS NULL;

-- 2019
\copy happiness (happiness_rank, country, happiness_score, gdp_per_capita, family, health, freedom, generosity, trust_government) FROM '2019.csv' DELIMITER ',' CSV HEADER;
UPDATE happiness SET year = 2019 WHERE year IS NULL;

-- ############################################
-- QUERIES DE ANÁLISIS
-- ############################################

-- 1. Evolución de Colombia (2015-2019)
SELECT year, happiness_rank, happiness_score
FROM happiness
WHERE country = 'Colombia'
ORDER BY year;

-- 2. Países que más mejoraron entre 2015 y 2019
SELECT 
  h2019.country,
  h2015.happiness_rank AS rank_2015,
  h2019.happiness_rank AS rank_2019,
  h2015.happiness_rank - h2019.happiness_rank AS puestos_ganados
FROM happiness h2015
JOIN happiness h2019 ON h2015.country = h2019.country
WHERE h2015.year = 2015 AND h2019.year = 2019
ORDER BY puestos_ganados DESC
LIMIT 10;

-- 3. Países que más cayeron entre 2015 y 2019
SELECT 
  h2019.country,
  h2015.happiness_rank AS rank_2015,
  h2019.happiness_rank AS rank_2019,
  h2015.happiness_rank - h2019.happiness_rank AS puestos_ganados
FROM happiness h2015
JOIN happiness h2019 ON h2015.country = h2019.country
WHERE h2015.year = 2015 AND h2019.year = 2019
ORDER BY puestos_ganados ASC
LIMIT 10;

-- 4. Promedio de felicidad por región (2015)
SELECT 
  region,
  ROUND(AVG(happiness_score)::numeric, 3) AS promedio,
  COUNT(*) AS paises,
  MIN(happiness_rank) AS mejor_puesto,
  MAX(happiness_rank) AS peor_puesto
FROM happiness
WHERE year = 2015 AND region IS NOT NULL
GROUP BY region
ORDER BY promedio DESC;

-- 5. Relación GDP vs felicidad (2019)
SELECT 
  country,
  happiness_rank,
  happiness_score,
  gdp_per_capita
FROM happiness
WHERE year = 2019
ORDER BY happiness_rank
LIMIT 20;
