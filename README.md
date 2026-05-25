# Tarea – Funciones y Clases

Este repositorio contiene el desarrollo del capítulo 9, **Funciones y Clases: el camino a la modularización**, enfocado en la creación de funciones reutilizables y en el uso del sistema S3 de R para modelar objetos espaciales.

La solución se desarrolló en **R** y responde a los dos ejercicios propuestos en la guía: el cálculo de una **Bounding Box** a partir de una lista de coordenadas y la construcción de una **RutaGeografica** que almacena puntos espaciales y calcula la distancia total entre tramos. El PDF del capítulo pide justamente esos dos ejercicios y además un documento analítico en Quarto con respuestas argumentadas sobre DRY, POO y eficiencia de motores de ejecución. fileciteturn27file2 fileciteturn27file4

## Autor

Viviana Andrea Peña González

## Objetivo

Aplicar los conceptos de modularización vistos en clase mediante:

- una función pura llamada `calcular_bbox` para obtener la caja delimitadora de un conjunto de coordenadas, y
- una estructura `RutaGeografica` basada en S3 que permita agregar objetos `PuntoEspacial` y medir la distancia total de una ruta.

## Contenido del repositorio

```text
09_funciones/
├── haversine.ipynb
├── ejercicio1.R
├── ejercicio2.R
├── respuestas.qmd
├── respuestas.html
├── respuestas.pdf
└── README.md
```

## Descripción de archivos

### `ejercicio1.R`
Implementa la función pura `calcular_bbox(lista_coords)`, que recorre una lista de coordenadas y devuelve:

- latitud mínima
- latitud máxima
- longitud mínima
- longitud máxima

El archivo cargado contiene exactamente esa lógica y devuelve un vector nombrado con `lat_min`, `lat_max`, `lon_min` y `lon_max`. fileciteturn27file0

### `ejercicio2.R`
Implementa el ejercicio de modelado de una ruta usando S3 en R. Incluye:

- función `haversine()`
- constructor `nuevo_punto_espacial()`
- método `distancia_hacia.PuntoEspacial()`
- constructor `nueva_ruta_geografica()`
- método `agregar_punto.RutaGeografica()`
- método `medir_distancia_total.RutaGeografica()`

El script de prueba crea tres puntos: Bogotá, Medellín y Cali, luego construye la ruta `Ruta de los Andes` y calcula su distancia total. fileciteturn27file3

### `haversine.ipynb`
Notebook de apoyo con el desarrollo previo de la función de distancia Haversine.

### `respuestas.qmd`
Documento analítico en Quarto donde se integran los bloques de código y se responden las preguntas teóricas exigidas por la guía.

### `respuestas.html` y `respuestas.pdf`
Salidas renderizadas del documento en Quarto.

## Ejercicios resueltos

### Ejercicio 1. El cazador de coordenadas

La guía pide una función pura llamada `calcular_bbox` que reciba una lista de múltiples coordenadas y devuelva los cuatro extremos espaciales de la caja delimitadora. fileciteturn27file5

En esta solución se utilizó una lista de puntos de monitoreo y se recorrió internamente la colección para separar latitudes y longitudes antes de calcular mínimos y máximos. El script cargado muestra exactamente ese procedimiento. fileciteturn27file0

### Ejercicio 2. Modelando una ruta espacial

La guía pide crear una estructura superior llamada `RutaGeografica`, con un constructor, un método `agregar_punto()` y un método `medir_distancia_total()` que sume distancias entre tramos usando `distancia_hacia()`. fileciteturn27file2

La solución se implementó con el sistema S3 de R, usando listas etiquetadas con `class(obj) <- "PuntoEspacial"` y `class(obj) <- "RutaGeografica"`, junto con funciones genéricas y métodos específicos. Ese enfoque coincide con la explicación del capítulo sobre el paradigma S3 como un sistema basado en “etiquetas” o “post-it”, en contraste con las clases estrictas de Python. fileciteturn27file5

## Conceptos trabajados

Este taller permitió reforzar tres ideas principales del capítulo:

- **Funciones puras y regla DRY**: evitar copiar lógica repetida y encapsular cálculos en funciones reutilizables.
- **Sistema S3 en R**: construir objetos como listas etiquetadas y despachar comportamiento con `UseMethod()`.
- **Motores de ejecución**: entender por qué Julia puede acelerar cálculos masivos mediante despacho múltiple y compilación JIT, mientras R hace despacho simple en tiempo de ejecución. El propio capítulo resume esa diferencia de motores. fileciteturn27file4 fileciteturn27file6

## Ejecución

### Correr el ejercicio 1

```r
source("ejercicio1.R", encoding = "UTF-8")
```

### Correr el ejercicio 2

```r
source("ejercicio2.R", encoding = "UTF-8")
```

### Renderizar el informe

```bash
quarto render respuestas.qmd
```

## Resultados esperados

Al ejecutar correctamente los scripts, se obtiene:

- una Bounding Box calculada a partir de las coordenadas del ejercicio 1, y
- una ruta geográfica con tres puntos y una distancia total calculada por suma de tramos para el ejercicio 2. El archivo `ejercicio2.R` muestra esa prueba explícitamente con Bogotá, Medellín y Cali. fileciteturn27file3

## Comentario final

El taller no se limita a que el código funcione. La guía también exige explicar la lógica de diseño del software y contrastar paradigmas entre Python, R y Julia. Por eso el repositorio incluye tanto los scripts como el documento analítico en Quarto, tal como lo pide el enunciado. fileciteturn27file4
