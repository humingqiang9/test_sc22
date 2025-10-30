# Crear un array con elementos
array = [5, 2, 8, 1, 9, 3, 7, 4, 6]

# Ordenar el array
sorted_array = array.sort

# Generar un nombre de archivo aleatorio más simple
random_name = "output_#{Time.local.to_unix}"
filename = "#{random_name}.txt"

# Guardar el array ordenado en el archivo
File.write(filename, sorted_array.join(", "))

puts "Array ordenado guardado en: #{filename}"
puts "Array original: #{array}"
puts "Array ordenado: #{sorted_array}"