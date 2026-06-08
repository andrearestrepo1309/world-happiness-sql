# World Happiness Report — Análisis SQL (2015-2019)

Análisis exploratorio del World Happiness Report usando SQL puro en PostgreSQL.
Los datos abarcan 5 años (2015-2019) y 150+ países, permitiendo identificar
tendencias globales y, además, el caso particular de Colombia.

---

## Preguntas que responde este análisis

- ¿Qué países han mantenido el puntaje de felicidad?
- ¿Qué países mejoraron o empeoraron más entre 2015 y 2019?
- ¿Hubo evolución de Colombia respecto al ranking mundial?
- ¿Existe relación entre el GDP per cápita y la felicidad?
- ¿Qué regiones del mundo son más felices?

---

## Estructura de la base de datos

Una sola tabla `happiness` que consolida los 5 años de datos:

```sql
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
```

> **Nota:** Las columnas `region`, `standard_error`, `lower_ci` y `upper_ci` solo tienen datos para 2015 y 2016, ya que los años siguientes no las incluían en el dataset original.

---

## Queries destacadas

### 1. Evolución de Colombia (2015-2019)

```sql
SELECT year, happiness_rank, happiness_score
FROM happiness
WHERE country = 'Colombia'
ORDER BY year;
```

### 2. Países que más mejoraron

```sql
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
```

### 3. Países que más cayeron

```sql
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
```

### 4. Promedio de felicidad por región (2015)

```sql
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
```

### 5. Relación GDP vs felicidad (2019)

```sql
SELECT 
  country,
  happiness_rank,
  happiness_score,
  gdp_per_capita
FROM happiness
WHERE year = 2019
ORDER BY happiness_rank
LIMIT 20;
```

---

## Hallazgos principales

- **Europa del Norte domina el ranking** — Finlandia, Dinamarca, Noruega, Islandia y Suecia ocupan consistentemente los primeros puestos. El top 10 tiene puntajes muy similares entre sí, con apenas 0.5 puntos de diferencia entre el primero y el décimo.

- **Venezuela tuvo la caída más dramática** — bajó 85 puestos entre 2015 y 2019, del puesto 23 al 108.

- **Los países que más mejoraron son mayormente africanos** — Benin subió 53 puestos, seguido de Costa de Marfil con 52.

- **Colombia muestra una tendencia negativa sostenida** — bajó del puesto 33 al 43 entre 2015 y 2019, con una caída continua.

- **El GDP tiene correlación positiva con la felicidad**, pero no es determinante, Colombia alcanza un puntaje de 6.1 con un GDP per cápita medio, similar al de países con mayor ingreso.

---

## Tecnologías usadas

- **PostgreSQL 18**
- **DBeaver** — cliente SQL
- **SQL** — DDL, DML, JOINs, Self JOINs, agregaciones, Window Functions

## Notebook en Kaggle

El análisis visual con Python y matplotlib está disponible en Kaggle:  
[Ver notebook en Kaggle](https://www.kaggle.com/code/andreasierrarestrepo/notebookf0d76d3257)

---

## Autora

**Andrea Sierra Restrepo**  
Ingeniera Electrónica — Universidad Tecnológica de Pereira  
[LinkedIn](https://www.linkedin.com/in/andrea-sierra-restrepo-753870278/) · [GitHub](https://github.com/andrearestrepo1309)
