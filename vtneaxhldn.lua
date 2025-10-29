-- Student grades table and average score
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88,
}

local average_grade = 87.80

print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. average_grade)

-- Return the data
return {
    grades = student_grades,
    average = average_grade
}
