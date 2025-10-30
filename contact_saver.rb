#!/usr/bin/env ruby

# Create a hash to store contact information
contact_info = {
  "name" => "Juan Pérez",
  "email" => "juan.perez@example.com",
  "phone" => "+1-555-123-4567",
  "address" => "123 Main St, City, Country",
  "company" => "Example Corp",
  "position" => "Software Developer"
}

# Generate a random filename
random_filename = "contact_#{rand(1000..9999)}.txt"

# Save the hash to the file
File.open(random_filename, 'w') do |file|
  file.puts "Contact Information:"
  contact_info.each do |key, value|
    file.puts "#{key.capitalize}: #{value}"
  end
end

puts "Contact information saved to: #{random_filename}"
puts "\nContent saved:"
contact_info.each do |key, value|
  puts "#{key.capitalize}: #{value}"
end