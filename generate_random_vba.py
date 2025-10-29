import random
import string
import shutil
from pathlib import Path

def generate_random_vba_file():
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.vba"
    
    # Source file containing the macro
    source_file = Path("format_excel_macro.vba")
    destination_file = Path(random_filename)
    
    # Copy the content from the source to the randomly named file
    shutil.copy(source_file, destination_file)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    generate_random_vba_file()