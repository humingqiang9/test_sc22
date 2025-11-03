# Receita padrão para gerar arquivo de configuração
template '/tmp/generated_config.conf' do
  source 'config.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    host: 'example.com',
    port: 3000,
    debug: true,
    db_name: 'production_db',
    db_user: 'dbadmin',
    db_password: 'securepassword123',
    log_level: 'DEBUG',
    log_file: '/var/log/myapp/production.log'
  )
  action :create
end