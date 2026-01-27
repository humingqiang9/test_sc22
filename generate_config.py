import toml
from datetime import datetime
import random
import string

# Gerar nome aleatório para o arquivo TOML
filename = 'config_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.toml'

# Criar configuração com timestamps datetime
config = {
    'setup_time': datetime.now(),
    'last_modified': datetime.now(),
    'description': 'Configuração gerada automaticamente'
}

# Salvar no arquivo TOML
with open(filename, 'w') as f:
    toml.dump(config, f)

print(f'Arquivo {filename} criado com sucesso!')
print(f'Timestamps salvos: setup_time e last_modified')
