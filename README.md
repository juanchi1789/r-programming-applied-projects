# R Programming – Applied Projects

Repositorio orientado a practicar y profundizar el lenguaje **R** mediante **proyectos aplicados** con datasets lo más realistas posible. El objetivo es desarrollar criterio analítico y buenas prácticas de trabajo (estructura, reproducibilidad y comunicación) a través de distintos tipos de problemas.

## Enfoque

Este repositorio está orientado a:

- Práctica del lenguaje R (data wrangling, visualización, estadística aplicada).
- Desarrollo de proyectos con datos reales (cuando aplique: fuentes públicas, APIs, datasets abiertos).
- Exploración de enfoques analíticos y estadísticos: **EDA**, **modelado**, **series de tiempo**, **validación**, **reporting**.

Los proyectos pueden abarcar múltiples aplicaciones (exploratorio, inferencia, forecasting, modelos predictivos, segmentación, medición/atribución, etc.), priorizando claridad, trazabilidad y resultados reproducibles.

## Estructura del repo

- `data/`
  - `raw/` datos originales (solo lectura; no se editan manualmente).
  - `processed/` datos procesados listos para análisis/modelado.
- `projects/` proyectos individuales (cada uno con su propio README, scripts y outputs).
- `docs/` notas, documentación y explicaciones conceptuales.
- `scripts/` funciones/utilidades reutilizables (helpers, loaders, limpieza, etc.).

## Convenciones recomendadas

- Cada proyecto en `projects/<nombre_proyecto>/` debe incluir:
  - `README.md` con objetivo, dataset, metodología y hallazgos.
  - `analysis.R` (o `main.R`) como punto de entrada reproducible.
  - `outputs/` (opcional) para figuras y tablas generadas.
- Guardar datos grandes o sensibles fuera del repo; usar `.gitignore`.
- Mantener scripts idempotentes: correr de 0 a resultados sin pasos manuales.

## Primeros pasos (local)

1. Clonar el repo
2. Ejecutar un análisis:
   - `Rscript projects/<proyecto>/analysis.R`

> Nota: este repositorio evita asumir paquetes específicos. Cuando un proyecto requiera paquetes, se documenta en su README y/o en un `renv.lock` del proyecto.

