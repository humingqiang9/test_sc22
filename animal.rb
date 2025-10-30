# Classe base (superclasse)
class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "Algum som genérico de animal"
  end

  def descricao
    "Este é um animal chamado #{@nome}"
  end
end

# Classe derivada (subclasse) com herança
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o método initialize da superclasse
    @raca = raca
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "Au au!"
  end

  # Sobrescrita do método descricao
  def descricao
    "Este é um cachorro chamado #{@nome} da raça #{@raca}"
  end
end

# Classe derivada (subclasse) com herança
class Gato < Animal
  def initialize(nome, cor)
    super(nome)  # Chama o método initialize da superclasse
    @cor = cor
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "Miau!"
  end

  # Sobrescrita do método descricao
  def descricao
    "Este é um gato chamado #{@nome} com pelagem #{@cor}"
  end
end

# Exemplo de uso
puts "=== Exemplo de Herança e Sobrescrita em Ruby ==="
puts

animal_generico = Animal.new("Bicho")
puts animal_generico.descricao
puts "Som: #{animal_generico.fazer_som}"
puts

cachorro = Cachorro.new("Rex", "Labrador")
puts cachorro.descricao
puts "Som: #{cachorro.fazer_som}"
puts

gato = Gato.new("Felix", "preta")
puts gato.descricao
puts "Som: #{gato.fazer_som}"