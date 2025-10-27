-- Lua script to store student grades in a table and calculate average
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

-- Print the results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print(student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", averageGrade))

-- Return the table with grades and average for use in other scripts
return {
    students = studentGrades,
    average = averageGrade
}