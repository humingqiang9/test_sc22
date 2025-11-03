# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(datos) {
  # Verificar que la entrada sea numérica
  if (!is.numeric(datos)) {
    stop("Los datos deben ser numéricos")
  }
  
  # Calcular la desviación estándar
  desviacion <- sd(datos, na.rm = TRUE)
  
  return(desviacion)
}

# Ejemplo de uso
# datos_ejemplo <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
# resultado <- calcular_desviacion_estandar(datos_ejemplo)
# print(resultado)
