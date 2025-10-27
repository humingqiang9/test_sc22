# Chef recipe to create a user

# Create a new user with specified attributes
user 'demo_user' do
  comment 'Demo User'
  uid 1002
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  password '$1$hashed$demo_password'  # This is a placeholder hash
  action :create
end

# Create the user's home directory
directory '/home/demo_user' do
  owner 'demo_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end

# Add the user to additional groups if needed
group 'demo_group' do
  action :modify
  members 'demo_user'
  append true
end