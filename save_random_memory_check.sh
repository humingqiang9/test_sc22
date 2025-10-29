#!/bin/bash

# Create a random filename for the memory check script
random_name="memory_check_$(date +%s%N).sh"

# Content of the memory check script
memory_script_content="#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo \"Memory Usage Report - \$(date)\"
    echo \"==================================\"
    
    # Display memory information using free command
    free -h
    
    echo \"\"
    echo \"Detailed Memory Information:\"
    echo \"------------------------------\"
    
    # Display detailed memory information from /proc/meminfo
    grep -E 'MemTotal|MemFree|MemAvailable|Buffers|Cached' /proc/meminfo
    
    echo \"\"
    echo \"Memory Usage Percentage:\"
    echo \"------------------------\"
    
    # Calculate and display memory usage percentage
    total_mem=\$(free | awk 'NR==2{print \$2}')
    used_mem=\$(free | awk 'NR==2{print \$3}')
    mem_percentage=\$(awk \"BEGIN {printf \\\"%.2f\\\", (\$used_mem*100)/\$total_mem}\")
    
    echo \"Memory Usage: \$mem_percentage%\"
    
    # Alert if memory usage is high
    if (( \$(echo \"\$mem_percentage > 80\" | bc -l) )); then
        echo \"WARNING: Memory usage is high!\"
    elif (( \$(echo \"\$mem_percentage > 90\" | bc -l) )); then
        echo \"CRITICAL: Memory usage is very high!\"
    fi
}

# Call the function
check_memory_usage"

# Write the content to the randomly named file
echo "$memory_script_content" > "$random_name"

# Make the file executable
chmod +x "$random_name"

echo "Memory check script saved to: $random_name"