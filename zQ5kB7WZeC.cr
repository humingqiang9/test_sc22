# This Crystal program outputs the current time
puts "Current time: #{Time.local}"
puts "Formatted time: #{Time.local.to_s("%Y-%m-%d %H:%M:%S")}"