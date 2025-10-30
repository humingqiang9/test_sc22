import configparser
import random
import string
import os

def gerar_nome_arquivo_aleatorio(extensao='.ini'):
    """Gera um nome de arquivo aleatório com a extensão especificada."""
    nome = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{nome}{extensao}"

def criar_arquivo_ini():
    """Cria um arquivo INI com seções e chaves de configuração."""
    # Cria um objeto ConfigParser
    config = configparser.ConfigParser()

    # Adiciona seções e chaves de exemplo
    config['APP'] = {
        'nome': 'MeuAplicativo',
        'versao': '1.0.0',
        'debug': 'True'
    }

    config['BANCO_DADOS'] = {
        'host': 'localhost',
        'porta': '5432',
        'nome': 'meubanco',
        'usuario': 'admin',
        'senha': 'senha_segura'
    }

    config['REDE'] = {
        'timeout': '30',
        'retries': '3',
        'url_api': 'https://api.exemplo.com'
    }

    # Gera um nome de arquivo aleatório
    nome_arquivo = gerar_nome_arquivo_aleatorio()

    # Escreve o conteúdo no arquivo
    with open(nome_arquivo, 'w') as arquivo_ini:
        config.write(arquivo_ini)

    print(f"Arquivo INI criado: {os.path.abspath(nome_arquivo)}")
    return nome_arquivo

if __name__ == "__main__":
    criar_arquivo_ini()