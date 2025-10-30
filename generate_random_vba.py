import os
import random
import string

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random name with 10 characters
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.vba"

def create_random_vba_file():
    # Read the content of our existing macro
    with open('/workspace/format_excel_macro.vba', 'r') as original_file:
        macro_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f"/workspace/{random_filename}"
    
    # Write the macro content to the new randomly named file
    with open(random_filepath, 'w') as random_file:
        random_file.write(macro_content)
    
    print(f"Created randomly named VBA file: {random_filename}")
    return random_filepath

# Execute the function
random_vba_file = create_random_vba_file()