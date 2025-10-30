import std/strutils
import std/random
import std/os

# Función para generar un nombre de archivo aleatorio
proc generateRandomFileName(): string =
  result = ""
  for i in 0..9:
    result.add(char(rand('a'..'z')))
  result.add(".txt")

# Función para formatear el nombre completo
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii & " " & lastName.capitalizeAscii

# Nombre completo de ejemplo
let firstName = "juan"
let lastName = "pÉrez"

# Formatear el nombre
let fullName = formatFullName(firstName, lastName)

# Generar nombre de archivo aleatorio
let fileName = generateRandomFileName()

# Guardar el nombre formateado en el archivo
writeFile(fileName, fullName)

echo "Nombre formateado: ", fullName
echo "Guardado en archivo: ", fileName