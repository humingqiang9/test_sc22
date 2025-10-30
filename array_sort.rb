# Crear un array con elementos
array = [5, 2, 8, 1, 9, 3, 7, 4, 6]

# Ordenar el array
sorted_array = array.sort

# Generar un nombre de archivo aleatorio
random_name = "output_#{Time.now.to_i}_#{rand(1000..9999)}"
filename = "#{random_name}.txt"

# Guardar el array ordenado en el archivo
File.write(filename, sorted_array.join(", "))

puts "Array ordenado guardado en: #{filename}"
puts "Array original: #{array}"
puts "Array ordenado: #{sorted_array}"