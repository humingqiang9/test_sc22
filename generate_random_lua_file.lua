-- Script to generate a random named .lua file with student grades
math.randomseed(os.time()) -- Seed the random number generator

-- Function to generate a random string
function random_string(length)
    local result = ""
    for i = 1, length do
        result = result .. string.char(math.random(97, 122)) -- ASCII codes for a-z
    end
    return result
end

-- Student grades table
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Function to calculate average grade
function calculate_average(grades)
    local sum = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return sum / count
    end
end

-- Calculate the average grade
local average_grade = calculate_average(student_grades)

-- Generate a random filename
local random_name = random_string(10)
local filename = random_name .. ".lua"

-- Open file for writing
local file = io.open(filename, "w")

if file then
    -- Write the Lua table and average to the file
    file:write("-- Student grades table and average score\n")
    file:write("local student_grades = {\n")
    for name, grade in pairs(student_grades) do
        file:write(string.format("    [\"%s\"] = %d,\n", name, grade))
    end
    file:write("}\n\n")
    
    file:write(string.format("local average_grade = %.2f\n\n", average_grade))
    
    file:write("print(\"Student Grades:\")\n")
    file:write("for name, grade in pairs(student_grades) do\n")
    file:write("    print(name .. \": \" .. grade)\n")
    file:write("end\n\n")
    
    file:write("print(\"\\nAverage Grade: \" .. average_grade)\n\n")
    
    file:write("-- Return the data\n")
    file:write("return {\n")
    file:write("    grades = student_grades,\n")
    file:write("    average = average_grade\n")
    file:write("}\n")
    
    -- Close the file
    file:close()
    
    print("Successfully created file: " .. filename)
    print("Average grade calculated: " .. string.format("%.2f", average_grade))
else
    print("Error: Could not create file " .. filename)
end