enum Produto {
    case livro(String, Double) // nome e preço
    case eletronico(String, Double, Int) // nome, preço e garantia em meses
    case alimento(String, Double, String) // nome, preço e data de validade
}

// Exemplo de uso
let item1 = Produto.livro("O Senhor dos Anéis", 49.90)
let item2 = Produto.eletronico("iPhone", 5999.00, 24)
let item3 = Produto.alimento("Leite", 4.50, "10/11/2023")

print("Exemplos de produtos:")
print(item1)
print(item2)
print(item3)