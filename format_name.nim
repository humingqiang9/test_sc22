import std/[strutils, random, os]

# Inicializar generador de números aleatorios
randomize()

# Función para formatear el nombre completo
proc formatFullName(firstName, lastName: string): string =
  # Convertir a mayúsculas la primera letra y minúsculas las demás
  let formattedFirstName = firstName.capitalizeAscii()
  let formattedLastName = lastName.capitalizeAscii()
  result = formattedFirstName & " " & formattedLastName

# Función para generar un nombre de archivo aleatorio
proc generateRandomFilename(extension: string = ".txt"): string =
  let randomPart = rand(100000..999999)  # Número aleatorio de 6 dígitos
  result = "nombre_" & $randomPart & extension

# Nombre completo de ejemplo
let firstName = "juan"
let lastName = "perez"

# Formatear el nombre completo
let fullName = formatFullName(firstName, lastName)
echo "Nombre formateado: ", fullName

# Generar nombre de archivo aleatorio
let filename = generateRandomFilename()

# Guardar el nombre formateado en el archivo
try:
  writeFile(filename, fullName)
  echo "Nombre guardado en el archivo: ", filename
except IOError:
  echo "Error al escribir en el archivo"