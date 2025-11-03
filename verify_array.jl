# Verify that the array was saved correctly
using Serialization

# Find the saved file
files = filter(x -> startswith(x, "array_file_") && endswith(x, ".jld2"), readdir("."))
if !isempty(files)
    filename = files[1]
    println("Loading array from file: ", filename)
    
    # Load the array
    loaded_array = open(filename, "r") do io
        deserialize(io)
    end
    
    println("Loaded array dimensions: ", size(loaded_array))
    println("Loaded array contents:")
    println(loaded_array)
    
    # Verify it's the same as what we created
    original_array = reshape(1:24, (3, 4, 2))
    arrays_equal = loaded_array == original_array
    println("Arrays are identical: ", arrays_equal)
else
    println("No saved array file found!")
end