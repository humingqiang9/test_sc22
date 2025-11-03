#!/usr/bin/env ruby

require 'erb'
require 'securerandom'
require 'fileutils'

# Dados para preencher o template
config_data = {
  host: 'example.com',
  port: 3000,
  debug: true,
  db_name: 'production_db',
  db_user: 'dbadmin',
  db_password: 'securepassword123',
  log_level: 'DEBUG',
  log_file: '/var/log/myapp/production.log'
}

# Ler o template
template_file = '/workspace/chef_cookbook/templates/config.erb'
template_content = File.read(template_file)

# Processar o template com ERB
erb_template = ERB.new(template_content)
generated_config = erb_template.result_with_hash(config_data)

# Gerar nome de arquivo aleatório
random_filename = "/workspace/config_#{SecureRandom.hex(8)}.conf"

# Salvar o arquivo gerado
File.write(random_filename, generated_config)

puts "Arquivo de configuração gerado com sucesso: #{random_filename}"
puts "Conteúdo gerado:"
puts generated_config