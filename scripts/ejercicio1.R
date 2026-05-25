cat("---- Ejercicio 1: Bounding Box ----\n")

# Función pura para calcular la caja delimitadora
# Entrada:
#   lista_coords: lista de vectores c(latitud, longitud)
# Salida:
#   vector nombrado con lat_min, lat_max, lon_min, lon_max

calcular_bbox <- function(lista_coords) {
  latitudes <- c()
  longitudes <- c()

  for (i in 1:length(lista_coords)) {
    punto <- lista_coords[[i]]
    latitudes <- c(latitudes, punto[1])
    longitudes <- c(longitudes, punto[2])
  }

  bbox <- c(
    lat_min = min(latitudes),
    lat_max = max(latitudes),
    lon_min = min(longitudes),
    lon_max = max(longitudes)
  )

  return(bbox)
}

# Datos de prueba
puntos_monitoreo <- list(
  c(4.6097, -74.0817),
  c(6.2442, -75.5812),
  c(3.4516, -76.5320),
  c(10.3910, -75.4794)
)

bbox_resultado <- calcular_bbox(puntos_monitoreo)

cat("Bounding Box calculada:\n")
print(bbox_resultado)