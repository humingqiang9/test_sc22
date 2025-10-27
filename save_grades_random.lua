-- Script to save student grades to a randomly named Lua file
math.randomseed(os.time()) -- Seed the random number generator

-- Function to generate a random string
local function randomString(length)
    local result = {}
    for i = 1, length do
        -- Generate random character (a-z, A-Z, 0-9)
        local charType = math.random(3)
        if charType == 1 then -- lowercase
            result[i] = string.char(math.random(97, 122))
        elseif charType == 2 then -- uppercase
            result[i] = string.char(math.random(65, 90))
        else -- digit
            result[i] = string.char(math.random(48, 57))
        end
    end
    return table.concat(result)
end

-- Generate random filename
local randomFileName = randomString(10) .. ".lua"

-- Student grades table
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculateAverage(grades)
    local sum = 0
    local count = 0
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate the average grade
local averageGrade = calculateAverage(studentGrades)

-- Create the content to save
local fileContent = "-- Student grades data saved to random file\n"
fileContent = fileContent .. "local data = {\n"
fileContent = fileContent .. "    students = {\n"

for i, student in ipairs(studentGrades) do
    fileContent = fileContent .. "        {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n"
end

fileContent = fileContent .. "    },\n"
fileContent = fileContent .. "    average = " .. string.format("%.2f", averageGrade) .. "\n"
fileContent = fileContent .. "}\n\nreturn data\n"

-- Write the content to the randomly named file
local file = io.open(randomFileName, "w")
if file then
    file:write(fileContent)
    file:close()
    print("Student grades saved to: " .. randomFileName)
    print("Average grade: " .. string.format("%.2f", averageGrade))
else
    print("Error: Could not create file " .. randomFileName)
end