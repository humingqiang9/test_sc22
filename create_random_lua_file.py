import random
import string

# Student grades table
student_grades = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "Diana": 96,
    "Eve": 88
}

def calculate_average(grades):
    """Calculate the average grade from the grades dictionary."""
    if not grades:
        return 0
    return sum(grades.values()) / len(grades)

# Calculate the average grade
average_grade = calculate_average(student_grades)

# Generate a random filename with 10 lowercase letters
random_name = ''.join(random.choices(string.ascii_lowercase, k=10))
filename = f"{random_name}.lua"

# Create the Lua file content
lua_content = f"""-- Student grades table and average score
local student_grades = {{
"""

# Add each student and grade to the Lua table
for name, grade in student_grades.items():
    lua_content += f'    ["{name}"] = {grade},\n'

lua_content += f"""}}

local average_grade = {average_grade:.2f}

print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\\nAverage Grade: " .. average_grade)

-- Return the data
return {{
    grades = student_grades,
    average = average_grade
}}
"""

# Write the content to the random-named file
with open(filename, 'w') as file:
    file.write(lua_content)

print(f"Successfully created file: {filename}")
print(f"Average grade calculated: {average_grade:.2f}")