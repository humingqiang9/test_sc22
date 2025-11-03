# Puppet manifest to install Nginx server

class nginx {
  package { 'nginx':
    ensure => installed,
  }

  service { 'nginx':
    ensure  => running,
    enable  => true,
    require => Package['nginx'],
  }

  # Optional: Create a basic configuration file
  file { '/etc/nginx/sites-available/default':
    ensure  => file,
    content => '# Default Nginx configuration\nserver {\n    listen 80 default_server;\n    listen [::]:80 default_server;\n\n    root /var/www/html;\n    index index.html index.htm index.nginx-debian.html;\n\n    server_name _;\n\n    location / {\n        try_files $uri $uri/ =404;\n    }\n}',
    require => Package['nginx'],
    notify  => Service['nginx'],
  }
}

# Apply the class
include nginx