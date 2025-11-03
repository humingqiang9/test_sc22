#!/usr/bin/env python3

import random
import string
import os
from string import Template

# Dados para preencher o template
config_data = {
    'host': 'example.com',
    'port': 3000,
    'debug': True,
    'db_name': 'production_db',
    'db_user': 'dbadmin',
    'db_password': 'securepassword123',
    'log_level': 'DEBUG',
    'log_file': '/var/log/myapp/production.log',
    'timestamp': __import__('datetime').datetime.now()
}

# Ler o template e converter para o formato do Template do Python
template_content = """# Arquivo de Configuração Gerado pelo Chef
# Data de geração: $timestamp

[server]
host = $host
port = $port
debug = $debug

[database]
name = $db_name
user = $db_user
password = $db_password

[logging]
level = $log_level
file = $log_file
"""

# Criar um template e preencher com os dados
template = Template(template_content)
generated_config = template.substitute(config_data)

# Gerar nome de arquivo aleatório
random_filename = '/workspace/config_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=16)) + '.conf'

# Salvar o arquivo gerado
with open(random_filename, 'w') as f:
    f.write(generated_config)

print(f"Arquivo de configuração gerado com sucesso: {random_filename}")
print("Conteúdo gerado:")
print(generated_config)