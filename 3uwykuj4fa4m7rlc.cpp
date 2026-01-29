#include <iostream>
#include <string>

// Classe base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    Animal(const std::string& n, int i) : nome(n), idade(i) {}

    virtual void emitirSom() {
        std::cout << nome << " está emitindo um som." << std::endl;
    }

    void exibirInfo() const {
        std::cout << "Nome: " << nome << ", Idade: " << idade << std::endl;
    }
};

// Classe derivada
class Cachorro : public Animal {
private:
    std::string raca;

public:
    Cachorro(const std::string& n, int i, const std::string& r)
        : Animal(n, i), raca(r) {}

    void emitirSom() {
        std::cout << nome << " (cachorro da raça " << raca << ") late: Au au!" << std::endl;
    }

    void buscarBola() const {
        std::cout << nome << " está buscando a bola." << std::endl;
    }
};

int main() {
    // Objeto da classe base
    Animal animal("Bicho", 5);
    animal.exibirInfo();
    animal.emitirSom();

    std::cout << std::endl;

    // Objeto da classe derivada
    Cachorro cachorro("Rex", 3, "Pastor Alemão");
    cachorro.exibirInfo();
    cachorro.emitirSom();
    cachorro.buscarBola();

    return 0;
}
