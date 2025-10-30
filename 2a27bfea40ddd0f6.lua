-- Function to calculate the volume of a sphere
-- Formula: V = (4/3) * π * r^3
function sphere_volume(radius)
    if radius < 0 then
        error("Radius cannot be negative")
    end
    local pi = math.pi
    local volume = (4/3) * pi * (radius ^ 3)
    return volume
end

-- Example usage:
-- print(sphere_volume(5))  -- This would calculate the volume of a sphere with radius 5