# Chef recipe to install a package

# Install the curl package
package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end

# Example with conditional installation
package 'htop' do
  action :install
  not_if { node['platform'] == 'windows' } # Don't install on Windows
end