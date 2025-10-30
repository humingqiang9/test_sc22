# Crear una lista en Elixir
lista = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

# Filtrar números pares
filtrados = Enum.filter(lista, fn x -> rem(x, 2) == 0 end)

# Mapear para elevar al cuadrado
mapeados = Enum.map(filtrados, fn x -> x * x end)

# Mostrar resultados
IO.puts("Lista original: #{inspect(lista)}")
IO.puts("Números pares: #{inspect(filtrados)}")
IO.puts("Números pares elevados al cuadrado: #{inspect(mapeados)}")

# Operación combinada: filtrar y mapear
resultado = lista
  |> Enum.filter(&rem(&1, 2) == 0)
  |> Enum.map(&(&1 * &1))

IO.puts("Resultado combinado: #{inspect(resultado)}")