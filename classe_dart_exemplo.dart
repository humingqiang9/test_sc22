class Pessoa {
  String nome;
  int idade;
  String? cidade;

  // Construtor nomeado padrão
  Pessoa({required this.nome, required this.idade, this.cidade});

  // Construtor nomeado adicional
  Pessoa.comIdadeNome({required String nome, required int idade}) 
      : nome = nome, 
        idade = idade, 
        cidade = 'Não informada';

  // Método para exibir informações da pessoa
  void exibirInfo() {
    print('Nome: $nome, Idade: $idade, Cidade: $cidade');
  }
}

void main() {
  // Usando o construtor nomeado padrão
  var pessoa1 = Pessoa(nome: 'João', idade: 30, cidade: 'São Paulo');
  pessoa1.exibirInfo();

  // Usando o construtor nomeado adicional
  var pessoa2 = Pessoa.comIdadeNome(nome: 'Maria', idade: 25);
  pessoa2.exibirInfo();
}