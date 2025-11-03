local function calculateCircleArea(radius)
    if radius < 0 then
        error('Radius cannot be negative')
    end
    return math.pi * radius * radius
end

-- Example usage:
local radius = 5
local area = calculateCircleArea(radius)
print('Area of circle with radius ' .. radius .. ' is ' .. area)
return calculateCircleArea
