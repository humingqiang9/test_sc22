<?php

class ClasseMagica
{
    private $propriedades = [];

    // Método mágico para definir uma propriedade
    public function __set($nome, $valor)
    {
        echo "Definindo propriedade '$nome' com valor '$valor'\n";
        $this->propriedades[$nome] = $valor;
    }

    // Método mágico para obter uma propriedade
    public function __get($nome)
    {
        echo "Acessando propriedade '$nome'\n";
        if (array_key_exists($nome, $this->propriedades)) {
            return $this->propriedades[$nome];
        }
        return null;
    }

    // Método mágico para verificar se uma propriedade existe
    public function __isset($nome)
    {
        echo "Verificando se a propriedade '$nome' está definida\n";
        return isset($this->propriedades[$nome]);
    }

    // Método mágico para apagar uma propriedade
    public function __unset($nome)
    {
        echo "Removendo propriedade '$nome'\n";
        unset($this->propriedades[$nome]);
    }

    // Método mágico chamado quando o objeto é convertido para string
    public function __toString()
    {
        return "Este é um objeto mágico com as seguintes propriedades: " . 
               implode(', ', array_keys($this->propriedades));
    }

    // Método mágico chamado quando o objeto é chamado como uma função
    public function __invoke($parametro = null)
    {
        echo "Objeto invocado como função com parâmetro: '$parametro'\n";
        return "Resultado da invocação";
    }

    // Método mágico chamado quando um método inacessível é chamado
    public function __call($nome, $argumentos)
    {
        echo "Tentando chamar método mágico '$nome' com argumentos: " . 
             implode(', ', $argumentos) . "\n";
        return "Resultado do método mágico '$nome'";
    }

    // Método mágico estático chamado quando um método estático inacessível é chamado
    public static function __callStatic($nome, $argumentos)
    {
        echo "Tentando chamar método estático mágico '$nome' com argumentos: " . 
             implode(', ', $argumentos) . "\n";
        return "Resultado do método estático mágico '$nome'";
    }
}

// Exemplo de uso
$objeto = new ClasseMagica();

// Usando __set
$objeto->nome = "Exemplo";
$objeto->idade = 30;

// Usando __get
echo $objeto->nome . "\n";

// Usando __isset
var_dump(isset($objeto->nome));

// Usando __unset
unset($objeto->idade);

// Usando __toString
echo $objeto . "\n";

// Usando __invoke
$objeto("parâmetro de teste");

// Usando __call
$objeto->metodoInexistente("arg1", "arg2");

// Usando __callStatic
ClasseMagica::__callStatic("metodoEstaticoInexistente", ["arg1", "arg2"]);