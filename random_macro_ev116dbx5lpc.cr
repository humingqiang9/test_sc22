# Macro para gerar métodos dinamicamente
macro define_methods(*names)
  {% for name in names %}
    def {{name.id}}
      puts "Método {{name.id}} foi chamado!"
    end
  {% end %}
end

# Usando o macro para definir alguns métodos
define_methods(hello, world, crystal, programming)

# Classe de exemplo para demonstrar o uso
class Example
  define_methods(test, example, demo)
end