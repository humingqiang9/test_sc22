# Generar un nombre de archivo aleatorio
letras <- c(letters, LETTERS, 0:9)
nombre_aleatorio <- paste(sample(letras, 10, replace = TRUE), collapse = "")
nombre_archivo <- paste0(nombre_aleatorio, ".R")

# Leer el contenido de la función
funcion_content <- readLines("std_dev_function.R")

# Escribir la función en el archivo con nombre aleatorio
writeLines(funcion_content, nombre_archivo)

cat("Función guardada en el archivo:", nombre_archivo, "\n")