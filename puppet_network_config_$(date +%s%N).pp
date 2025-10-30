# Puppet class for network configuration
class network_config (
  # Parameters for network configuration
  String $hostname = $facts['hostname'],
  String $domain = $facts['domain'],
  Optional[Array[String]] $dns_servers = undef,
  Optional[Array[String]] $search_domains = undef,
  Optional[Hash] $interfaces = {},
) {
  
  # Set the system hostname
  host { $hostname:
    ensure  => present,
    ip      => $facts['networking']['ip'],
    target  => '/etc/hosts',
  }

  # Configure hostname system-wide
  file { '/etc/hostname':
    ensure  => file,
    content => "${hostname}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure DNS settings in /etc/resolv.conf
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => epp("${module_name}/resolv.conf.epp", {
        'dns_servers'    => $dns_servers,
        'search_domains' => $search_domains,
      }),
    }
  }

  # Configure individual network interfaces if specified
  if $interfaces {
    $interfaces.each |$interface_name, $interface_config| {
      # Create network interface configuration file
      file { "/etc/network/interfaces.d/${interface_name}":
        ensure  => file,
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
        content => epp("${module_name}/interface.epp", {
          'interface_name' => $interface_name,
          'config'         => $interface_config,
        }),
      }
    }
  }

  # For systemd-networkd systems, create network configuration
  if $interfaces {
    $interfaces.each |$interface_name, $interface_config| {
      file { "/etc/systemd/network/${interface_name}.network":
        ensure  => file,
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
        content => epp("${module_name}/systemd_interface.epp", {
          'interface_name' => $interface_name,
          'config'         => $interface_config,
        }),
      }
    }
  }

  # Manage network service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      File['/etc/hostname'],
      File['/etc/network/interfaces.d/'],
    ],
  }

  # For systemd-networkd
  service { 'systemd-networkd':
    ensure  => running,
    enable  => true,
    require => [
      File['/etc/systemd/network/'],
    ],
  }
}

# Define resource for individual interface configuration
define network_interface (
  String             $method      = 'dhcp',
  Optional[String]   $ipaddress   = undef,
  Optional[String]   $netmask     = undef,
  Optional[String]   $gateway     = undef,
  Optional[Array]    $dns_servers = undef,
  Optional[String]   $mtu         = undef,
) {
  # Validate method parameter
  validate_string($method)
  if !($method in ['dhcp', 'static', 'manual']) {
    fail("Method must be one of: dhcp, static, manual")
  }

  # Interface configuration content
  $config_content = generate_interface_config($method, $ipaddress, $netmask, $gateway, $dns_servers, $mtu)

  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => $config_content,
  }

  # Reload network configuration after file changes
  exec { "reload-interface-${name}":
    command     => "/sbin/ifdown ${name} && /sbin/ifup ${name}",
    refreshonly => true,
    onlyif      => "/bin/systemctl is-active networking",
    subscribe   => File["/etc/network/interfaces.d/${name}"],
  }
}

# Function to generate interface configuration content
function generate_interface_config (
  String             $method,
  Optional[String]   $ipaddress,
  Optional[String]   $netmask,
  Optional[String]   $gateway,
  Optional[Array]    $dns_servers,
  Optional[String]   $mtu,
) {
  $config = "auto ${name}\niface ${name} inet ${method}\n"

  if $method == 'static' and $ipaddress and $netmask {
    $config += "    address ${ipaddress}\n"
    $config += "    netmask ${netmask}\n"
  }

  if $gateway {
    $config += "    gateway ${gateway}\n"
  }

  if $dns_servers {
    $config += "    dns-nameservers ${join($dns_servers, ' ')}\n"
  }

  if $mtu {
    $config += "    mtu ${mtu}\n"
  }

  return $config
}