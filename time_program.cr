#!/usr/bin/env crystal

# Get current time
current_time = Time.now

# Create random filename using timestamp and random number
random_filename = "time_#{Time.now.to_unix}_#{rand(1000..9999)}.cr"

# Write the program to file
File.write(random_filename, <<~CR)
  #!/usr/bin/env crystal
  
  puts "Current time: #{current_time}"
  
  # Additional info
  puts "Formatted: #{current_time.strftime("%Y-%m-%d %H:%M:%S")}"
CR

puts "Created #{random_filename} with current time output"