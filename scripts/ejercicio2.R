cat("---- Ejercicio 2: RutaGeografica ----\n")

# Función base Haversine
haversine <- function(lat1, lon1, lat2, lon2, radio = 6371.0) {
  rad <- function(g) g * pi / 180

  dlat <- rad(lat2 - lat1)
  dlon <- rad(lon2 - lon1)

  a <- sin(dlat / 2)^2 +
    cos(rad(lat1)) * cos(rad(lat2)) * sin(dlon / 2)^2

  c <- 2 * atan2(sqrt(a), sqrt(1 - a))

  return(radio * c)
}

# Constructor S3 de PuntoEspacial
nuevo_punto_espacial <- function(latitud, longitud, nombre = "Punto sin nombre") {
  obj <- list(
    latitud = latitud,
    longitud = longitud,
    nombre = nombre
  )
  class(obj) <- "PuntoEspacial"
  return(obj)
}

# Método print para PuntoEspacial
print.PuntoEspacial <- function(obj) {
  cat(sprintf("[%s] (Lat: %.4f, Lon: %.4f)\n",
              obj$nombre, obj$latitud, obj$longitud))
}

# Método genérico y específico para distancia
distancia_hacia <- function(obj_origen, obj_destino, radio = 6371.0) {
  UseMethod("distancia_hacia")
}

distancia_hacia.PuntoEspacial <- function(obj_origen, obj_destino, radio = 6371.0) {
  return(
    haversine(
      obj_origen$latitud, obj_origen$longitud,
      obj_destino$latitud, obj_destino$longitud,
      radio = radio
    )
  )
}

# Constructor S3 de RutaGeografica
nueva_ruta_geografica <- function(nombre) {
  obj <- list(
    nombre = nombre,
    puntos = list()
  )
  class(obj) <- "RutaGeografica"
  return(obj)
}

# Método genérico y específico para agregar punto
agregar_punto <- function(ruta, punto) {
  UseMethod("agregar_punto")
}

agregar_punto.RutaGeografica <- function(ruta, punto) {
  ruta$puntos <- append(ruta$puntos, list(punto))
  return(ruta)
}

# Método genérico y específico para medir distancia total
medir_distancia_total <- function(ruta, radio = 6371.0) {
  UseMethod("medir_distancia_total")
}

medir_distancia_total.RutaGeografica <- function(ruta, radio = 6371.0) {
  distancia_total <- 0

  if (length(ruta$puntos) < 2) {
    return(distancia_total)
  }

  for (i in 1:(length(ruta$puntos) - 1)) {
    punto_a <- ruta$puntos[[i]]
    punto_b <- ruta$puntos[[i + 1]]

    distancia_total <- distancia_total + distancia_hacia(
      punto_a, punto_b, radio = radio
    )
  }

  return(distancia_total)
}

# Prueba del ejercicio
p1 <- nuevo_punto_espacial(4.6097, -74.0817, "Bogotá")
p2 <- nuevo_punto_espacial(6.2442, -75.5812, "Medellín")
p3 <- nuevo_punto_espacial(3.4516, -76.5320, "Cali")

ruta_andes <- nueva_ruta_geografica("Ruta de los Andes")
ruta_andes <- agregar_punto(ruta_andes, p1)
ruta_andes <- agregar_punto(ruta_andes, p2)
ruta_andes <- agregar_punto(ruta_andes, p3)

cat("Ruta creada:", ruta_andes$nombre, "\n")
cat("Número de puntos:", length(ruta_andes$puntos), "\n")

dist_total <- medir_distancia_total(ruta_andes)
cat(sprintf("Distancia total de la ruta: %.2f km\n", dist_total))