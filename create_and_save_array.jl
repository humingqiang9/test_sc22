# Create a multidimensional array in Julia
using Random

# Create a 3D array (3x4x2)
array_3d = reshape(1:24, (3, 4, 2))
println("Created 3D array with dimensions: ", size(array_3d))
println("Array contents:")
println(array_3d)

# Generate a random filename
random_name = "array_file_" * randstring(8) * ".jld2"
println("Saving to file: ", random_name)

# Save the array to a file using Julia's built-in Serialization
using Serialization

# Save the array
open(random_name, "w") do io
    serialize(io, array_3d)
end

println("Array saved successfully to ", random_name)

# Verify the file exists
println("File exists: ", isfile(random_name))